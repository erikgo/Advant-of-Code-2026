Clear-Host

remove-variable * -ErrorAction SilentlyContinue

$program = read-host "Type quit and hit enter to end or enter a program.  A program is a string of letters which will combine "r", "o", "y", "g", "b" "v", in any order you please.  Example: vvvoy `nProgram: "

$pLength = $program.Length

$data = "roygbv"

if ($program -eq "quit") {

Write-Host "Bye!"
break

} else {

    #Find sequence of six unique characters
    for ($i = 1; $i -le $pLength; $i++) {
        if ($i -eq 1) {

            # Add the first char to $unique
            $unique += $($program[$i - 1])
            $last = $unique

        } else {

            # Find the the rest of the unique chars
            if ($($program[$i - 1] -eq $last)) {

                continue

            } else {

                $last = $($program[$i - 1])
                $unique += $last
                
            }

        }
    }

}

write-host "Unique: " $unique