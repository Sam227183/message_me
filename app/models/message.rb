class Message < ApplicationRecord
  after_create_commit { broadcast_append_to "chatroom" }
  belongs_to :user
  validates :body, presence: true
end
