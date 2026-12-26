# Command-line demo for ARA 4300 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4300"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4300.summary(lang)
puts Ara4300.privacy_note(lang)
puts
puts "== Ideas =="
Ara4300::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4300.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4300.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4300.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4300::Task.new("venue", true), Ara4300::Task.new("cake")]
guests = [Ara4300::Guest.new("Ana", 1, true), Ara4300::Guest.new("Bob", 1)]
moments = [Ara4300::Moment.new("19:00", "arrival"), Ara4300::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4300.tasks_done(tasks)}/#{tasks.size} (#{Ara4300.progress(Ara4300.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4300.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4300.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4300.budget_share(195.5, guests.size)}"
puts Ara4300.retrospective(moments, lang)
puts Ara4300.welcome("Allyson", lang)
