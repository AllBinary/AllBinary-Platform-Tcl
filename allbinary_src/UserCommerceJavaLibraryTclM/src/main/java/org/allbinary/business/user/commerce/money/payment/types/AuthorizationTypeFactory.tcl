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
# package org.allbinary.business.user.commerce.money.payment.types

if {[info object isa class ::AuthorizationTypeFactory]} {
    oo::define ::AuthorizationTypeFactory superclass ::JObject
} else {
oo::class create ::AuthorizationTypeFactory {
    superclass ::JObject
}
}

oo::define ::AuthorizationTypeFactory {
    method initDefaults_AuthorizationTypeFactory {} {
        my variable NONE VOICE RETINAL IMAGE DNA PRINT CHIP
        set NONE {}
        set VOICE {}
        set RETINAL {}
        set IMAGE {}
        set DNA {}
        set PRINT {}
        set CHIP {}
    }
    method initFields_AuthorizationTypeFactory {} {
        my jset NONE [::AuthorizationType new "None"]
        my jset VOICE [::AuthorizationType new "Voice"]
        my jset RETINAL [::AuthorizationType new "Retinal"]
        my jset IMAGE [::AuthorizationType new "Image"]
        my jset DNA [::AuthorizationType new "DNA"]
        my jset PRINT [::AuthorizationType new "Print"]
        my jset CHIP [::AuthorizationType new "Chip"]
        return
    }

    constructor {} {
        my initDefaults_AuthorizationTypeFactory
        next
        my initFields_AuthorizationTypeFactory
    }
    
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.AuthorizationTypeFactory} ::AuthorizationTypeFactory

namespace eval ::AuthorizationTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AuthorizationTypeFactory new]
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
        return [::AuthorizationTypeFactory::staticGet_instance]
    }
}


