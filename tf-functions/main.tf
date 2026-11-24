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