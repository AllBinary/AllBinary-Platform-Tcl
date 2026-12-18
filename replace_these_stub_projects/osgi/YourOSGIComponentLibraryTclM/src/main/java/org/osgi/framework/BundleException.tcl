# Generated Code Do Not Modify
# package org.osgi.framework
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Exception}

if {[info object isa class ::BundleException]} {
    oo::define ::BundleException superclass ::Exception
} else {
oo::class create ::BundleException {
    superclass ::Exception
}
}

oo::define ::BundleException {
    method initDefaults_BundleException {} {
    }
    method initFields_BundleException {} {
        return
    }

    constructor {} {
        my initDefaults_BundleException
        next
        my initFields_BundleException
    }
}
jregisterclass {org.osgi.framework.BundleException} ::BundleException

namespace eval ::BundleException {
}


