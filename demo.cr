# Command-line demo for ARA 5445 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5445"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5445.summary(lang)
puts Ara5445.privacy_note(lang)
puts
puts "== Ideas =="
Ara5445::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5445.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5445.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5445.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5445::Task.new("venue", true), Ara5445::Task.new("cake")]
guests = [Ara5445::Guest.new("Ana", 1, true), Ara5445::Guest.new("Bob", 1)]
moments = [Ara5445::Moment.new("19:00", "arrival"), Ara5445::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5445.tasks_done(tasks)}/#{tasks.size} (#{Ara5445.progress(Ara5445.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5445.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5445.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5445.budget_share(195.5, guests.size)}"
puts Ara5445.retrospective(moments, lang)
puts Ara5445.welcome("Allyson", lang)
