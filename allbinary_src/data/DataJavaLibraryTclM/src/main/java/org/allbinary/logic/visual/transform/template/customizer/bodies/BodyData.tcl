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
# package org.allbinary.logic.visual.transform.template.customizer.bodies

if {[info object isa class ::BodyData]} {
    oo::define ::BodyData superclass ::JObject
} else {
oo::class create ::BodyData {
    superclass ::JObject
}
}

oo::define ::BodyData {
    method initDefaults_BodyData {} {
        my variable NAME VIEWNAMEKEY MIN
        set NAME {}
        set VIEWNAMEKEY {}
        set MIN 0
    }
    method initFields_BodyData {} {
        my jset NAME "BODY_NAME"
        my jset VIEWNAMEKEY "Body"
        my jset MIN 0
        return
    }
    
    constructor {} {
        my initDefaults_BodyData
        next
        my initFields_BodyData
    }
    
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData} ::BodyData

namespace eval ::BodyData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BodyData new]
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
        return [::BodyData::staticGet_instance]
    }
}


