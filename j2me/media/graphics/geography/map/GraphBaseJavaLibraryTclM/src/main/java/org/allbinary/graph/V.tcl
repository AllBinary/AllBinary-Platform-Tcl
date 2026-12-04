# Generated Code Do Not Modify
# package org.allbinary.graph

if {[info object isa class ::V]} {
    oo::define ::V superclass ::JObject
} else {
oo::class create ::V {
    superclass ::JObject
}
}

oo::define ::V {
    method initFields_V {} {
        return
    }

    constructor {} {
        next
        my initFields_V
    }
    

    method getId {} {
        return 0
    }
}

namespace eval ::V {
}


