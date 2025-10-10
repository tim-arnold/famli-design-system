# frozen_string_literal: true

# @label Button
# @display bg_color "#f8f9fa"
class ButtonComponentPreview < ViewComponent::Preview
  # Primary button for main actions
  # @label Primary
  def primary
    render ButtonComponent.new(variant: :primary) do
      "Submit Application"
    end
  end

  # Secondary button for alternative actions
  # @label Secondary
  def secondary
    render ButtonComponent.new(variant: :secondary) do
      "Cancel"
    end
  end

  # Tertiary button for subtle actions
  # @label Tertiary
  def tertiary
    render ButtonComponent.new(variant: :tertiary) do
      "Learn More"
    end
  end

  # Danger button for destructive actions
  # @label Danger
  def danger
    render ButtonComponent.new(variant: :danger) do
      "Delete Account"
    end
  end

  def ghost
      render ButtonComponent.new(variant: :ghost) do
          "Ghost Button"
      end
  end

  # Small button size
  # @label Small Size
  def small
    render ButtonComponent.new(size: :small) do
      "Small Button"
    end
  end

  # Medium button size (default)
  # @label Medium Size
  def medium
    render ButtonComponent.new(size: :medium) do
      "Medium Button"
    end
  end

  # Large button size
  # @label Large Size
  def large
    render ButtonComponent.new(size: :large) do
      "Large Button"
    end
  end

  # Disabled button state
  # @label Disabled
  def disabled
    render ButtonComponent.new(disabled: true) do
      "Disabled Button"
    end
  end

  # Full width button
  # @label Full Width
  def full_width
    render ButtonComponent.new(full_width: true) do
      "Full Width Button"
    end
  end

  # All button variants together
  # @label All Variants
  def all_variants
    render_with_template
  end
end
