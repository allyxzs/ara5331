# Command-line demo for ARA 5331 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5331"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5331.summary(lang)
puts Ara5331.privacy_note(lang)
puts
puts "== Ideas =="
Ara5331::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5331.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5331.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5331.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5331::Task.new("venue", true), Ara5331::Task.new("cake")]
guests = [Ara5331::Guest.new("Ana", 1, true), Ara5331::Guest.new("Bob", 1)]
moments = [Ara5331::Moment.new("19:00", "arrival"), Ara5331::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5331.tasks_done(tasks)}/#{tasks.size} (#{Ara5331.progress(Ara5331.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5331.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5331.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5331.budget_share(195.5, guests.size)}"
puts Ara5331.retrospective(moments, lang)
puts Ara5331.welcome("Allyson", lang)
