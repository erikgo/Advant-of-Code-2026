Clear-Host

remove-variable * -ErrorAction SilentlyContinue

$data = "roygbv"

$startPos = "r"


$program = read-host "Type quit and hit enter to end or enter a program.  A program is a string of letters which will combine "r", "o", "y", "g", "b" "v", in any order you please.  Example: vvvoy `nProgram: "

$pLength = $program.Length

if ($program -eq "quit") {

    Write-Host "Bye!"
    break

}

else {

    # Count the occurences of each character.  Group-object sorts in descending order by default.
    $groups = $program.ToCharArray() |group-object
    $unique = $program.ToCharArray() |sort-object -Unique
    $uLength = $unique.Length
    
    # Identify the optimal sequence using $unique
    for ($i = 1; $i -le $uLength; $i++) {
        
        if ($i -eq 0) {
            
            $seq += $startPos
            $lastPos = $startPos

        } else {

            

        }
    }



    
    
}

