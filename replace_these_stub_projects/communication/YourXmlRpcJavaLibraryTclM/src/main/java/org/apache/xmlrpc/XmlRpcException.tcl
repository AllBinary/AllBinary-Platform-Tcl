# Generated Code Do Not Modify
# package org.apache.xmlrpc
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Exception}

if {[info object isa class ::XmlRpcException]} {
    oo::define ::XmlRpcException superclass ::Exception
} else {
oo::class create ::XmlRpcException {
    superclass ::Exception
}
}

oo::define ::XmlRpcException {
    method initDefaults_XmlRpcException {} {
    }
    method initFields_XmlRpcException {} {
        return
    }
    
    constructor {code message} {
        my initDefaults_XmlRpcException
        next $message
        my initFields_XmlRpcException
    }
}
jregisterclass {org.apache.xmlrpc.XmlRpcException} ::XmlRpcException

namespace eval ::XmlRpcException {
}


