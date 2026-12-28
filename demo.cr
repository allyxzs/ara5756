# Command-line demo for ARA 5756 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5756"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5756.summary(lang)
puts Ara5756.privacy_note(lang)
puts
puts "== Ideas =="
Ara5756::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5756.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5756.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5756.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5756::Task.new("venue", true), Ara5756::Task.new("cake")]
guests = [Ara5756::Guest.new("Ana", 1, true), Ara5756::Guest.new("Bob", 1)]
moments = [Ara5756::Moment.new("19:00", "arrival"), Ara5756::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5756.tasks_done(tasks)}/#{tasks.size} (#{Ara5756.progress(Ara5756.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5756.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5756.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5756.budget_share(195.5, guests.size)}"
puts Ara5756.retrospective(moments, lang)
puts Ara5756.welcome("Allyson", lang)
