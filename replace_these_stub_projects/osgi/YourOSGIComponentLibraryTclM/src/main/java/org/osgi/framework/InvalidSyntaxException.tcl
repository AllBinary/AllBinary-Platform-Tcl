# Generated Code Do Not Modify
# package org.osgi.framework
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Exception}

if {[info object isa class ::InvalidSyntaxException]} {
    oo::define ::InvalidSyntaxException superclass ::Exception
} else {
oo::class create ::InvalidSyntaxException {
    superclass ::Exception
}
}

oo::define ::InvalidSyntaxException {
    method initDefaults_InvalidSyntaxException {} {
    }
    method initFields_InvalidSyntaxException {} {
        return
    }

    constructor {} {
        my initDefaults_InvalidSyntaxException
        next
        my initFields_InvalidSyntaxException
    }
}
jregisterclass {org.osgi.framework.InvalidSyntaxException} ::InvalidSyntaxException

namespace eval ::InvalidSyntaxException {
}


