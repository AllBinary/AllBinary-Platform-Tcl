# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.graphics.color

if {[info object isa class ::ColorUtil]} {
    oo::define ::ColorUtil superclass ::JObject
} else {
oo::class create ::ColorUtil {
    superclass ::JObject
}
}

oo::define ::ColorUtil {
    method initDefaults_ColorUtil {} {
    }
    method initFields_ColorUtil {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method isGreyishOrWhiteLike {color} {
        if {[expr {[expr {[expr {[expr {abs([jint [expr {[$color getRed] - [$color getGreen]}]])}] > 20}] || [expr {[expr {abs([jint [expr {[$color getRed] - [$color getBlue]}]])}] > 20}]}] || [expr {[expr {abs([jint [expr {[$color getGreen] - [$color getBlue]}]])}] > 20}]}]} {
            return false
        }
        return true
    }
    

    method isDark {color} {
        if {[expr {[expr {[expr {[$color getRed] < 0x77}] && [expr {[$color getRed] < 0x77}]}] && [expr {[$color getRed] < 0x77}]}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.graphics.color.ColorUtil} ::ColorUtil

namespace eval ::ColorUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ColorUtil new]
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
        return [::ColorUtil::staticGet_instance]
    }
}


