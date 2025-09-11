class FixAttendanceForeignKey < ActiveRecord::Migration[8.0]
  def change
    remove_reference :attendances, :attendee, index: true, foreign_key: false
    add_reference :attendances, :attendee, null: false, foreign_key: { to_table: :users }
  end
end
