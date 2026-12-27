# Command-line demo for ARA 5210 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5210"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5210.summary(lang)
puts Ara5210.privacy_note(lang)
puts
puts "== Ideas =="
Ara5210::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5210.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5210.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5210.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5210::Task.new("venue", true), Ara5210::Task.new("cake")]
guests = [Ara5210::Guest.new("Ana", 1, true), Ara5210::Guest.new("Bob", 1)]
moments = [Ara5210::Moment.new("19:00", "arrival"), Ara5210::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5210.tasks_done(tasks)}/#{tasks.size} (#{Ara5210.progress(Ara5210.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5210.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5210.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5210.budget_share(195.5, guests.size)}"
puts Ara5210.retrospective(moments, lang)
puts Ara5210.welcome("Allyson", lang)
