#️⃣ Building a Rails CRUD App (Projects + Todos)

This guide teaches how to build a simple Rails app with Projects and Todos, supporting:

GET (read)

POST (create)

PATCH (update)

DELETE (destroy)

## 1. Create the Models
Project
rails generate model Project name:string active:boolean

Todo
rails generate model Todo name:string description:text completed:boolean priority:integer project:references

Run migrations
rails db:migrate

## 2. Add Model Associations
app/models/project.rb
class Project < ApplicationRecord
  has_many :todos, dependent: :destroy
  validates :name, presence: true
end

app/models/todo.rb
class Todo < ApplicationRecord
  belongs_to :project
end

## 3. Set Up RESTful Routes

config/routes.rb:

Rails.application.routes.draw do
  resources :projects
  resources :todos
end


Rails automatically creates:

HTTP Verb	Path	Controller	Action
GET	/projects	ProjectsController	index
GET	/projects/new	ProjectsController	new
POST	/projects	ProjectsController	create
GET	/projects/:id	ProjectsController	show
GET	/projects/:id/edit	ProjectsController	edit
PATCH	/projects/:id	ProjectsController	update
DELETE	/projects/:id	ProjectsController	destroy
## 4. Create the Controllers
### Projects Controller (Full CRUD)

app/controllers/projects_controller.rb:

class ProjectsController < ApplicationController
  def index
    @projects = Project.all
  end

  def show
    @project = Project.find(params[:id])
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)
    if @project.save
      redirect_to @project, notice: "Project created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @project = Project.find(params[:id])
  end

  def update
    @project = Project.find(params[:id])
    if @project.update(project_params)
      redirect_to @project, notice: "Project updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project = Project.find(params[:id])
    @project.destroy
    redirect_to projects_path, notice: "Project deleted!"
  end

  private

  def project_params
    params.require(:project).permit(:name, :active)
  end
end

### Todos Controller (Full CRUD)

app/controllers/todos_controller.rb:

class TodosController < ApplicationController
  before_action :set_todo, only: %i[show edit update destroy]

  def index
    @todos = Todo.all
  end

  def show
  end

  def new
    @todo = Todo.new
  end

  def edit
  end

  def create
    @todo = Todo.new(todo_params)

    if @todo.save
      redirect_to @todo, notice: "Todo created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @todo.update(todo_params)
      redirect_to @todo, notice: "Todo updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @todo.destroy
    redirect_to todos_path, notice: "Todo deleted!"
  end

  private

  def set_todo
    @todo = Todo.find(params[:id])
  end

  def todo_params
    params.require(:todo).permit(:name, :description, :completed, :priority, :project_id)
  end
end

## 5. Create the Views

Below are minimal views so you understand the core concept (your real views are more styled).

### Projects Views
app/views/projects/index.html.erb
<h1>Projects</h1>

<%= link_to "New Project", new_project_path %>

<ul>
  <% @projects.each do |project| %>
    <li>
      <%= link_to project.name, project %>
      (<%= link_to "Edit", edit_project_path(project) %>)
      <%= button_to "Delete", project, method: :delete %>
    </li>
  <% end %>
</ul>

app/views/projects/show.html.erb
<h1><%= @project.name %></h1>

<p>Active: <%= @project.active %></p>

<%= link_to "Edit", edit_project_path(@project) %>
<%= button_to "Delete", @project, method: :delete %>
<%= link_to "Back", projects_path %>

app/views/projects/new.html.erb
<h1>New Project</h1>
<%= render "form", project: @project %>

app/views/projects/edit.html.erb
<h1>Edit Project</h1>
<%= render "form", project: @project %>

app/views/projects/_form.html.erb
<%= form_with model: project do |f| %>
  <%= f.label :name %><br>
  <%= f.text_field :name %><br>

  <%= f.label :active %>
  <%= f.check_box :active %><br>

  <%= f.submit %>
<% end %>

### Todos Views
app/views/todos/index.html.erb
<h1>Todos</h1>

<%= link_to "New Todo", new_todo_path %>

<ul>
  <% @todos.each do |todo| %>
    <li>
      <%= link_to todo.name, todo %>
      (<%= link_to "Edit", edit_todo_path(todo) %>)
      <%= button_to "Delete", todo, method: :delete %>
    </li>
  <% end %>
</ul>

app/views/todos/show.html.erb
<h1><%= @todo.name %></h1>

<p><%= @todo.description %></p>
<p>Completed: <%= @todo.completed %></p>
<p>Priority: <%= @todo.priority %></p>
<p>Project: <%= link_to @todo.project.name, @todo.project %></p>

<%= link_to "Edit", edit_todo_path(@todo) %>
<%= button_to "Delete", @todo, method: :delete %>
<%= link_to "Back", todos_path %>

app/views/todos/new.html.erb
<h1>New Todo</h1>
<%= render "form", todo: @todo %>

app/views/todos/edit.html.erb
<h1>Edit Todo</h1>
<%= render "form", todo: @todo %>

app/views/todos/_form.html.erb
<%= form_with model: todo do |f| %>
  <%= f.label :name %><br>
  <%= f.text_field :name %><br>

  <%= f.label :description %><br>
  <%= f.text_area :description %><br>

  <%= f.label :completed %>
  <%= f.check_box :completed %><br>

  <%= f.label :priority %><br>
  <%= f.number_field :priority %><br>

  <%= f.label :project_id, "Project" %>
  <%= f.collection_select :project_id, Project.all, :id, :name %><br>

  <%= f.submit %>
<% end %>

KAMAL_REGISTRY_PASSWORD=token from docker