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
# package org.allbinary.business.forward

if {[info object isa class ::ForwardData]} {
    oo::define ::ForwardData superclass ::JObject
} else {
oo::class create ::ForwardData {
    superclass ::JObject
}
}

oo::define ::ForwardData {
    method initDefaults_ForwardData {} {
        my variable PAGE NAME VALUE
        set PAGE {}
        set NAME {}
        set VALUE {}
    }
    method initFields_ForwardData {} {
        my jset PAGE "FORWARD_PAGE"
        my jset NAME "FORWARD_NAME"
        my jset VALUE "FORWARD_VALUE"
        return
    }
    
    constructor {} {
        my initDefaults_ForwardData
        next
        my initFields_ForwardData
    }
    
}
jregisterclass {org.allbinary.business.forward.ForwardData} ::ForwardData

namespace eval ::ForwardData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ForwardData new]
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
        return [::ForwardData::staticGet_instance]
    }
}


