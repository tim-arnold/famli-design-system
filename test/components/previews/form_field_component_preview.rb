# frozen_string_literal: true

# @label Form Field
# @display bg_color "#ffffff"
class FormFieldComponentPreview < ViewComponent::Preview
  # Basic text input field
  # @label Basic Input
  def basic
    render FormFieldComponent.new(
      label: "First Name",
      name: "first_name"
    )
  end

  # Required field with help text
  # @label Required with Help Text
  def required_with_help
    render FormFieldComponent.new(
      label: "Social Security Number",
      name: "ssn",
      type: "text",
      help_text: "Format: XXX-XX-XXXX",
      required: true
    )
  end

  # Field with error message
  # @label With Error
  def with_error
    render FormFieldComponent.new(
      label: "Email Address",
      name: "email",
      type: "email",
      value: "invalid-email",
      error: "Please enter a valid email address"
    )
  end

  # Disabled field
  # @label Disabled
  def disabled
    render FormFieldComponent.new(
      label: "Account Number",
      name: "account",
      value: "123456789",
      disabled: true
    )
  end

  # Email input
  # @label Email Type
  def email
    render FormFieldComponent.new(
      label: "Email Address",
      name: "email",
      type: "email",
      placeholder: "you@example.com"
    )
  end

  # Telephone input
  # @label Telephone Type
  def telephone
    render FormFieldComponent.new(
      label: "Phone Number",
      name: "phone",
      type: "tel",
      help_text: "We'll only use this to contact you about your claim.",
      placeholder: "(555) 123-4567"
    )
  end

  # Complete form example
  # @label Complete Form
  def complete_form
    render_with_template
  end
end
