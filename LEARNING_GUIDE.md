# Rails Learning Guide for Front-End Developers

Welcome! This guide will help you understand Rails from a front-end developer's perspective, specifically focusing on building design systems and UI components.

## Your Learning Environment

This application is set up to simulate a real-world scenario: working as a front-end developer on the Maryland FAMLI (Family and Medical Leave Insurance) design system.

### What's Running Now

- **Server**: http://localhost:3000 (main application)
- **Lookbook**: http://localhost:3000/lookbook (component library)

## Your Role

You're a front-end developer responsible for:
1. Building reusable UI components
2. Maintaining the design system
3. Ensuring accessibility (WCAG 2.1 AA compliance)
4. Writing clean, maintainable SCSS with BEM methodology

## The Rails MVC Pattern (Simplified for Front-End)

```
Request → Route → Controller → View (your work!) → Response
                      ↓
                    Model (back-end handles this)
```

**What you care about:**
- **Views** (`app/views/`) - Page templates using your components
- **Components** (`app/components/`) - Reusable UI elements
- **Stylesheets** (`app/assets/stylesheets/`) - Your CSS/SCSS

**What back-end handles:**
- Controllers - Handling requests, business logic
- Models - Database interactions
- Routes - URL mapping

## Understanding the Files

### Component Structure

Every component has 3-4 files:

```
button_component.rb          ← Ruby class (the "JavaScript" of Rails)
button_component.html.erb    ← Template (like JSX, but simpler)
button_component.scss        ← Styles (just like regular SCSS)
button_component_preview.rb  ← Documentation for Lookbook
```

### The Ruby File (`.rb`)

**Think of this like a React component's props and state:**

```ruby
class ButtonComponent < ViewComponent::Base
  # This is like props in React
  def initialize(variant: :primary, size: :medium)
    @variant = variant  # @ means instance variable (like this.variant)
    @size = size
  end

  # Private helper methods (like utility functions)
  private

  def button_classes
    "button button--#{@variant} button--#{@size}"
  end
end
```

**Key patterns to recognize:**
- `def initialize(...)` = Constructor (runs when component is created)
- `@variable` = Instance variable (available in template)
- `:symbol` = Ruby symbol (like an enum or constant string)
- `variant: :primary` = Named parameter with default value

### The Template File (`.html.erb`)

**ERB = Embedded Ruby (like JSX but for Ruby)**

```erb
<%# This is a comment - notice the # %>

<% # Ruby code that doesn't output anything %>
<% if some_condition %>
  ...
<% end %>

<%= # Ruby code that outputs to HTML %>
<%= @variant %>

<%# Rendering content (like props.children in React) %>
<button class="<%= button_classes %>">
  <%= content %>
</button>
```

**ERB vs JSX comparison:**

| JSX | ERB |
|-----|-----|
| `{variable}` | `<%= variable %>` |
| `{/* comment */}` | `<%# comment %>` |
| `{condition && <div>...</div>}` | `<% if condition %><div>...</div><% end %>` |
| `props.children` | `content` |

### The SCSS File

**This is just regular SCSS!** You already know this.

```scss
.button {
  // Base styles
  padding: var(--spacing-4);

  // BEM modifier
  &--primary {
    background: var(--color-primary-500);
  }
}
```

## Common Rails Patterns You'll See

### Rendering Components

**In a view file (`.html.erb`):**

```erb
<%# Basic component %>
<%= render ButtonComponent.new(variant: :primary) do %>
  Click me
<% end %>

<%# Component with multiple options %>
<%= render FormFieldComponent.new(
  label: "Email",
  name: "email",
  type: "email",
  required: true,
  help_text: "We'll never share your email"
) %>

<%# Conditional rendering %>
<% if user_logged_in? %>
  <%= render AlertComponent.new(variant: :success) do %>
    Welcome back!
  <% end %>
<% end %>
```

### Loops

```erb
<% items.each do |item| %>
  <%= render CardComponent.new(title: item.title) do %>
    <%= item.description %>
  <% end %>
<% end %>
```

### Helpers and Variables

```erb
<%# Variables from the controller %>
<%= @page_title %>

<%# Helpers (like utility functions) %>
<%= link_to "Home", root_path %>
<%= image_tag "logo.png", alt: "Company logo" %>
```

## Your Development Workflow

### 1. Start the Server
```bash
bin/rails server
```

### 2. Make Changes
Edit any component file - Rails will auto-reload!

### 3. View Changes
- Components in isolation: http://localhost:3000/lookbook
- Components in context: http://localhost:3000

### 4. Typical Tasks

**Task: Add a new button variant**

1. Open `app/components/button_component.rb`
2. No changes needed (variant is already a parameter)
3. Open `app/components/button_component.scss`
4. Add new modifier:
```scss
.button--ghost {
  background: transparent;
  border: 2px solid var(--color-primary-500);
}
```
5. Open `test/components/previews/button_component_preview.rb`
6. Add preview method:
```ruby
def ghost
  render ButtonComponent.new(variant: :ghost) do
    "Ghost Button"
  end
end
```
7. Refresh Lookbook to see it!

**Task: Update spacing/colors**

1. Open `app/assets/stylesheets/settings/_custom-properties.scss`
2. Change the CSS custom property:
```scss
--spacing-4: 1.25rem; // was 1rem
```
3. All components using `var(--spacing-4)` update automatically!

**Task: Create a new component**

See the README.md section "Creating a New Component"

## Rails Conventions to Remember

### Naming Conventions
- **Files**: `snake_case` (button_component.rb)
- **Classes**: `PascalCase` (ButtonComponent)
- **CSS**: `kebab-case` with BEM (.button--primary)
- **Variables in Ruby**: `snake_case` (my_variable)

### File Locations (Front-End)
```
app/
├── components/           ← Your components live here
│   ├── *.rb             ← Component logic
│   ├── *.html.erb       ← Component templates
│   └── *.scss           ← Component styles
├── views/               ← Page templates
│   └── pages/
│       └── home.html.erb
└── assets/
    └── stylesheets/     ← Global styles
        ├── application.scss
        └── settings/
            └── _custom-properties.scss
```

## Debugging Tips

### Rails Console
Test Ruby code interactively:
```bash
bin/rails console
```

```ruby
# Try this:
component = ButtonComponent.new(variant: :primary)
component.instance_variable_get(:@variant)  # => :primary
```

### View Server Logs
The terminal where you ran `bin/rails server` shows all requests and errors.

### Common Errors

**Error: "uninitialized constant ButtonComponent"**
- You forgot to restart the server after creating a new component
- File naming doesn't match class name

**Error: "undefined method"**
- Typo in method name
- Forgot to define a helper method in the .rb file

**Error: Styles not applying**
- Check BEM class names match between .html.erb and .scss
- Make sure .scss file is in the same directory as component

## Differences from JavaScript Frameworks

| Concept | React/Vue | Rails ViewComponent |
|---------|-----------|---------------------|
| Component file | .jsx/.vue | .rb + .html.erb + .scss |
| Props | `props.variant` | `@variant` |
| Children | `props.children` | `content` |
| Conditional | `{condition && ...}` | `<% if condition %>...<% end %>` |
| Loop | `.map()` | `.each do` |
| State | `useState()` | Not needed (server-rendered) |
| CSS-in-JS | styled-components | .scss files with BEM |

## Practice Exercises

### Exercise 1: Modify the Button Component
1. Add a new size called `:extra-large`
2. Add the styles in `button_component.scss`
3. Add a preview in Lookbook
4. Use it on the home page

### Exercise 2: Create a Card Component
Create a reusable card with:
- Optional image
- Title
- Description (content block)
- Optional footer with buttons

### Exercise 3: Build a Form
Use `FormFieldComponent` and `ButtonComponent` to build a contact form with:
- Name field (required)
- Email field (required, with validation error)
- Message textarea
- Submit button

## Getting Help from Your "Back-End Developer" (Me!)

When asking questions, helpful context includes:
- What file you're working in
- What you're trying to accomplish
- Any error messages you see

I can help with:
- Explaining Ruby syntax
- Understanding component patterns
- Rails conventions
- Setting up routes and controllers
- Database queries (if needed)

## Next Learning Topics

Once comfortable with basics:
1. **Turbo Frames** - Partial page updates without JavaScript
2. **Stimulus Controllers** - Sprinkle JavaScript for interactivity
3. **Form helpers** - Rails form builders
4. **Partials** - Reusable view snippets
5. **Helpers** - Ruby utility functions for views

## Quick Reference Card

```ruby
# Component initialization
def initialize(variant: :default, **options)
  @variant = variant
  @options = options
end

# Using variables in template
<%= @variant %>

# Conditional rendering
<% if @variant == :primary %>
  ...
<% elsif @variant == :secondary %>
  ...
<% else %>
  ...
<% end %>

# Iteration
<% items.each do |item| %>
  <%= item.name %>
<% end %>

# Rendering components
<%= render MyComponent.new(prop: value) do %>
  Content here
<% end %>

# CSS custom properties
var(--color-primary-500)
var(--spacing-4)
var(--font-size-base)
```

Happy learning! Remember: Rails is just HTML + Ruby instead of HTML + JavaScript. The concepts are familiar, just different syntax. 🚀