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
# package org.allbinary.logic.string

if {[info object isa class ::ServletStrings]} {
    oo::define ::ServletStrings superclass ::JObject
} else {
oo::class create ::ServletStrings {
    superclass ::JObject
}
}

oo::define ::ServletStrings {
    method initDefaults_ServletStrings {} {
        my variable DOPOST DOGET REQUEST_EXCEPTION
        set DOPOST {}
        set DOGET {}
        set REQUEST_EXCEPTION {}
    }
    method initFields_ServletStrings {} {
        my jset DOPOST "doPost"
        my jset DOGET "doGet"
        my jset REQUEST_EXCEPTION "Request Failed"
        return
    }

    constructor {} {
        my initDefaults_ServletStrings
        next
        my initFields_ServletStrings
    }
    
}
jregisterclass {org.allbinary.logic.string.ServletStrings} ::ServletStrings

namespace eval ::ServletStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ServletStrings new]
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
        return [::ServletStrings::staticGet_instance]
    }
}


