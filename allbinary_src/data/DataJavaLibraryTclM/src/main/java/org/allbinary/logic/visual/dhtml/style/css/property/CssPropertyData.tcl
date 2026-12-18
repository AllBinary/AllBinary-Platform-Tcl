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

if {[info object isa class ::CssPropertyData]} {
    oo::define ::CssPropertyData superclass ::JObject
} else {
oo::class create ::CssPropertyData {
    superclass ::JObject
}
}

oo::define ::CssPropertyData {
    method initDefaults_CssPropertyData {} {
        my variable NAME VALUES
        set NAME {}
        set VALUES {}
    }
    method initFields_CssPropertyData {} {
        my jset NAME "CSS_PROPERTY_NAME"
        my jset VALUES "CSS_PROPERTY_VALUES"
        return
    }
    
    
    constructor {} {
        my initDefaults_CssPropertyData
        next
        my initFields_CssPropertyData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData} ::CssPropertyData

namespace eval ::CssPropertyData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CssPropertyData new]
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
        return [::CssPropertyData::staticGet_instance]
    }
}


