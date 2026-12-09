# Generated Code Do Not Modify
# package org.apache.xmlrpc

if {[info object isa class ::XmlRpcHandler]} {
    oo::define ::XmlRpcHandler superclass ::JObject
} else {
oo::class create ::XmlRpcHandler {
    superclass ::JObject
}
}

oo::define ::XmlRpcHandler {
    method initDefaults_XmlRpcHandler {} {
    }
    method initFields_XmlRpcHandler {} {
        return
    }
    

    method execute {method params} {
        ::error [jexception AbstractMethodError execute]
    }
}
jregisterclass {org.apache.xmlrpc.XmlRpcHandler} ::XmlRpcHandler

namespace eval ::XmlRpcHandler {
}


