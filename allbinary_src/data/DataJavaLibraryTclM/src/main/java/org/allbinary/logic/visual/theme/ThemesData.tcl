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

if {[info object isa class ::ThemesData]} {
    oo::define ::ThemesData superclass ::JObject
} else {
oo::class create ::ThemesData {
    superclass ::JObject
}
}

oo::define ::ThemesData {
    method initDefaults_ThemesData {} {
        my variable NAME
        set NAME {}
    }
    method initFields_ThemesData {} {
        my jset NAME "THEMES_NAME"
        return
    }
    
    
    constructor {} {
        my initDefaults_ThemesData
        next
        my initFields_ThemesData
    }
}
jregisterclass {org.allbinary.logic.visual.theme.ThemesData} ::ThemesData

namespace eval ::ThemesData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ThemesData new]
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
        return [::ThemesData::staticGet_instance]
    }
}


