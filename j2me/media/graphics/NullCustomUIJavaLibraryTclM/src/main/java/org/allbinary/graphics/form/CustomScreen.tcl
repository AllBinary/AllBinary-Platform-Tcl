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
    method initDefaults_CustomScreen {} {
    }
    method initFields_CustomScreen {} {
        return
    }

    constructor {} {
        my initDefaults_CustomScreen
        next
        my initFields_CustomScreen
    }
}
jregisterclass {org.allbinary.graphics.form.CustomScreen} ::CustomScreen

namespace eval ::CustomScreen {
}


