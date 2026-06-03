## azure cloud engineering lab 
provider "azurerm" {
  features {}
}   
resource "azuread_group" "Government" {
  display_name     = "Government"
  security_enabled = true
}   
resource "azuread_group" "Teachers" {
  display_name     = "Teachers"
  security_enabled = true
}       
resource "azuread_group" "Doctors" {
  display_name     = "Doctors"
  security_enabled = true
}   
resource "azuread_user" "Mikevick" {
  user_principal_name = "mike.vick@robertnoord500gmail716.onmicrosoft.com"
  display_name        = "Mike Vick"
  password            = "AzureSecureA@2024Pass!"
}      
resource "azuread_user" "JohnSmith" {
  user_principal_name = "john.smith@robertnoord500gmail716.onmicrosoft.com"
  display_name        = "John Smith"
  password            = "AzureSecureB@2024Pass!"
}   
resource "azuread_user" "JaneDoe" {
  user_principal_name = "jane.doe@robertnoord500gmail716.onmicrosoft.com"
  display_name        = "Jane Doe"
  password            = "AzureSecureC@2024Pass!"
}

# Create 50 users distributed across 3 groups
locals {
  user_names = [
    "James Wilson", "Mary Johnson", "Robert Brown", "Patricia Davis", "Michael Miller",
    "Jennifer Moore", "William Taylor", "Linda Anderson", "David Thomas", "Barbara Jackson",
    "Richard White", "Susan Harris", "Joseph Martin", "Jessica Thompson", "Charles Garcia",
    "Sarah Martinez", "Christopher Robinson", "Karen Clark", "Donald Rodriguez", "Nancy Lewis",
    "Matthew Lee", "Lisa Walker", "Mark Hall", "Betty Young", "Donald Hernandez",
    "Dorothy King", "Steven Wright", "Carolyn Lopez", "Paul Hill", "Diane Scott",
    "Andrew Green", "Julie Maxwell", "Joshua Adams", "Joyce Nelson", "Kenneth Bell",
    "Evelyn Harper", "Kevin Powell", "Martha Summers", "Brian Long", "Frances Palmer",
    "George Hudson", "Phyllis Gordon", "Edward Freeman", "Olivia Mccarthy", "Ronald Webb",
    "Daniel Hayes", "Ruth Dixon", "Matthew Howell", "Catherine Cline", "Anthony Meadows"
  ]

  users = {
    for i in range(1, 51) : "user${i}" => {
      name     = local.user_names[i - 1]
      upn      = "user${i}@robertnoord500gmail716.onmicrosoft.com"
      password = "AzureSecure${substr("ABCDEFGHIJKLMNOPQRSTUVWXYZ", (i - 1) % 26, 1)}@2024Pass!"
      group    = ["Government", "Teachers", "Doctors"][i % 3]
    }
  }
}

resource "azuread_user" "users" {
  for_each            = local.users
  user_principal_name = each.value.upn
  display_name        = each.value.name
  password            = each.value.password
}

# Assign users to Government group
resource "azuread_group_member" "government_members" {
  for_each            = { for k, v in local.users : k => v if v.group == "Government" }
  group_object_id    = azuread_group.Government.object_id
  member_object_id   = azuread_user.users[each.key].object_id
}

# Assign users to Teachers group
resource "azuread_group_member" "teachers_members" {
  for_each            = { for k, v in local.users : k => v if v.group == "Teachers" }
  group_object_id    = azuread_group.Teachers.object_id
  member_object_id   = azuread_user.users[each.key].object_id
}

# Assign users to Doctors group
resource "azuread_group_member" "doctors_members" {
  for_each            = { for k, v in local.users : k => v if v.group == "Doctors" }
  group_object_id    = azuread_group.Doctors.object_id
  member_object_id   = azuread_user.users[each.key].object_id
}
