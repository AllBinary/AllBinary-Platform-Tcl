# Generated Code Do Not Modify
# package java.lang

#J2SE to J2ME compatibility
if {[info object isa class ::Deprecated]} {
    oo::define ::Deprecated superclass ::JObject
} else {
oo::class create ::Deprecated {
    superclass ::JObject
}
}

oo::define ::Deprecated {
    method initDefaults_Deprecated {} {
    }
    method initFields_Deprecated {} {
        return
    }

    constructor {} {
        my initDefaults_Deprecated
        next
        my initFields_Deprecated
    }
}
jregisterclass {java.lang.Deprecated} ::Deprecated

namespace eval ::Deprecated {
}


