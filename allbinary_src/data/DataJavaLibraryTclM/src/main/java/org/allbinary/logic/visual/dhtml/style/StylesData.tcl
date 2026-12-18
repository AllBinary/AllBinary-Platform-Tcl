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

if {[info object isa class ::StylesData]} {
    oo::define ::StylesData superclass ::JObject
} else {
oo::class create ::StylesData {
    superclass ::JObject
}
}

oo::define ::StylesData {
    method initDefaults_StylesData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_StylesData {} {
        my jset NAME "STYLES_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_StylesData
        next
        my initFields_StylesData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.StylesData} ::StylesData

namespace eval ::StylesData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StylesData new]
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
        return [::StylesData::staticGet_instance]
    }
}


