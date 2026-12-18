# Generated Code Do Not Modify
# package org.osgi.framework

if {[info object isa class ::BundleContext]} {
    oo::define ::BundleContext superclass ::JObject
} else {
oo::class create ::BundleContext {
    superclass ::JObject
}
}

oo::define ::BundleContext {
    method initDefaults_BundleContext {} {
    }
    method initFields_BundleContext {} {
        return
    }
    

    method getBundles {} {
        ::error [jexception AbstractMethodError getBundles]
    }
    

    method installBundle {location} {
        ::error [jexception AbstractMethodError installBundle]
    }
    

    method registerService {clazz service properties} {
        ::error [jexception AbstractMethodError registerService]
    }
    

    method getService {reference} {
        ::error [jexception AbstractMethodError getService]
    }
    

    method getServiceReferences {clazz filter} {
        ::error [jexception AbstractMethodError getServiceReferences]
    }
    

    method getServiceReference {clazz} {
        ::error [jexception AbstractMethodError getServiceReference]
    }
}
jregisterclass {org.osgi.framework.BundleContext} ::BundleContext

namespace eval ::BundleContext {
}


