# Maryland FAMLI Design System

A Rails-based design system for the Maryland Family and Medical Leave Insurance (FAMLI) program. This project demonstrates a professional, accessibility-first approach to building maintainable UI components for government digital services.

## Overview

This design system is built with:
- **Rails 7.2** - Modern Ruby on Rails framework
- **ViewComponent** - Reusable, testable Ruby view components
- **Lookbook** - Component documentation and style guide
- **SCSS with BEM** - Maintainable CSS architecture with shallow nesting
- **ITCSS** - Inverted Triangle CSS methodology for organized stylesheets
- **Hotwire** (Turbo + Stimulus) - Modern JavaScript framework

## Quick Start

### Prerequisites
- Ruby 3.1.2 or higher
- Rails 7.2+
- SQLite3

### Installation

```bash
# Install dependencies
bundle install

# Run the development server
bin/rails server
```

Visit:
- **Main app**: http://localhost:3000
- **Component library (Lookbook)**: http://localhost:3000/lookbook

## Project Structure for Front-End Developers

As a front-end developer working on the design system, you'll primarily work in these directories:

### Component Files
```
app/components/
├── button_component.rb          # Ruby class (component logic)
├── button_component.html.erb    # HTML template
├── button_component.scss        # Component-specific styles
├── alert_component.rb
├── alert_component.html.erb
├── alert_component.scss
└── ...
```

### Component Documentation
```
test/components/previews/
├── button_component_preview.rb          # Lookbook preview (examples)
├── button_component_preview.html.erb    # Preview template
└── ...
```

### Stylesheets Architecture (ITCSS)
```
app/assets/stylesheets/
├── application.scss              # Main stylesheet (imports everything)
├── settings/
│   └── _custom-properties.scss   # Design tokens (colors, spacing, etc.)
├── tools/
│   └── # SCSS mixins and functions
├── generic/
│   └── _reset.scss              # CSS reset/normalize
├── elements/
│   └── _typography.scss         # Base HTML element styles
├── components/
│   └── # Component styles auto-loaded from app/components/
└── utilities/
    └── _accessibility.scss      # Helper classes
```

## Working with Components

### Creating a New Component

1. **Generate the component:**
```bash
bin/rails generate component Button variant:string size:string
```

2. **Or create manually** (recommended for learning):

**Component Ruby class** (`app/components/my_component.rb`):
```ruby
class MyComponent < ViewComponent::Base
  def initialize(variant: :default)
    @variant = variant
  end
end
```

**Component template** (`app/components/my_component.html.erb`):
```erb
<div class="my-component my-component--<%= @variant %>">
  <%= content %>
</div>
```

**Component styles** (`app/components/my_component.scss`):
```scss
.my-component {
  // Base styles

  // BEM modifiers (max 2-3 nesting levels)
  &--variant {
    // Variant styles
  }
}
```

**Component preview** (`test/components/previews/my_component_preview.rb`):
```ruby
class MyComponentPreview < ViewComponent::Preview
  def default
    render MyComponent.new do
      "Preview content"
    end
  end
end
```

### Design Tokens (CSS Custom Properties)

All design tokens are defined in `app/assets/stylesheets/settings/_custom-properties.scss`:

```scss
// Use these in your SCSS:
color: var(--color-primary-500);
padding: var(--spacing-4);
font-size: var(--font-size-base);
border-radius: var(--radius-base);
```

### BEM Naming Convention

Follow BEM (Block Element Modifier) with **maximum 2-3 nesting levels**:

```scss
// ✅ Good - Shallow nesting
.button {
  // Block styles
}

.button--primary {
  // Modifier
}

.button__icon {
  // Element
}

.button__icon--large {
  // Element modifier (3 levels - use sparingly)
}

// ❌ Avoid - Deep nesting
.button {
  .button__icon {
    .button__icon--large {
      // Too deep!
    }
  }
}
```

## Accessibility Guidelines

All components should meet **WCAG 2.1 AA** standards:

- ✅ Proper semantic HTML
- ✅ ARIA attributes where needed
- ✅ Keyboard navigation support
- ✅ Focus management and visible focus indicators
- ✅ Color contrast ratios (4.5:1 for text)
- ✅ Screen reader friendly markup
- ✅ Form labels and error messages

### Example: Accessible Button
```ruby
<%= render ButtonComponent.new(
  variant: :primary,
  type: "submit",
  aria: { label: "Submit application" }
) do %>
  Submit
<% end %>
```

## File Paths You'll Use Most

As a front-end developer, you'll spend most of your time in:

1. **`app/components/`** - Creating and editing components
2. **`test/components/previews/`** - Documenting components in Lookbook
3. **`app/assets/stylesheets/settings/`** - Updating design tokens
4. **`app/views/`** - Building pages using components

## File Paths You Can Ignore (Back-End)

These are managed by the back-end team:
- `app/controllers/` - Request handling
- `app/models/` - Database logic
- `config/` - Application configuration
- `db/` - Database files
- `config/routes.rb` - URL routing (mostly)

## Rails Conventions to Know

### ERB Templates
```erb
<%# This is a comment %>
<% # Ruby code (not output) %>
<%= # Ruby code with output %>

<%# Rendering a component: %>
<%= render ButtonComponent.new(variant: :primary) do %>
  Button Text
<% end %>

<%# Conditionals: %>
<% if @user.present? %>
  <p>Hello <%= @user.name %></p>
<% end %>
```

### Using Components in Views
```erb
<%# In any .html.erb file: %>
<div class="container">
  <%= render AlertComponent.new(
    variant: :success,
    title: "Success!"
  ) do %>
    Your form was submitted.
  <% end %>

  <%= render ButtonComponent.new(variant: :primary) do %>
    Continue
  <% end %>
</div>
```

## Development Workflow

1. **Start the server**: `bin/rails server`
2. **Make changes** to component files
3. **View in Lookbook**: http://localhost:3000/lookbook
4. **Test in app**: http://localhost:3000
5. **Refresh browser** to see changes (CSS auto-reloads)

## Key Commands

```bash
# Start development server
bin/rails server

# Start Rails console (for testing Ruby code)
bin/rails console

# Generate a new component
bin/rails generate component ComponentName

# View routes
bin/rails routes
```

## Resources for Learning

- [ViewComponent Documentation](https://viewcomponent.org/)
- [Lookbook Documentation](https://lookbook.build/)
- [BEM Methodology](https://getbem.com/)
- [ITCSS Architecture](https://www.xfive.co/blog/itcss-scalable-maintainable-css-architecture/)
- [Rails Guides](https://guides.rubyonrails.org/)

## Getting Help

When you see Ruby code you don't understand, feel free to ask! Common patterns:

- `def initialize(...)` - Component constructor (sets up variables)
- `@variable` - Instance variable (available in the template)
- `:symbol` - Ruby symbol (like a lightweight string/enum)
- `variant: :primary` - Named parameter with symbol value
- `**html_options` - Splat operator (collects remaining parameters)

## Next Steps

1. Explore the existing components in `/lookbook`
2. Try modifying a component's styles
3. Create a new component following the examples
4. Build a sample page using multiple components
5. Experiment with design tokens

Happy coding! 🎨