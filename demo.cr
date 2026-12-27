# Command-line demo for ARA 5316 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5316"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5316.summary(lang)
puts Ara5316.privacy_note(lang)
puts
puts "== Ideas =="
Ara5316::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5316.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5316.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5316.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5316::Task.new("venue", true), Ara5316::Task.new("cake")]
guests = [Ara5316::Guest.new("Ana", 1, true), Ara5316::Guest.new("Bob", 1)]
moments = [Ara5316::Moment.new("19:00", "arrival"), Ara5316::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5316.tasks_done(tasks)}/#{tasks.size} (#{Ara5316.progress(Ara5316.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5316.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5316.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5316.budget_share(195.5, guests.size)}"
puts Ara5316.retrospective(moments, lang)
puts Ara5316.welcome("Allyson", lang)
