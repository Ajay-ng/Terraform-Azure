terraform {
  
}

locals {
  value = "HELLO WORLD"
}
 
 variable "string_list" {
   type = list(string)
   default = [ "server 1","sever 2","server 3" ]
 }

 output "output" {
   #value = lower(local.value)
    #value = join(", ",var.string_list)
   # value = split(",",local.value)
   value = main(1,2,3,4,5)
 }

#In simple words, functions help us process data easily in Terraform.


#Let's understand each function with examples.
#Function	Why we use it
#length()	Counts items or characters
#upper()	Converts text to uppercase
#lower()	Converts text to lowercase
#join()	Combines list items into a string
#split()	Converts a string into a list
#lookup()	Gets a value from a map
#concat()	Combines multiple lists
#contains()	Checks whether a value exists
#distinct()	Removes duplicate values
#sort()	Sorts list values
#max()	Finds the highest number
#min()	Finds the lowest number
#file()	Reads file content
#element()	Gets an element from a list