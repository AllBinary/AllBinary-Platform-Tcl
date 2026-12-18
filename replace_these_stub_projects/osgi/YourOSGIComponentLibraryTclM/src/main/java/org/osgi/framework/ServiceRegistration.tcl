# Generated Code Do Not Modify
# package org.osgi.framework

if {[info object isa class ::ServiceRegistration]} {
    oo::define ::ServiceRegistration superclass ::JObject
} else {
oo::class create ::ServiceRegistration {
    superclass ::JObject
}
}

oo::define ::ServiceRegistration {
    method initDefaults_ServiceRegistration {} {
    }
    method initFields_ServiceRegistration {} {
        return
    }
    

    method getReference {} {
        ::error [jexception AbstractMethodError getReference]
    }
}
jregisterclass {org.osgi.framework.ServiceRegistration} ::ServiceRegistration

namespace eval ::ServiceRegistration {
}


