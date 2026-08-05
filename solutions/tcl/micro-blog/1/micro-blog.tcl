package require Tcl 9.0

proc truncate {input} {
set i 0;
   set s "";
   while {([string index $input $i]!="") && ($i<5)} {
   append s [string index $input $i];
   incr i;
   } 
   return $s;
   
}
