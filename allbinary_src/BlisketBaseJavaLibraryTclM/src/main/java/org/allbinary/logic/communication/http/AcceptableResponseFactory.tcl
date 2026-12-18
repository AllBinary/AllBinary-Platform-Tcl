#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http

if {[info object isa class ::AcceptableResponseFactory]} {
    oo::define ::AcceptableResponseFactory superclass ::JObject
} else {
oo::class create ::AcceptableResponseFactory {
    superclass ::JObject
}
}

oo::define ::AcceptableResponseFactory {
    method initDefaults_AcceptableResponseFactory {} {
        my variable HTML WML VXML
        set HTML {}
        set WML {}
        set VXML {}
    }
    method initFields_AcceptableResponseFactory {} {
        my jset HTML [::AcceptableResponse new "text/html" "html" 0]
        my jset WML [::AcceptableResponse new "text/wml" "wml" 1]
        my jset VXML [::AcceptableResponse new "text/vxml" "vxml" 2]
        return
    }

    constructor {} {
        my initDefaults_AcceptableResponseFactory
        next
        my initFields_AcceptableResponseFactory
    }
    
}
jregisterclass {org.allbinary.logic.communication.http.AcceptableResponseFactory} ::AcceptableResponseFactory

namespace eval ::AcceptableResponseFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AcceptableResponseFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AcceptableResponseFactory::staticGet_instance]
    }
}


