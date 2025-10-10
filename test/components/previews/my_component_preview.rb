class MyComponentPreview < ViewComponent::Preview
    def default
        render MyComponent.new(variant: :alert) do
            "Preview content"
        end
    end
end
