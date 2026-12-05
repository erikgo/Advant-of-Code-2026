clear-host

remove-variable * -ErrorAction SilentlyContinue

$filePath = $PSScriptRoot

$inputFile = $filePath + "\testInput.txt"

$testInput = get-content $inputFile

# Total must be 186276
$testInput |group-object |sort-object -property Count -Descending |select-object -first 3 |foreach-Object {
    if ($total -eq $NULL)
        {[int]$total += $_.Name
    } else {
        [int]$total *= $_.Name
    }

}
$total