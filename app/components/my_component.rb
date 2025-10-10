class MyComponent < ViewComponent::Base
    def initialize(variant: :default)
        @variant = variant
    end
end
