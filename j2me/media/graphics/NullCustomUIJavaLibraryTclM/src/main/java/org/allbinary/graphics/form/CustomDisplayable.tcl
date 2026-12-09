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
    method initDefaults_CustomDisplayable {} {
    }
    method initFields_CustomDisplayable {} {
        return
    }

    constructor {} {
        my initDefaults_CustomDisplayable
        next
        my initFields_CustomDisplayable
    }
    

    method setTitle {title} {
    }
}
jregisterclass {org.allbinary.graphics.form.CustomDisplayable} ::CustomDisplayable

namespace eval ::CustomDisplayable {
}


