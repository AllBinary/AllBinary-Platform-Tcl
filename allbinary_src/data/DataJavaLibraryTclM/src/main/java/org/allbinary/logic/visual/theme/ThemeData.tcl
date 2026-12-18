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
# package org.allbinary.logic.visual.theme

if {[info object isa class ::ThemeData]} {
    oo::define ::ThemeData superclass ::JObject
} else {
oo::class create ::ThemeData {
    superclass ::JObject
}
}

oo::define ::ThemeData {
    method initDefaults_ThemeData {} {
        my variable NAME PATH PREVIEW_IMAGE_NAME PREVIEW_IMAGE_PATH
        set NAME {}
        set PATH {}
        set PREVIEW_IMAGE_NAME {}
        set PREVIEW_IMAGE_PATH {}
    }
    method initFields_ThemeData {} {
        my jset NAME "THEME_NAME"
        my jset PATH "THEME_PATH"
        my jset PREVIEW_IMAGE_NAME "THEME_PREVIEW_IMAGE_NAME"
        my jset PREVIEW_IMAGE_PATH "THEME_PREVIEW_IMAGE_PATH"
        return
    }
    
    
    constructor {} {
        my initDefaults_ThemeData
        next
        my initFields_ThemeData
    }
}
jregisterclass {org.allbinary.logic.visual.theme.ThemeData} ::ThemeData

namespace eval ::ThemeData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ThemeData new]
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
        return [::ThemeData::staticGet_instance]
    }
}


