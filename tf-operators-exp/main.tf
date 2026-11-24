terraform {
  
}
  

locals {
  mul = 2*10
  eq = (10<20)
}

output "name" {
  value = local.mul
}