# Generated Code Do Not Modify
# package org.osgi.framework

if {[info object isa class ::ServiceReference]} {
    oo::define ::ServiceReference superclass ::JObject
} else {
oo::class create ::ServiceReference {
    superclass ::JObject
}
}

oo::define ::ServiceReference {
    method initDefaults_ServiceReference {} {
    }
    method initFields_ServiceReference {} {
        return
    }
    

    method getProperty {key} {
        ::error [jexception AbstractMethodError getProperty]
    }
    

    method getPropertyKeys {} {
        ::error [jexception AbstractMethodError getPropertyKeys]
    }
}
jregisterclass {org.osgi.framework.ServiceReference} ::ServiceReference {::Comparable}

namespace eval ::ServiceReference {
}


