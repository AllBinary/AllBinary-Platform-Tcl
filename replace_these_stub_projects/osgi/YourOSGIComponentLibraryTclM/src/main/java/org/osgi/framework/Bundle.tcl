# Generated Code Do Not Modify
# package org.osgi.framework

if {[info object isa class ::Bundle]} {
    oo::define ::Bundle superclass ::JObject
} else {
oo::class create ::Bundle {
    superclass ::JObject
}
}

oo::define ::Bundle {
    method initDefaults_Bundle {} {
    }
    method initFields_Bundle {} {
        return
    }
    

    method getSymbolicName {} {
        ::error [jexception AbstractMethodError getSymbolicName]
    }
    
    method start {args} {
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError start]
            return
        }
        if {[llength $args] == 1} {
            lassign $args options
        ::error [jexception AbstractMethodError start]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.osgi.framework.Bundle} ::Bundle

namespace eval ::Bundle {
}


