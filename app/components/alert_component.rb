# frozen_string_literal: true

# AlertComponent
#
# An accessible alert/notification component for displaying important messages
# to users. Supports multiple severity levels and optional dismiss functionality.
# Uses ARIA roles and live regions for screen reader accessibility.
#
# @example Success alert
#   <%= render AlertComponent.new(variant: :success, title: "Success!") do %>
#     Your application has been submitted.
#   <% end %>
#
# @example Dismissible error alert
#   <%= render AlertComponent.new(variant: :error, dismissible: true) do %>
#     Please correct the errors below.
#   <% end %>
#
class AlertComponent < ViewComponent::Base
  # @param variant [Symbol] The alert severity level (info, success, warning, error)
  # @param title [String, nil] Optional alert title
  # @param dismissible [Boolean] Whether the alert can be dismissed
  # @param role [String] ARIA role for the alert
  # @param html_options [Hash] Additional HTML attributes
  def initialize(
    variant: :info,
    title: nil,
    dismissible: false,
    role: nil,
    **html_options
  )
    @variant = variant
    @title = title
    @dismissible = dismissible
    @role = role || aria_role
    @html_options = html_options
  end

  private

  def alert_classes
    classes = [ "alert" ]
    classes << "alert--#{@variant}"
    classes.join(" ")
  end

  def alert_attributes
    attributes = {
      class: alert_classes,
      role: @role,
      "aria-live": aria_live,
      "aria-atomic": "true"
    }
    attributes.merge(@html_options)
  end

  # Determine appropriate ARIA role based on variant
  def aria_role
    case @variant
    when :error
      "alert"
    when :warning
      "alert"
    else
      "status"
    end
  end

  # Determine appropriate aria-live value
  def aria_live
    case @variant
    when :error
      "assertive"
    else
      "polite"
    end
  end

  def icon_svg
    case @variant
    when :success
      success_icon
    when :warning
      warning_icon
    when :error
      error_icon
    else
      info_icon
    end
  end

  def info_icon
    '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor" class="alert__icon" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="M11.25 11.25l.041-.02a.75.75 0 011.063.852l-.708 2.836a.75.75 0 001.063.853l.041-.021M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-9-3.75h.008v.008H12V8.25z" /></svg>'.html_safe
  end

  def success_icon
    '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor" class="alert__icon" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'.html_safe
  end

  def warning_icon
    '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor" class="alert__icon" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m-9.303 3.376c-.866 1.5.217 3.374 1.948 3.374h14.71c1.73 0 2.813-1.874 1.948-3.374L13.949 3.378c-.866-1.5-3.032-1.5-3.898 0L2.697 16.126zM12 15.75h.007v.008H12v-.008z" /></svg>'.html_safe
  end

  def error_icon
    '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor" class="alert__icon" aria-hidden="true"><path stroke-linecap="round" stroke-linejoin="round" d="M9.75 9.75l4.5 4.5m0-4.5l-4.5 4.5M21 12a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'.html_safe
  end
end
