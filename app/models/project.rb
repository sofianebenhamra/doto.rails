class Project < ApplicationRecord
    has_many :todos, dependent: :destroy
    validates :name, presence: {message: "Quel nom a votre projet ?"}
end