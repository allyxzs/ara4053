# Command-line demo for ARA 4053 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4053"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4053.summary(lang)
puts Ara4053.privacy_note(lang)
puts
puts "== Ideas =="
Ara4053::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4053.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4053.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4053.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4053::Task.new("venue", true), Ara4053::Task.new("cake")]
guests = [Ara4053::Guest.new("Ana", 1, true), Ara4053::Guest.new("Bob", 1)]
moments = [Ara4053::Moment.new("19:00", "arrival"), Ara4053::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4053.tasks_done(tasks)}/#{tasks.size} (#{Ara4053.progress(Ara4053.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4053.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4053.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4053.budget_share(195.5, guests.size)}"
puts Ara4053.retrospective(moments, lang)
puts Ara4053.welcome("Allyson", lang)
