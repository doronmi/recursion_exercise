def fibonacci_recursive(n)
  return 0 if n == 1
  return 1 if n == 2
  fibonacci_recursive(n-1) + fibonacci_recursive(n-2)
end

def fibonacci_iterative(n)
  arr = Array.new(n)
  arr[0] = 0
  arr[1] = 1
  arr.each_index do |i|
    arr[i] = arr[i-1] + arr[i-2] if i > 1
  end
  arr
end

n = 10
p "Fibonacci series to #{n} is #{fibonacci_iterative(n)}"
puts

i=1
while i <= n
  puts "Fibonacci element #{i} is #{fibonacci_recursive(i)}"
  i +=1
end
