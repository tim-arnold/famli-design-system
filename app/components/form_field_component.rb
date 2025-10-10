# frozen_string_literal: true

# FormFieldComponent
#
# An accessible form field component that includes proper labeling, error states,
# help text, and ARIA attributes. Designed to meet WCAG 2.1 AA standards.
#
# @example Text input with label
#   <%= render FormFieldComponent.new(
#     label: "First Name",
#     name: "first_name",
#     required: true
#   ) %>
#
# @example Field with error
#   <%= render FormFieldComponent.new(
#     label: "Email Address",
#     name: "email",
#     type: "email",
#     error: "Please enter a valid email address"
#   ) %>
#
class FormFieldComponent < ViewComponent::Base
  # @param label [String] The field label text
  # @param name [String] The input name attribute
  # @param type [String] The input type (text, email, tel, etc.)
  # @param value [String, nil] The input value
  # @param placeholder [String, nil] Placeholder text
  # @param help_text [String, nil] Helpful description text
  # @param error [String, nil] Error message to display
  # @param required [Boolean] Whether the field is required
  # @param disabled [Boolean] Whether the field is disabled
  # @param html_options [Hash] Additional HTML attributes for the input
  def initialize(
    label:,
    name:,
    type: "text",
    value: nil,
    placeholder: nil,
    help_text: nil,
    error: nil,
    required: false,
    disabled: false,
    **html_options
  )
    @label = label
    @name = name
    @type = type
    @value = value
    @placeholder = placeholder
    @help_text = help_text
    @error = error
    @required = required
    @disabled = disabled
    @html_options = html_options

    # Generate unique IDs for accessibility
    @field_id = html_options[:id] || "field-#{name.parameterize}"
    @help_text_id = "#{@field_id}-help"
    @error_id = "#{@field_id}-error"
  end

  private

  def field_classes
    classes = [ "form-field" ]
    classes << "form-field--error" if @error.present?
    classes << "form-field--disabled" if @disabled
    classes.join(" ")
  end

  def input_classes
    classes = [ "form-field__input" ]
    classes << "form-field__input--error" if @error.present?
    classes.join(" ")
  end

  def input_attributes
    attributes = {
      type: @type,
      name: @name,
      id: @field_id,
      class: input_classes,
      value: @value,
      placeholder: @placeholder,
      required: @required,
      disabled: @disabled,
      "aria-required": @required.to_s,
      "aria-invalid": @error.present?.to_s
    }

    # Add aria-describedby for help text and errors
    described_by = []
    described_by << @help_text_id if @help_text.present?
    described_by << @error_id if @error.present?
    attributes["aria-describedby"] = described_by.join(" ") if described_by.any?

    attributes.merge(@html_options.except(:id))
  end
end
