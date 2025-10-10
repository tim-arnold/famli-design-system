# frozen_string_literal: true

# Configure ViewComponent
Rails.application.config.to_prepare do
  # Set preview paths for Lookbook
  Rails.application.config.view_component.preview_paths << Rails.root.join("test/components/previews")
end
