# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt

if {[info object isa class ::Encoder]} {
    oo::define ::Encoder superclass ::JObject
} else {
oo::class create ::Encoder {
    superclass ::JObject
}
}

oo::define ::Encoder {
    method initDefaults_Encoder {} {
    }
    method initFields_Encoder {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.control.crypt.Encoder} ::Encoder

namespace eval ::Encoder {
    proc encode {value} {
        return {}
    }
    proc decode {value} {
        return {}
    }
}


