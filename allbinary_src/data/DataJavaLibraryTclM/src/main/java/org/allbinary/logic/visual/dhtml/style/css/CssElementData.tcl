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
# package org.allbinary.logic.visual.dhtml.style.css

if {[info object isa class ::CssElementData]} {
    oo::define ::CssElementData superclass ::JObject
} else {
oo::class create ::CssElementData {
    superclass ::JObject
}
}

oo::define ::CssElementData {
    method initDefaults_CssElementData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_CssElementData {} {
        my jset NAME "CSS_ELEMENT_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_CssElementData
        next
        my initFields_CssElementData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.CssElementData} ::CssElementData

namespace eval ::CssElementData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CssElementData new]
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
        return [::CssElementData::staticGet_instance]
    }
}


