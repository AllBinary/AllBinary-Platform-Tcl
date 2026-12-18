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
# package org.allbinary.logic.visual.dhtml.style.css.property

if {[info object isa class ::CssPropertyValueData]} {
    oo::define ::CssPropertyValueData superclass ::JObject
} else {
oo::class create ::CssPropertyValueData {
    superclass ::JObject
}
}

oo::define ::CssPropertyValueData {
    method initDefaults_CssPropertyValueData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_CssPropertyValueData {} {
        my jset NAME "CSS_PROPERTY_VALUE"
        return
    }
    
    
    constructor {} {
        my initDefaults_CssPropertyValueData
        next
        my initFields_CssPropertyValueData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValueData} ::CssPropertyValueData

namespace eval ::CssPropertyValueData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CssPropertyValueData new]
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
        return [::CssPropertyValueData::staticGet_instance]
    }
}


