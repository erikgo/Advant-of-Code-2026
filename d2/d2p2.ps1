Clear-Host

remove-variable * -ErrorAction SilentlyContinue

$program = read-host "Type quit and hit enter to end or enter a program.  A program is a string of letters which will combine "r", "o", "y", "g", "b" "v", in any order you please.  Example: vvvoy `nProgram: "

$pLength = $program.Length

$data = "roygbv"
$unique = ""

if ($program -eq "quit") {

Write-Host "Bye!"
break

} else {

    #Find sequence of six unique characters
    $unique = $program.ToCharArray() |sort-object -Unique
}
    <#
    for ($i = 1; $i -le $pLength; $i++) {
        if ($i -eq 1) {

            # Add the first char to $unique
            $unique += $($program[$i - 1])
            
        } else {

            # Find the the rest of the unique chars
            if (($($program[$i - 1]) -in $($unique.ToCharArray()))) {

                continue

            } else {

                $unique += $($program[$i - 1])
                                
            }

        }
    }

} #>

