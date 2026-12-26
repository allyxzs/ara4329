# Command-line demo for ARA 4329 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4329"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4329.summary(lang)
puts Ara4329.privacy_note(lang)
puts
puts "== Ideas =="
Ara4329::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4329.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4329.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4329.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4329::Task.new("venue", true), Ara4329::Task.new("cake")]
guests = [Ara4329::Guest.new("Ana", 1, true), Ara4329::Guest.new("Bob", 1)]
moments = [Ara4329::Moment.new("19:00", "arrival"), Ara4329::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4329.tasks_done(tasks)}/#{tasks.size} (#{Ara4329.progress(Ara4329.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4329.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4329.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4329.budget_share(195.5, guests.size)}"
puts Ara4329.retrospective(moments, lang)
puts Ara4329.welcome("Allyson", lang)
