# Inspect bloc
def what_is_it?(&block)
  puts block.class
end

what_is_it? {}

# Créer un Proc
Proc.new { |arg1, arg2| puts "#{arg1} / #{arg2}" }
proc { |arg1, arg2| puts "#{arg1} / #{arg2}" }

# Appel d'un Proc
a = Proc.new { |arg1, arg2| puts "#{arg1} / #{arg2}" }
a.call(42, 43)

# Arguments optionnels
a = Proc.new { |n| puts n }
a.call(42)
a.call
a.call(42, 43, 44)

# Passer un Proc en tant que bloc
array = [1, 2, 3, 4, 5]
my_proc = Proc.new { |n| puts "-> #{n}" }
array.each(&my_proc)
