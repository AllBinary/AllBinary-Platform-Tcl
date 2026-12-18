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
# package org.allbinary.graphics.color

if {[info object isa class ::SmallBasicColorCacheFactory]} {
    oo::define ::SmallBasicColorCacheFactory superclass ::JObject
} else {
oo::class create ::SmallBasicColorCacheFactory {
    superclass ::JObject
}
}

oo::define ::SmallBasicColorCacheFactory {
    method initDefaults_SmallBasicColorCacheFactory {} {
        my variable SIZE INDEX_TO_COLOR BASIC_COLOR_ARRAY colorIndex
        set SIZE 0
        set INDEX_TO_COLOR {}
        set BASIC_COLOR_ARRAY {}
        set colorIndex 0
    }
    method initFields_SmallBasicColorCacheFactory {} {
        my jset SIZE 255
        my jset INDEX_TO_COLOR [jarray [my jget SIZE] 0 {INT}]
        my jset BASIC_COLOR_ARRAY [jarray [my jget SIZE] {} {ClassOrInterfaceType}]
        my jset colorIndex 0
        return
    }
    
    
    constructor {} {
        my initDefaults_SmallBasicColorCacheFactory
        next
        my initFields_SmallBasicColorCacheFactory
    }
    

    method add {basicDefaultColor} {
        my variable colorIndex
        [my jget BASIC_COLOR_ARRAY] set $colorIndex $basicDefaultColor
        [my jget INDEX_TO_COLOR] set $colorIndex [junbox $basicDefaultColor intValue]
        my jpostinc colorIndex 1
    }
    

    method getAndOrCreate {colorAsInt} {
        set basicColor {}
        for {set index 0} {[expr {$index < [my jget SIZE]}]} {jpostincr index 1} {
            if {[expr {[[my jget INDEX_TO_COLOR] get $index] == $colorAsInt}]} {
                return [[my jget BASIC_COLOR_ARRAY] get $index]
            }
        }
        set ALPHA_MASK [jint 0xFF000000]
        set basicColor [[::BasicColorFactory::getInstance] createInstanceAN [expr {$colorAsInt & $ALPHA_MASK}] [expr {$colorAsInt & [jint 0x00FFFFFF]}] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my add $basicColor
        return $basicColor
    }
}
jregisterclass {org.allbinary.graphics.color.SmallBasicColorCacheFactory} ::SmallBasicColorCacheFactory

namespace eval ::SmallBasicColorCacheFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SmallBasicColorCacheFactory new]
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
        return [::SmallBasicColorCacheFactory::staticGet_instance]
    }
}


