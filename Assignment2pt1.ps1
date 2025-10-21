#Sets the location so that I can use relative file paths, using the desktop so that the script can be run without looking for my specific user profile.
Set-Location ~\*\Desktop  
#my desktop is found under User\ashto\onedrive\desktop, if you dont have onedrive it may throw an error looking for the folder between desktop and userprofile, thanks windows 11

#Set-Location $env:USERPROFILE #found this online tho, would be nicer to use

#Variables that give the root folder path
$dir = ".\Assignment1" 
$repo = "$dir\Reports"
$logs = "$dir\Logs"

#Creating the directories
New-Item -ItemType Directory -Path $dir
New-Item -ItemType Directory -Path $repo
New-Item -ItemType Directory -Path $logs

#Creating the text files inside the directories 
New-Item -ItemType File -Path $repo\Summary.txt
New-Item -ItemType File -Path $repo\Quarterly.txt
New-Item -ItemType File -Path $repo\Annual.xyz

#Sends the Get-ChildItem report output to the log folder
Get-ChildItem -Path $repo -Filter *.txt | Out-File -FilePath $logs\Report_list.log

#Gets a list of running services and outputs the result
Get-Service | Where-Object { $_.Status -eq "Running"} | Select-Object -Property Name,Status | Out-File -filePath $repo\Running_Services.report

#Looks for the top 4 services using more than 50 000 'units' of paged memory, sorts them, and sends them to a new file
Get-Process | Where-Object { $_.PagedMemorySize -ge 50000 } | Sort-Object { $_.PagedMemorySize} -Descending | Select-Object -First 4 -Property Name,PagedMemorySize | Out-File -filePath $logs\processes.report

#Gets an output of all files with a .report extention
Get-ChildItem -path $dir -Recurse -Filter *.report | Get-Content
