#function to get the menu. used when the user cant spell, has fat fingers, or forgot what was shown to them 5 lines above
function Get-Menu () { #simply writes out the menu
  Write-Host "Here is our menu:
Coffee (Small, Medium, Large)
Donut (Chocolate, Boston Cream, Plain)`n`n" #`n creates a new line without having to add a bunch of clutter on my end
}

$list = @() #creating list array for the receipt
$price = 0 #creating the price and setting it to 0
$i = 0 #sets the loop iterations to 0

$start = Read-Host "Hello! Would you like to place an order?"
$yes = "yes", "sure", "okay", "y", "ok" #allows multiple ways of saying yes because who doesnt like options

if($start -in $yes) { #checks if the users input was any of the variations of yes and proceeds if so
Write-Host "
Great! What can I get for you?`n"
Get-Menu #calls our menu function

$cnt = Read-Host "How many items would you like?" #its count i swear!
$cnt = $cnt -as [int] #converts the input to an integer
if($cnt -is [int] ) { #makes sure the user isnt trying to be fancy and spell out the number of items theyd like to order
While($cnt -ge 1) { #runs this loop while the number of items to order is 1 or above
  $i++ #counts up our loop iterations
  $itemsin =  Read-Host "`nEnter item number $i "
  $items = $itemsin.ToLower() #converts the users input to all lowercase (im not even sure i need this but jonathan mentioned using it and i added it)
  foreach ($item in $items){ #loops "for each" item the user inputs
  
    switch ($item) { #depending on the users input it will do a different thing
        "Coffee"  { $cnt-- #counts down the number of items to be ordered
        $sizein = Read-Host "What size would you like? (Small, Medium, or Large)"
        $size = $sizein.ToLower()
          switch ($size) { 
          "small" { 
            $price = $price + 1.58 #adds the price onto the total for the receipt
            $list += "Small Coffee                      `$1.58`n" #these add the individual item name and price to the $list array for the receipt
          }
          "medium" { 
            $price = $price + 1.83
            $list += "Medium Coffee                     `$1.83`n" 
          }
          "large" { 
            $price = $price + 2.15
            $list += "Large Coffee                      `$2.15`n"
          }
          Default {"`nThat's not the response I was expecting.. Please try again.`n" #if they try to get an extra large or a venti it will do this
          $i-- #counts down the iterations so this doesnt count
          $cnt++ #counts back up the number of items they want to order
          Get-Menu #displays the menu again so they surely wont mess it up this time
          }
          }
        }
        "Donut" { $cnt-- #i just realized this and coffee have been capatalized so i didnt need the .ToLower... not changing it now it works.
          $kindin = Read-Host "What kind of Donut would you like? (Chocolate, Boston Cream, Plain)"
          $kind = $kindin.ToLower()
            switch ($kind) {
              "boston cream" { 
                $price = $price + 1.69
                $list += "Boston Cream Donut                `$1.69`n" #i also took the time to perfectly space out the price to line up with the 
              }
              "chocolate" { 
                $price = $price + 1.69
                $list += "Chocolate Donut                   `$1.69`n" #date on the receipt, thats gotta be worth atleast half a mark
              }
              "plain" { 
                $price = $price + 1.69
                $list += "Plain Donut                       `$1.69`n"
              }
              Default {"`nThat's not a type of donut we sell here, I'm sorry to tell you. `n"
              $i--
              $cnt++
              Get-Menu
              }
            }
        }
        "Beer" {Write-Host "Sir! You should not be trying to order beer from the drivers seat, in a Tim Hortons Drive-thru!`n" #you really shouldnt
      $i--
      Get-Menu
      }
        Default {"`nThat item is unfourtunately not on our menu. Please try again`n"
        $i--
        Get-Menu
      }
    }
  }
}
$time = Get-Date #that was easier than i thought
$priceout = $price.ToString("C") #converts the price variable to a currency string
Write-Host "`nThank you for ordering at Tim Horton's today! `n
Here is your receipt`n"
Write-Host "Date of Transaction: $time

Itemized order list:
 $list 
Total Cost: $priceout`n" #i had to put a space infront of $list because when you do a new line it will put a dead character at the front of the line


}else {
  Read-Host "Only numbers are accepted. Press enter to exit`n" #probably couldve done a sleep and then exit but this one makes you acknowledge your mistake
}

}else {
    Write-Host "`n That's not a yes, so i'll take it as a no. Thank you for Stopping by! `n"
    Start-Sleep -Seconds 1
    exit
}
