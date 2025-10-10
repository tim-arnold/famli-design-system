# Rails for Front-End Developers: Lesson Plan

A structured learning path for mastering Rails from a front-end perspective, specifically focused on design system development for civic tech applications like FAMLI.

## 🎯 Learning Goals

By the end of this plan, you'll be able to:
- Build and maintain a professional Rails design system
- Create accessible, reusable ViewComponents
- Work confidently with ERB templates and Ruby basics
- Collaborate effectively with back-end Rails developers
- Navigate a Rails codebase and understand the conventions

---

## 📚 Lesson 1: Understanding the Rails Landscape (30 minutes)

**Goal:** Get oriented in a Rails application from a front-end perspective

### Topics
- **Rails directory structure** - What matters to you vs. what's back-end
- **MVC pattern** - How it relates to your front-end work
- **Asset pipeline** - Where your CSS/JS lives and how it's compiled
- **ERB basics** - The templating language you'll use

### Exercises
1. ✅ **Explore the codebase structure**
   - Open the project and identify: `app/components/`, `app/assets/stylesheets/`, `app/views/`
   - Find where the homepage lives (`app/views/pages/home.html.erb`)
   - Locate the main stylesheet (`app/assets/stylesheets/application.scss`)

2. ✅ **Make a simple change**
   - Edit the homepage title in `app/views/pages/home.html.erb`
   - Change a color in `app/assets/stylesheets/settings/_custom-properties.scss`
   - Refresh browser and observe changes

3. ✅ **Understand ERB syntax**
   - Read through `app/views/pages/home.html.erb`
   - Identify: `<%= %>` (output), `<% %>` (code), `<%# %>` (comments)
   - Practice: Add a new section to the homepage using ERB

### Key Takeaways
- Rails follows "Convention over Configuration"
- Front-end work happens primarily in `app/components/`, `app/assets/`, and `app/views/`
- ERB is just HTML with Ruby sprinkled in

---

## 📚 Lesson 2: ViewComponents Deep Dive (1 hour)

**Goal:** Master the component architecture you'll use daily

### Topics
- **Component anatomy** - .rb (logic), .html.erb (template), .scss (styles)
- **Component parameters** - How to pass data into components
- **Content blocks** - The `content` variable (like `props.children`)
- **Component previews** - Documenting in Lookbook

### Exercises
1. ✅ **Study an existing component**
   - Open `app/components/button_component.rb`
   - Understand the `initialize` method (constructor)
   - See how `@variant`, `@size` become instance variables
   - Look at `app/components/button_component.html.erb` to see how variables are used

2. 🎯 **Modify the Button component**
   - Add a new variant called `:success` (green background)
   - Add the CSS in `button_component.scss`
   - Add a preview in `test/components/previews/button_component_preview.rb`
   - View it in Lookbook at http://localhost:3000/lookbook

3. 🎯 **Create a Badge component from scratch**
   - Create `app/components/badge_component.rb`
   - Create `app/components/badge_component.html.erb`
   - Create `app/components/badge_component.scss`
   - Implement variants: `:default`, `:success`, `:warning`, `:error`
   - Add size options: `:small`, `:medium`
   - Create a preview file
   - Import the SCSS in `application.scss`

**Badge component starter:**
```ruby
# app/components/badge_component.rb
class BadgeComponent < ViewComponent::Base
  def initialize(variant: :default, size: :medium, **html_options)
    @variant = variant
    @size = size
    @html_options = html_options
  end
end
```

### Key Takeaways
- Components are Ruby objects with templates
- Instance variables (`@variant`) are available in templates
- Each component needs its SCSS imported in `application.scss`
- Lookbook previews are your component documentation

---

## 📚 Lesson 3: SCSS Architecture & BEM (45 minutes)

**Goal:** Understand the CSS organization and maintain it properly

### Topics
- **ITCSS layers** - Settings, Tools, Generic, Elements, Components, Utilities
- **BEM naming** - Block__Element--Modifier (with max 2-3 nesting levels)
- **CSS custom properties** - The design token system
- **Component-scoped SCSS** - Keeping styles colocated

### Exercises
1. ✅ **Explore the SCSS structure**
   - Open `app/assets/stylesheets/application.scss`
   - See the import order (settings → generic → elements → components → utilities)
   - Open `settings/_custom-properties.scss` and see all the design tokens

2. 🎯 **Add new design tokens**
   - Add a new color: `--color-success-300` (medium green)
   - Add a new spacing value: `--spacing-7` (1.75rem)
   - Use them in your Badge component from Lesson 2

3. 🎯 **Practice BEM naming**
   - Refactor your Badge component SCSS to use proper BEM
   - Example:
     ```scss
     .badge {
       // Base styles

       &--success {
         // Modifier
       }

       &--small {
         // Size modifier
       }
     }
     ```
   - Keep nesting to maximum 2 levels (3 for pseudo-elements if needed)

### Key Takeaways
- ITCSS keeps CSS organized from generic to specific
- BEM prevents naming conflicts and makes styles predictable
- Design tokens (CSS custom properties) ensure consistency
- Shallow nesting = maintainable code

---

## 📚 Lesson 4: Accessibility First (1 hour)

**Goal:** Build WCAG 2.1 AA compliant components

### Topics
- **ARIA attributes** - When and how to use them
- **Semantic HTML** - Using the right elements
- **Keyboard navigation** - Focus management and tab order
- **Screen reader testing** - Understanding assistive technology
- **Color contrast** - Meeting 4.5:1 ratios

### Exercises
1. ✅ **Audit existing components**
   - Review `alert_component.rb` and see its ARIA attributes
   - Note the `role`, `aria-live`, and `aria-atomic` usage
   - Review `form_field_component.rb` and see `aria-describedby`, `aria-required`, `aria-invalid`

2. 🎯 **Make Badge accessible**
   - Add appropriate role if needed (e.g., `role="status"` for status badges)
   - Ensure color isn't the only indicator (add icon or text)
   - Test keyboard navigation (should be focusable if clickable)

3. 🎯 **Create a Modal component** (Accessibility challenge!)
   - Trap focus inside modal when open
   - Close on Escape key
   - Return focus to trigger element on close
   - Add `aria-modal="true"` and `role="dialog"`
   - Include `aria-labelledby` for title

**Modal requirements:**
- Overlay/backdrop
- Close button
- Title
- Content area
- Proper focus management
- Escape key to close

### Key Takeaways
- Accessibility is not optional for government applications
- ARIA enhances but doesn't replace semantic HTML
- Test with keyboard only (no mouse)
- Color contrast checkers are your friend

---

## 📚 Lesson 5: Working with Forms (1 hour)

**Goal:** Build accessible, user-friendly forms

### Topics
- **Form field components** - Reusable input patterns
- **Validation states** - Error messages and help text
- **Form layouts** - Multi-column, responsive patterns
- **Rails form helpers** - Understanding `form_with` (back-end integration)

### Exercises
1. ✅ **Study the FormField component**
   - Open `form_field_component.rb`
   - See how `id`, `aria-describedby`, and error states work
   - Look at the template and SCSS

2. 🎯 **Create a Select component**
   - Similar to FormField but for dropdowns
   - Support: label, options, help text, error state, required
   - Ensure proper `aria-describedby` for help text and errors
   - Add size variants (default, small, large)

3. 🎯 **Build a multi-field form**
   - Create a "Contact Information" section using:
     - FormField for name, email, phone
     - Your new Select for state/province
     - FormField with error for a required field
   - Add it to a new page or the homepage
   - Ensure all fields have proper labels and are keyboard navigable

**Select component starter:**
```ruby
class SelectComponent < ViewComponent::Base
  def initialize(label:, name:, options:, selected: nil, **args)
    @label = label
    @name = name
    @options = options  # Array of [label, value] pairs
    @selected = selected
    # ... handle error, help_text, required, etc.
  end
end
```

### Key Takeaways
- Every input needs a proper `<label>`
- Error messages should be programmatically associated (aria-describedby)
- Help text improves usability
- Consistent form components = better UX

---

## 📚 Lesson 6: Ruby Basics for Templates (45 minutes)

**Goal:** Understand just enough Ruby to work effectively in ERB

### Topics
- **Variables and string interpolation** - `"Hello #{name}"`
- **Conditionals** - `if`, `elsif`, `else`, `unless`
- **Loops** - `each`, `times`, `map`
- **Symbols** - `:primary`, `:success` (like enums)
- **Hashes** - `{ variant: :primary, size: :large }`
- **Methods** - `def`, parameters, return values

### Exercises
1. 🎯 **Conditional rendering practice**
   ```erb
   <% if user_logged_in? %>
     <p>Welcome back!</p>
   <% else %>
     <p>Please log in</p>
   <% end %>
   ```
   Add this pattern to the homepage (mock the `user_logged_in?` method for now)

2. 🎯 **Loop through data**
   Create an array of notification objects and render them:
   ```erb
   <% notifications = [
     { variant: :success, message: "Profile updated" },
     { variant: :warning, message: "Payment due soon" },
     { variant: :error, message: "Verification failed" }
   ] %>

   <% notifications.each do |notification| %>
     <%= render AlertComponent.new(variant: notification[:variant]) do %>
       <%= notification[:message] %>
     <% end %>
   <% end %>
   ```

3. 🎯 **Helper method practice**
   In `app/helpers/application_helper.rb`, create:
   ```ruby
   def status_badge_variant(status)
     case status
     when 'approved' then :success
     when 'pending' then :warning
     when 'rejected' then :error
     else :default
     end
   end
   ```
   Use it in a view to render status badges

### Key Takeaways
- Ruby syntax is readable and English-like
- `@variable` = instance variable (from controller/component)
- `variable` = local variable (defined in template)
- Symbols (`:success`) are like constants
- Hashes are like JavaScript objects

---

## 📚 Lesson 7: Responsive Design Patterns (45 minutes)

**Goal:** Build mobile-first, responsive components

### Topics
- **CSS Grid and Flexbox** - Modern layout techniques
- **Responsive utilities** - Helper classes for common patterns
- **Breakpoint system** - When to use media queries
- **Mobile-first approach** - Start small, add complexity

### Exercises
1. 🎯 **Create a Card component**
   - Responsive layout (stack on mobile, side-by-side on desktop)
   - Optional image
   - Title, description, footer
   - Action buttons

   **Responsive pattern:**
   ```scss
   .card {
     display: flex;
     flex-direction: column;

     @media (min-width: 768px) {
       flex-direction: row;
     }
   }
   ```

2. 🎯 **Build a responsive grid**
   - Create a utility class for responsive columns
   - Use CSS Grid with auto-fit
   ```scss
   .grid {
     display: grid;
     grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
     gap: var(--spacing-4);
   }
   ```

3. 🎯 **Test on different viewports**
   - Use browser DevTools
   - Test mobile (375px), tablet (768px), desktop (1280px)
   - Ensure touch targets are minimum 44x44px

### Key Takeaways
- Mobile-first = better performance
- Use CSS custom properties for breakpoints
- Grid and Flexbox solve most layout challenges
- Test on real devices when possible

---

## 📚 Lesson 8: Component Composition (1 hour)

**Goal:** Build complex UIs from simple components

### Topics
- **Atomic design** - Atoms → Molecules → Organisms
- **Component composition** - Using components within components
- **Slots pattern** - Named content areas
- **Compound components** - Components that work together

### Exercises
1. 🎯 **Create a Card with Badge**
   - Use your Card component
   - Add a Badge in the header
   - Example: "New" badge on a news card
   ```erb
   <%= render CardComponent.new do %>
     <div class="card__header">
       <h3>Article Title</h3>
       <%= render BadgeComponent.new(variant: :success) do %>
         New
       <% end %>
     </div>
     <div class="card__body">
       Article content...
     </div>
   <% end %>
   ```

2. 🎯 **Build a Status Card** (molecule)
   Combines: Card + Badge + Button
   - Shows claim status
   - Badge indicates status (Pending, Approved, Rejected)
   - Action button at bottom
   ```ruby
   class StatusCardComponent < ViewComponent::Base
     def initialize(title:, status:, description:, action_text: "View Details")
       @title = title
       @status = status
       @description = description
       @action_text = action_text
     end

     def status_variant
       case @status
       when 'approved' then :success
       when 'pending' then :warning
       when 'rejected' then :error
       end
     end
   end
   ```

3. 🎯 **Create a Dashboard page** (organism)
   - Use multiple StatusCards in a grid
   - Add an Alert at the top
   - Show realistic FAMLI data (mock it)

### Key Takeaways
- Small, focused components are easier to maintain
- Composition is more flexible than inheritance
- Name components by their purpose, not their appearance
- Document component relationships in Lookbook

---

## 📚 Lesson 9: Hotwire Basics (Optional - 1 hour)

**Goal:** Add interactivity without heavy JavaScript

### Topics
- **Turbo Frames** - Partial page updates
- **Turbo Streams** - Server-pushed updates
- **Stimulus** - Lightweight JavaScript sprinkles
- **Progressive enhancement** - Works without JS

### Exercises
1. 🎯 **Dismissible Alert with Stimulus**
   ```javascript
   // app/javascript/controllers/dismissible_controller.js
   import { Controller } from "@hotwired/stimulus"

   export default class extends Controller {
     dismiss() {
       this.element.remove()
     }
   }
   ```

   ```erb
   <div data-controller="dismissible" class="alert">
     <button data-action="click->dismissible#dismiss">×</button>
     Alert content
   </div>
   ```

2. 🎯 **Modal with Stimulus**
   - Open/close modal
   - Trap focus
   - Handle Escape key
   - Backdrop click to close

3. 🎯 **Form validation with Stimulus**
   - Client-side validation
   - Show/hide error messages
   - Disable submit until valid

### Key Takeaways
- Hotwire = HTML over the wire
- Stimulus connects JavaScript to DOM elements
- Progressive enhancement = works without JS
- Less JavaScript = faster, more maintainable

---

## 📚 Lesson 10: Real-World Workflow (1 hour)

**Goal:** Practice the full component development cycle

### The Challenge: Build a "Claim Application Wizard"

**Requirements:**
1. Multi-step form (Personal Info → Employment → Leave Details → Review)
2. Progress indicator showing current step
3. Step navigation (Next, Previous, Submit)
4. Form validation on each step
5. All components accessible
6. Responsive design
7. Documented in Lookbook

**Components you'll create:**
- `StepIndicatorComponent` - Shows progress (Step 1 of 4)
- `WizardStepComponent` - Wraps each step
- `WizardNavComponent` - Next/Previous buttons
- `ReviewSummaryComponent` - Shows all entered data

**Process:**
1. Plan component hierarchy on paper
2. Create components one at a time
3. Build Lookbook previews as you go
4. Test accessibility with keyboard only
5. Test responsive breakpoints
6. Refine styles and interactions

**Bonus challenges:**
- Save progress to localStorage (Stimulus)
- Add field-level inline validation
- Include a "Save Draft" option
- Add loading states for Submit button

### Key Takeaways
- Plan before coding
- Build components incrementally
- Document as you build
- Test early and often
- Accessibility is part of the definition of "done"

---

## 🎓 Graduation Project: FAMLI Component Library

**Goal:** Build a production-ready subset of a FAMLI design system

### The Brief
Create a mini component library for Maryland FAMLI that includes:

**Required Components:**
1. **ClaimCard** - Displays claim summary
2. **EligibilityChecker** - Interactive form to check eligibility
3. **DocumentUpload** - File upload with drag-and-drop
4. **TimelineComponent** - Shows claim status history
5. **ContactCard** - Support contact information
6. **FAQAccordion** - Expandable questions/answers

**Requirements:**
- ✅ All components WCAG 2.1 AA compliant
- ✅ Fully responsive (mobile, tablet, desktop)
- ✅ Documented in Lookbook with multiple examples
- ✅ Follows BEM naming convention (max 2-3 levels nesting)
- ✅ Uses design tokens from `_custom-properties.scss`
- ✅ Includes both happy path and error states
- ✅ Works without JavaScript (progressive enhancement)

**Deliverables:**
1. All component files (.rb, .html.erb, .scss)
2. Lookbook previews showing all variants
3. A demo page showing them working together
4. README documenting component APIs

**Evaluation criteria:**
- Code quality and organization
- Accessibility compliance
- Visual polish and attention to detail
- Documentation quality
- Responsive behavior
- Component reusability

---

## 📖 Additional Resources

### Rails Guides
- [Layouts and Rendering](https://guides.rubyonrails.org/layouts_and_rendering.html)
- [Asset Pipeline](https://guides.rubyonrails.org/asset_pipeline.html)
- [Working with JavaScript](https://guides.rubyonrails.org/working_with_javascript_in_rails.html)

### ViewComponent
- [Official Documentation](https://viewcomponent.org/)
- [Best Practices Guide](https://viewcomponent.org/guide/best-practices.html)
- [Testing Components](https://viewcomponent.org/guide/testing.html)

### Accessibility
- [WCAG 2.1 Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)
- [ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)
- [WebAIM Resources](https://webaim.org/resources/)

### Design Systems
- [U.S. Web Design System](https://designsystem.digital.gov/) - Government design system
- [GOV.UK Design System](https://design-system.service.gov.uk/)
- [Atomic Design](https://bradfrost.com/blog/post/atomic-web-design/)

### Tools
- [Lookbook](https://lookbook.build/)
- [Hotwire](https://hotwired.dev/)
- [Stimulus](https://stimulus.hotwired.dev/)

---

## 🎯 Next Steps

After completing this lesson plan:

1. **Contribute to open source** - Many Rails design systems on GitHub
2. **Build a portfolio project** - Create your own component library
3. **Learn deeper Rails** - Controllers, models, testing
4. **Join the community** - Rails forums, Discord, conferences
5. **Apply for the FAMLI role!** - You're ready! 🚀

---

## 💡 Tips for Success

1. **Practice daily** - Even 30 minutes helps
2. **Build real things** - Don't just follow tutorials
3. **Read other people's code** - Open source Rails apps
4. **Ask questions** - Rails community is friendly
5. **Document what you learn** - Blog, notes, README files
6. **Focus on accessibility** - It's a differentiator
7. **Master the fundamentals** - CSS, HTML, a11y matter most
8. **Learn keyboard shortcuts** - Rails console, editor, browser DevTools
9. **Use the Rails console** - Great for experimenting
10. **Have fun!** - Rails is designed to make developers happy

---

**Remember:** You don't need to know ALL of Rails to be effective as a front-end developer. Focus on ViewComponents, ERB, and the asset pipeline. The rest will come with time and experience.

Good luck! 🎉