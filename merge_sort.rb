def merge_sort(arr)
  return arr if arr.size == 1
  splitted_arrays = split_array(arr)
  sorted_left = merge_sort(splitted_arrays[0])
  sorted_right = merge_sort(splitted_arrays[1])
  res = combine(sorted_left,sorted_right)
  res
end

def split_array(arr)
  split_point = (arr.size / 2).floor
  arr1 = arr.slice(0,split_point)
  arr2 = arr.slice(split_point,arr.size)
  return [arr1,arr2]
end


def combine(arr1,arr2)
  combined_arr = []
  index1 = 0
  index2 = 0
  while combined_arr.size < arr1.size + arr2.size
    # check exhustion
    if index1 == arr1.size # arr1 is done
      combined_arr += arr2.slice(index2..arr2.size) # add the rest of arr2 to the combined array and break
      break
    end
    if index2 == arr2.size # arr2 is done
      combined_arr += arr1.slice(index1..arr1.size) # add the rest of arr1 to the combined array and break
      break
    end

    # put the smaller item into the combined array
    if arr1[index1] < arr2[index2]
      combined_arr << arr1[index1]
      index1 +=1
    else
      combined_arr << arr2[index2]
      index2 +=1
    end
  end
  combined_arr
end

arr = [3, 2, 1, 13, 8, 0, 1]
p "Original array: #{arr}"
puts
p "Sorted array: #{merge_sort(arr)}"
