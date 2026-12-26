# Command-line demo for ARA 4396 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4396"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4396.summary(lang)
puts Ara4396.privacy_note(lang)
puts
puts "== Ideas =="
Ara4396::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4396.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4396.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4396.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4396::Task.new("venue", true), Ara4396::Task.new("cake")]
guests = [Ara4396::Guest.new("Ana", 1, true), Ara4396::Guest.new("Bob", 1)]
moments = [Ara4396::Moment.new("19:00", "arrival"), Ara4396::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4396.tasks_done(tasks)}/#{tasks.size} (#{Ara4396.progress(Ara4396.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4396.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4396.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4396.budget_share(195.5, guests.size)}"
puts Ara4396.retrospective(moments, lang)
puts Ara4396.welcome("Allyson", lang)
