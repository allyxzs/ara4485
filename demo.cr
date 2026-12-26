# Command-line demo for ARA 4485 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4485"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4485.summary(lang)
puts Ara4485.privacy_note(lang)
puts
puts "== Ideas =="
Ara4485::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4485.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4485.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4485.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4485::Task.new("venue", true), Ara4485::Task.new("cake")]
guests = [Ara4485::Guest.new("Ana", 1, true), Ara4485::Guest.new("Bob", 1)]
moments = [Ara4485::Moment.new("19:00", "arrival"), Ara4485::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4485.tasks_done(tasks)}/#{tasks.size} (#{Ara4485.progress(Ara4485.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4485.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4485.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4485.budget_share(195.5, guests.size)}"
puts Ara4485.retrospective(moments, lang)
puts Ara4485.welcome("Allyson", lang)
