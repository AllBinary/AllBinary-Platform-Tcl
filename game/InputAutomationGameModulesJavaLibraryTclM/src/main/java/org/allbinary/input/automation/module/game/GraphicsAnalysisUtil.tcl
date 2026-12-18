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
# package org.allbinary.input.automation.module.game

if {[info object isa class ::GraphicsAnalysisUtil]} {
    oo::define ::GraphicsAnalysisUtil superclass ::JObject
} else {
oo::class create ::GraphicsAnalysisUtil {
    superclass ::JObject
}
}

oo::define ::GraphicsAnalysisUtil {
    method initDefaults_GraphicsAnalysisUtil {} {
    }
    method initFields_GraphicsAnalysisUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.module.game.GraphicsAnalysisUtil} ::GraphicsAnalysisUtil

namespace eval ::GraphicsAnalysisUtil {
    variable MAXValue {}
    variable MAXSet 0
    proc staticGet_MAX {} {
        variable MAXValue
        variable MAXSet
        if {!$MAXSet} {
            set MAXSet 1
            set MAXValue 122
        }
        return $MAXValue
    }
    proc staticSet_MAX {value} {
        variable MAXValue
        variable MAXSet
        set MAXSet 1
        set MAXValue $value
    }
    proc getNominator {bufferedImage min_x max_x y} {
        for {set index [junbox $max_x intValue]} {[expr {$index > [junbox $min_x intValue]}]} {set index [jint [expr {$index - 1}]]} {
            set colorInteger [jstr [$bufferedImage getRGB $index [junbox $y intValue]]]
            set automaticCacheInterface [::ColorCacheFactory::getInstance]
            set colorCacheable [$automaticCacheInterface get $colorInteger]
            set color [$colorCacheable getColor]
            if {[expr {[expr {[expr {[$color getRed] < [::GraphicsAnalysisUtil::staticGet_MAX]}] && [expr {[$color getGreen] < [::GraphicsAnalysisUtil::staticGet_MAX]}]}] && [expr {[$color getBlue] < [::GraphicsAnalysisUtil::staticGet_MAX]}]}]} {
            } else {
                return [expr {double([jint [expr {$index - [junbox $min_x intValue]}]])}]
            }
        }
        return 0.0
    }
}


