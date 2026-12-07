# frozen_string_literal: true

# Redmine 6 has ApplicationRecord (and additionals 4.x dropped AdditionalsApplicationRecord),
# Redmine 5.1 has no ApplicationRecord: use ActiveRecord::Base there.
class IssueViewColumn < (defined?(ApplicationRecord) ? ApplicationRecord : ActiveRecord::Base)
  belongs_to :project

  scope :sorted, -> { order :position }
end
