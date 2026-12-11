Clear-Host

remove-variable * -ErrorAction SilentlyContinue

$data = "roygbv"


$userInput = read-host "Type quit and hit enter to end or enter a program.  A program is a string of letters which will combine "r", "o", "y", "g", "b", "v", in any order you please.  Example:  vvvoy `nProgram:  "

if ($userInput -eq "quit") {
    
    Write-host "Bye!"
    break
    
}
else {
    
    $distance = 0
    $pLength = $userInput.length
    $oldCursor = 0

    clear-host
    
    
  
    for ($i = 1; $i -le $pLength; $i++) {
      
        $newCursor = $($data.indexof("$($userInput[$i-1])"))
        
        # On first run, a previous cursor position doesn't exist.  If userInput is 'r', +6 for $distance, OR if current and previous letters being processed are the same, +6.
        if (($($i -gt 1) -AND $($userInput[$i-1]) -like $($userInput[$i-2])) -OR ($i-1 -eq 0 -AND ($($userInput[$i-1] -like "r")))) {
                    
            $distance += 6
            $oldCursor = $newCursor
                                          
        }
        
        else {
            
            if ($newCursor -lt $oldCursor) {
                #When the cursor moves beyond the original six.
                $diff = $oldCursor - $newCursor
                $distance += $(6 - $diff)
                $oldCursor = $newCursor

            } 

            else {
                #Moving forward without looping over the edge.
                $diff = $newCursor - $oldCursor
                $distance += $diff
                $oldCursor = $newCursor

            }
        }
                
    }
}

write-host "Final distance: $distance"