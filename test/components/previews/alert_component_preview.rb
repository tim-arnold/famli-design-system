# frozen_string_literal: true

# @label Alert
# @display bg_color "#ffffff"
class AlertComponentPreview < ViewComponent::Preview
  # Info alert for general information
  # @label Info
  def info
    render AlertComponent.new(variant: :info, title: "Information") do
      "Your session will expire in 10 minutes. Please save your work."
    end
  end

  # Success alert for positive confirmation
  # @label Success
  def success
    render AlertComponent.new(variant: :success, title: "Application Submitted") do
      "Your FAMLI claim has been successfully submitted. You will receive a confirmation email shortly."
    end
  end

  # Warning alert for important notices
  # @label Warning
  def warning
    render AlertComponent.new(variant: :warning, title: "Action Required") do
      "You have incomplete information in your application. Please review and complete all required fields."
    end
  end

  # Error alert for problems
  # @label Error
  def error
    render AlertComponent.new(variant: :error, title: "Submission Error") do
      "There was a problem submitting your application. Please check the errors below and try again."
    end
  end

  # Dismissible alert
  # @label Dismissible
  def dismissible
    render AlertComponent.new(variant: :info, dismissible: true) do
      "This alert can be dismissed by clicking the × button."
    end
  end

  # Alert without title
  # @label Without Title
  def without_title
    render AlertComponent.new(variant: :success) do
      "Your changes have been saved."
    end
  end

  # All alert variants
  # @label All Variants
  def all_variants
    render_with_template
  end
end
