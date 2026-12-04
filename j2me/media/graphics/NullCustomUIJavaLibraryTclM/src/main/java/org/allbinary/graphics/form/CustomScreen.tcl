# Generated Code Do Not Modify
# package org.allbinary.graphics.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomDisplayable}

if {[info object isa class ::CustomScreen]} {
    oo::define ::CustomScreen superclass ::CustomDisplayable
} else {
oo::class create ::CustomScreen {
    superclass ::CustomDisplayable
}
}

oo::define ::CustomScreen {
    method initFields_CustomScreen {} {
        return
    }

    constructor {} {
        next
        my initFields_CustomScreen
    }
}

namespace eval ::CustomScreen {
}


