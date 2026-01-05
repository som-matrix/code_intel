module CodeIntel
  class Chat < ApplicationRecord
    has_many :messages, class_name: "CodeIntel::Message", dependent: :destroy
  end
end
