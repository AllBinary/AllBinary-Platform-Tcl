# Generated Code Do Not Modify
# package org.osgi.framework

if {[info object isa class ::ServiceFactory]} {
    oo::define ::ServiceFactory superclass ::JObject
} else {
oo::class create ::ServiceFactory {
    superclass ::JObject
}
}

oo::define ::ServiceFactory {
    method initDefaults_ServiceFactory {} {
    }
    method initFields_ServiceFactory {} {
        return
    }
}
jregisterclass {org.osgi.framework.ServiceFactory} ::ServiceFactory

namespace eval ::ServiceFactory {
}


