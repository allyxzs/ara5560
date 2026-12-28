# Command-line demo for ARA 5560 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5560"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5560.summary(lang)
puts Ara5560.privacy_note(lang)
puts
puts "== Ideas =="
Ara5560::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5560.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5560.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5560.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5560::Task.new("venue", true), Ara5560::Task.new("cake")]
guests = [Ara5560::Guest.new("Ana", 1, true), Ara5560::Guest.new("Bob", 1)]
moments = [Ara5560::Moment.new("19:00", "arrival"), Ara5560::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5560.tasks_done(tasks)}/#{tasks.size} (#{Ara5560.progress(Ara5560.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5560.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5560.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5560.budget_share(195.5, guests.size)}"
puts Ara5560.retrospective(moments, lang)
puts Ara5560.welcome("Allyson", lang)
