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
    method initDefaults_V {} {
    }
    method initFields_V {} {
        return
    }

    constructor {} {
        my initDefaults_V
        next
        my initFields_V
    }
    

    method getId {} {
        return 0
    }
}
jregisterclass {org.allbinary.graph.V} ::V

namespace eval ::V {
}


