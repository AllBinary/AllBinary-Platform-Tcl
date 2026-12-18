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

if {[info object isa class ::ColorsData]} {
    oo::define ::ColorsData superclass ::JObject
} else {
oo::class create ::ColorsData {
    superclass ::JObject
}
}

oo::define ::ColorsData {
    method initDefaults_ColorsData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_ColorsData {} {
        my jset NAME "COLORS_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_ColorsData
        next
        my initFields_ColorsData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.color.ColorsData} ::ColorsData

namespace eval ::ColorsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ColorsData new]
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
        return [::ColorsData::staticGet_instance]
    }
}


