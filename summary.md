1️⃣ Models

Models are Ruby classes that talk to your database tables. They define what a thing is and how things relate.

Project
class Project < ApplicationRecord
  has_many :todos, dependent: :destroy
  validates :name, presence: true
end


has_many :todos → A project can have many todos.

dependent: :destroy → If a project is deleted, all its todos are deleted too.

validates :name, presence: true → A project must have a name.

Todo
class Todo < ApplicationRecord
  belongs_to :project
end


belongs_to :project → Each todo is attached to one project.

2️⃣ Routes

Rails uses RESTful routes. In routes.rb:

resources :projects
resources :todos


This creates all the standard CRUD paths automatically:

HTTP Verb	URL	Action
GET	/todos	index (list all)
GET	/todos/:id	show (single)
GET	/todos/new	new (form to create)
POST	/todos	create (submit new todo)
GET	/todos/:id/edit	edit (form to update)
PATCH	/todos/:id	update (submit edits)
DELETE	/todos/:id	destroy (delete todo)
3️⃣ Controllers

Controllers handle logic: fetching data from the database and deciding which view to show.

TodosController

Key points:

index → fetch all todos and show the list.

show → fetch one todo to display details.

new → prepare a blank todo for the form.

create → save a new todo to the database.

edit → fetch a todo to edit.

update → save changes to an existing todo.

destroy → delete a todo.

@todo = Todo.find(params[:id])


params[:id] → Rails automatically parses the URL to find which todo you want.

@todo.update(todo_params)


Only allows certain fields to be updated (strong params).

params.require(:todo).permit(:name, :description, :completed, :priority, :project_id)


Prevents someone from sending random fields to mess with your database.

4️⃣ Views

Views are the HTML templates your users see.

_form.html.erb → reusable form for new and edit.

index.html.erb → list all records.

show.html.erb → show details for one record.

Forms:

<%= form_with model: todo do |f| %>
  <%= f.text_field :name %>
  <%= f.check_box :completed %>
  <%= f.submit %>
<% end %>


form_with model: todo → Rails automatically chooses the correct URL and HTTP method depending on if the object is new or existing.

f.text_field → input for name.

f.check_box → input for completed (true/false).

f.submit → submit button.

5️⃣ How CRUD Works in This App

Create (POST)

Go to /todos/new → fill out the form → Rails sends POST request → TodosController#create → saves in DB → redirect to show.

Read (GET)

/todos → index → list all todos.

/todos/:id → show → show one todo.

Update (PATCH)

/todos/:id/edit → edit form → Rails sends PATCH request → update → saves changes → redirect to show.

Delete (DELETE)

Click “Delete” button → Rails sends DELETE request → destroy → remove from DB → redirect to index.

6️⃣ Associations in Practice

Because Todo belongs_to Project:

In forms: you can select which project a todo belongs to.

In views: you can link from a todo to its project.

Rails handles the foreign key automatically (project_id).

7️⃣ Strong Params + Security

Rails doesn’t allow just any parameters from a form:

params.require(:todo).permit(:name, :description, :completed, :priority, :project_id)


require(:todo) → must be nested under todo.

permit(...) → only allow these fields.

Prevents mass assignment vulnerabilities (users can’t change things they shouldn’t).

✅ TL;DR for a Dev

Model → defines data and relationships.

Controller → handles logic, talks to model, decides which view.

View → HTML/ERB to show to users.

Routes → map URLs + HTTP verbs to controller actions.

Forms → automatically handle POST/PATCH with form_with.

CRUD flow → GET → POST → PATCH → DELETE, mapped to controller actions.

Associations → link todos to projects, handle foreign keys.