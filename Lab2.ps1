$start = Read-Host "Hello! Would you like to place an order?"
$yes = "yes", "sure", "okay", "y", "ok"

if($start -in $yes) {
Write-Host "
Great! What can I get for you?
"
Write-Host "Here is our menu:
Coffee (Small, Medium, Large)
Donut (Chocolate, Boston Cream, Plain)

How many items would you like?"
$cnt = Read-Host
$cnt -as [int]

while($cnt -is [int] -and $cnt -ge 1) {
  $item =  Read-Host "Enter item number $cnt (ex. Donut) "
  if ($item -eq "Coffee") {
    $size = Read-Host "What size would you like?" #put this into the switch switch statement 
  }
  
    switch ($x) {
        condition {  }
        Default {}
    }

}

}else {
    Write-Host "Okay! Thank you for Stopping by"
    Start-Sleep -Milliseconds 500
    exit
}
