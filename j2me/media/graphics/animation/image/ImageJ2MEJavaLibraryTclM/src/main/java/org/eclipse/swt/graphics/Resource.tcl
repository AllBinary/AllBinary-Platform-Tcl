# Generated Code Do Not Modify
# package org.eclipse.swt.graphics

if {[info object isa class ::Resource]} {
    oo::define ::Resource superclass ::JObject
} else {
oo::class create ::Resource {
    superclass ::JObject
}
}

oo::define ::Resource {
    method initDefaults_Resource {} {
    }
    method initFields_Resource {} {
        return
    }

    constructor {} {
        my initDefaults_Resource
        next
        my initFields_Resource
    }
    

    method dispose {} {
    }
    

    method isDisposed {} {
        return false
    }
}
jregisterclass {org.eclipse.swt.graphics.Resource} ::Resource

namespace eval ::Resource {
}


