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
    method initFields_Deprecated {} {
        return
    }

    constructor {} {
        next
        my initFields_Deprecated
    }
}

namespace eval ::Deprecated {
}


