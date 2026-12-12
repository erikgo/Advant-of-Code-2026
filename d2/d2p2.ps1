Clear-Host

remove-variable * -ErrorAction SilentlyContinue

$data = "roygbv"


$program = read-host "Type quit and hit enter to end or enter a program.  A program is a string of letters which will combine "r", "o", "y", "g", "b" "v", in any order you please.  Example: vvvoy `nProgram: "

$pLength = $program.Length

if ($program -eq "quit") {

Write-Host "Bye!"
break

} else {

    #Find sequence of six unique characters
    $unique = $program.ToCharArray() |sort-object -Unique

}
