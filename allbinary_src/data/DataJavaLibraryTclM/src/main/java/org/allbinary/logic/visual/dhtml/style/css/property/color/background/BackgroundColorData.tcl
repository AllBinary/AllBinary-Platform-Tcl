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
# package org.allbinary.logic.visual.dhtml.style.css.property.color.background

if {[info object isa class ::BackgroundColorData]} {
    oo::define ::BackgroundColorData superclass ::JObject
} else {
oo::class create ::BackgroundColorData {
    superclass ::JObject
}
}

oo::define ::BackgroundColorData {
    method initDefaults_BackgroundColorData {} {
        my variable VALUE
        set VALUE {}
    }
    method initFields_BackgroundColorData {} {
        my jset VALUE "background-color"
        return
    }
    
    
    constructor {} {
        my initDefaults_BackgroundColorData
        next
        my initFields_BackgroundColorData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.color.background.BackgroundColorData} ::BackgroundColorData

namespace eval ::BackgroundColorData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BackgroundColorData new]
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
        return [::BackgroundColorData::staticGet_instance]
    }
}


