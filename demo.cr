# Command-line demo for ARA 5597 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5597"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5597.summary(lang)
puts Ara5597.privacy_note(lang)
puts
puts "== Ideas =="
Ara5597::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5597.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5597.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5597.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5597::Task.new("venue", true), Ara5597::Task.new("cake")]
guests = [Ara5597::Guest.new("Ana", 1, true), Ara5597::Guest.new("Bob", 1)]
moments = [Ara5597::Moment.new("19:00", "arrival"), Ara5597::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5597.tasks_done(tasks)}/#{tasks.size} (#{Ara5597.progress(Ara5597.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5597.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5597.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5597.budget_share(195.5, guests.size)}"
puts Ara5597.retrospective(moments, lang)
puts Ara5597.welcome("Allyson", lang)
