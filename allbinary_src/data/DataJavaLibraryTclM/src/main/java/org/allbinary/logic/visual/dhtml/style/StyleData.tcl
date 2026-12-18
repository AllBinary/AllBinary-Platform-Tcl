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
# package org.allbinary.logic.visual.dhtml.style

if {[info object isa class ::StyleData]} {
    oo::define ::StyleData superclass ::JObject
} else {
oo::class create ::StyleData {
    superclass ::JObject
}
}

oo::define ::StyleData {
    method initDefaults_StyleData {} {
        my variable NAME NAMEMAXLEN
        set NAME {}
        set NAMEMAXLEN 0
    }
    method initFields_StyleData {} {
        my jset NAME "STYLE_NAME"
        my jset NAMEMAXLEN 255
        return
    }
    
    
    constructor {} {
        my initDefaults_StyleData
        next
        my initFields_StyleData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.StyleData} ::StyleData

namespace eval ::StyleData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StyleData new]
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
        return [::StyleData::staticGet_instance]
    }
}


