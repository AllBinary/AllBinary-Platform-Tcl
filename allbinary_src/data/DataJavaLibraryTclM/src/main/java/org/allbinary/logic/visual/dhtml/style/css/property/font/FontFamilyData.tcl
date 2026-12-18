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
# package org.allbinary.logic.visual.dhtml.style.css.property.font

if {[info object isa class ::FontFamilyData]} {
    oo::define ::FontFamilyData superclass ::JObject
} else {
oo::class create ::FontFamilyData {
    superclass ::JObject
}
}

oo::define ::FontFamilyData {
    method initDefaults_FontFamilyData {} {
        my variable NAME VALUE
        set NAME {}
        set VALUE {}
    }
    method initFields_FontFamilyData {} {
        my jset NAME "FONT_FAMILY_NAME"
        my jset VALUE "font-family"
        return
    }
    
    
    constructor {} {
        my initDefaults_FontFamilyData
        next
        my initFields_FontFamilyData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyData} ::FontFamilyData

namespace eval ::FontFamilyData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FontFamilyData new]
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
        return [::FontFamilyData::staticGet_instance]
    }
}


