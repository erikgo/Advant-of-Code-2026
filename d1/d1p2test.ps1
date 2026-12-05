clear-host

remove-variable * -ErrorAction SilentlyContinue

$filePath = $PSScriptRoot

$inFile = $filePath + "\testinput.txt"

$data = get-content $inFile


#total should be 193050
$data |group-object |sort-object -property Count |select-object -First 3 |foreach-Object {
    if ($total -eq $NULL)
        {[int]$total += $_.Name
    } else {
        [int]$total *= $_.Name
    }

}
$total