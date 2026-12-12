clear-host

remove-variable * -ErrorAction SilentlyContinue

$filePath = $PSScriptRoot

$inputFile = $filePath + "\d1Input.txt"

#Get-Content always ingests data as strings.
$d1Input = get-content $inputFile


$d1Input |group-object |sort-object -property Count -Descending |select-object -first 3 |foreach-Object {
    if ($total -eq $NULL) {

        [int]$total += $_.Name

    } else {

        [int]$total *= $_.Name

    }

}
$total