<# 
Ashton MacDonald
20184683 
#>
#Creates and sets variables
$filesmall = 0
$filemed = 0
$filelarge = 0 

#Prompt the user to enter a directory path.
$dir = Read-Host "Please enter a directory. (ex. C:\Users\YOURUSERNAMEHERE\Documents) >>>  "
$files = Get-ChildItem -Path $dir -File #setting the files variable here to avoid errors
<#
If the path is valid it will run the organizer, formatting each file's size to kilobits (rounded to the first 4 digits after a 0),
then it will categorize each file, count the files in each category, and then display each file's name, size, and category,
as well as displaying a count of each category at the end. 
#>
if (Test-Path -Path $dir) {
    Write-Host "Directory exists! Organizing... " -ForegroundColor Green
    foreach ($file in $files) {
        $filesize = $file.Length/1kb
        $size = "{0:N4}" -f $filesize
        $filename = $file.Name
        if ($filesize -le 1) {
       Write-Host "File: $filename | Size: $size KB | Category: Small"
        $filesmall = $filesmall + 1
        } elseif ($filesize -gt 1 -and $filesize -le 100) {
        Write-Host "File: $filename | Size: $size KB | Category: Medium"
        $filemed = $filemed + 1
        } 
         elseif ($filesize -gt 1000) {
         Write-Host "File: $filename | Size: $size KB | Category Large"
        $filelarge = $filelarge + 1
        } 
        }
Write-Host "
        
Small: $filesmall
Medium: $filemed
Large: $filelarge"
} 
#if the file path is invalid it will notify the user and exit the script.
else {
    Write-Host "Invalid directory path... Press enter to exit" -ForegroundColor Red -NoNewLine
    Read-Host 
}



