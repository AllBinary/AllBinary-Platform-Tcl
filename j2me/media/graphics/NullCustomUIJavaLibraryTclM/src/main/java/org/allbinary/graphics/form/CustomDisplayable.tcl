# Generated Code Do Not Modify
# package org.allbinary.graphics.form

if {[info object isa class ::CustomDisplayable]} {
    oo::define ::CustomDisplayable superclass ::JObject
} else {
oo::class create ::CustomDisplayable {
    superclass ::JObject
}
}

oo::define ::CustomDisplayable {
    method initFields_CustomDisplayable {} {
        return
    }

    constructor {} {
        next
        my initFields_CustomDisplayable
    }
    

    method setTitle {title} {
    }
}

namespace eval ::CustomDisplayable {
}


