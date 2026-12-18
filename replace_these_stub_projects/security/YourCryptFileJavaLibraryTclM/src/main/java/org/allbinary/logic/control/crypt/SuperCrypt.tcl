# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt

if {[info object isa class ::SuperCrypt]} {
    oo::define ::SuperCrypt superclass ::JObject
} else {
oo::class create ::SuperCrypt {
    superclass ::JObject
}
}

oo::define ::SuperCrypt {
    method initDefaults_SuperCrypt {} {
    }
    method initFields_SuperCrypt {} {
        return
    }
    
    constructor {key} {
        next
    }
    

    method encrypt {value} {
        return {}
    }
    

    method decrypt {value} {
        return {}
    }
}
jregisterclass {org.allbinary.logic.control.crypt.SuperCrypt} ::SuperCrypt

namespace eval ::SuperCrypt {
    variable KEYMAXValue {}
    variable KEYMAXSet 0
    proc staticGet_KEYMAX {} {
        variable KEYMAXValue
        variable KEYMAXSet
        if {!$KEYMAXSet} {
            set KEYMAXSet 1
            set KEYMAXValue 0
        }
        return $KEYMAXValue
    }
    proc staticSet_KEYMAX {value} {
        variable KEYMAXValue
        variable KEYMAXSet
        set KEYMAXSet 1
        set KEYMAXValue $value
    }
}


