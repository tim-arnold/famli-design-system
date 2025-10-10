# frozen_string_literal: true

# ButtonComponent
#
# A flexible, accessible button component that supports multiple variants,
# sizes, and states. Follows WCAG 2.1 AA accessibility guidelines.
#
# @example Primary button
#   <%= render ButtonComponent.new(variant: :primary) do %>
#     Submit Application
#   <% end %>
#
# @example Secondary button with icon
#   <%= render ButtonComponent.new(variant: :secondary, size: :large) do %>
#     Cancel
#   <% end %>
#
class ButtonComponent < ViewComponent::Base
  # @param variant [Symbol] The button style variant
  # @param size [Symbol] The button size
  # @param type [String] The button type attribute (button, submit, reset)
  # @param disabled [Boolean] Whether the button is disabled
  # @param full_width [Boolean] Whether the button should be full width
  # @param html_options [Hash] Additional HTML attributes
  def initialize(
    variant: :primary,
    size: :medium,
    type: "button",
    disabled: false,
    full_width: false,
    **html_options
  )
    @variant = variant
    @size = size
    @type = type
    @disabled = disabled
    @full_width = full_width
    @html_options = html_options
  end

  private

  def button_classes
    classes = [ "button" ]
    classes << "button--#{@variant}"
    classes << "button--#{@size}"
    classes << "button--full-width" if @full_width
    classes << "button--disabled" if @disabled
    classes.join(" ")
  end

  def button_attributes
    attributes = {
      type: @type,
      class: button_classes,
      disabled: @disabled
    }
    attributes.merge(@html_options)
  end
end
