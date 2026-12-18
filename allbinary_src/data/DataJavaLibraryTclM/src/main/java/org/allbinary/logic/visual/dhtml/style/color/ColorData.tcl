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
# package org.allbinary.logic.visual.dhtml.style.color

if {[info object isa class ::ColorData]} {
    oo::define ::ColorData superclass ::JObject
} else {
oo::class create ::ColorData {
    superclass ::JObject
}
}

oo::define ::ColorData {
    method initDefaults_ColorData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_ColorData {} {
        my jset NAME "COLOR_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_ColorData
        next
        my initFields_ColorData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.color.ColorData} ::ColorData

namespace eval ::ColorData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ColorData new]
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
        return [::ColorData::staticGet_instance]
    }
}


