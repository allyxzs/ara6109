# Command-line demo for ARA 6109 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara6109"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara6109.summary(lang)
puts Ara6109::FUNC[lang]
puts Ara6109.privacy_note(lang)
puts
puts "== Ideas =="
Ara6109::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara6109.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Leisure notes =="
Ara6109.leisure_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Budget per day (700 over 7 days): #{Ara6109.budget_per_day(700.0, 7)}"
puts "Water for 3h at 31C: #{Ara6109.water_liters(3.0, 31.0)}L"
puts "Trail 9km at 3km/h: #{Ara6109.trail_time_hours(9.0, 3.0)}h"
puts "Sunscreen reapplications in 5h: #{Ara6109.sunscreen_reapplications(5.0)}"
puts "Collection 18/24: #{Ara6109.collection_progress(18, 24)}%"
tasks = [Ara6109::Task.new("bookings", true), Ara6109::Task.new("pack")]
records = [Ara6109::Record.new("beach kit", 1, true), Ara6109::Record.new("documents", 1)]
moments = [Ara6109::Moment.new("09:00", "start"), Ara6109::Moment.new("17:30", "sunset")]
puts "Tasks: #{Ara6109.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara6109.checked_count(records)}/#{records.size}"
puts Ara6109.retrospective(moments, lang)
