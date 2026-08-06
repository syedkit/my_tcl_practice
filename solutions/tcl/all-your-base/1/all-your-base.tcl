proc rebase {inputBase digits outputBase} {
 set dec 0
 set l 0
if {$inputBase < 2} {
    error "input base must be >= 2"
}

if {$outputBase < 2} {
    error "output base must be >= 2"
}

foreach digit $digits {
    if {$digit < 0 || $digit >= $inputBase} {
        error "all digits must satisfy 0 <= d < input base"
    }
}
 while { $l<[llength $digits] }  {
set dec [expr { $dec * $inputBase + [ lindex $digits $l ]}]
incr l
}

set res {}
if {$dec == 0} {
    return {0}
}
while { $dec >0 } {
set res [ linsert $res 0 [expr {$dec % $outputBase } ] ]
set dec [expr { $dec / $outputBase } ]
}    
return $res
    }
