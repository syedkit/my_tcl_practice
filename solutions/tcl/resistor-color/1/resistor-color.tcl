namespace eval resistorColor {

    proc colorCode {args} {
      set colour {
      black brown red orange yellow green blue violet grey white
      }
      set c [lsearch -exact $colour $args]
      
        if {$c == -1} {
            error "Invalid color: $args"
        }
        return $c
    }

    proc colors {args} {
      return {
      black brown red orange yellow green blue violet grey white
      }
    }
}
