class AllMessages < ApplicationRecord
    validates :message, presence: true
end
