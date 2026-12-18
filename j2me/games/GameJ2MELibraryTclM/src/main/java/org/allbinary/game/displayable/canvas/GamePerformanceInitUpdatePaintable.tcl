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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitUpdatePaintable}

if {[info object isa class ::GamePerformanceInitUpdatePaintable]} {
    oo::define ::GamePerformanceInitUpdatePaintable superclass ::InitUpdatePaintable
} else {
oo::class create ::GamePerformanceInitUpdatePaintable {
    superclass ::InitUpdatePaintable
}
}

oo::define ::GamePerformanceInitUpdatePaintable {
    method initDefaults_GamePerformanceInitUpdatePaintable {} {
        my variable halfHeight yArray myFontProcessor baseRefreshHelperCharArray defaultStringWidth RED
        set halfHeight 0
        set yArray {}
        set myFontProcessor {}
        set baseRefreshHelperCharArray {}
        set defaultStringWidth 0
        set RED 0
    }
    method initFields_GamePerformanceInitUpdatePaintable {} {
        my jset halfHeight [[::DisplayInfoSingleton::getInstance] getLastHalfHeight]
        my jset yArray [jarrayfrom [list [jint [expr {[my jget halfHeight] + 30}]] [jint [expr {[my jget halfHeight] + 30}]] [jint [expr {[jint [expr {[my jget halfHeight] + 30}]] + 15}]] [jint [expr {[jint [expr {[my jget halfHeight] + 30}]] + 15}]] [jint [expr {[jint [expr {[my jget halfHeight] + 30}]] + 30}]] [jint [expr {[jint [expr {[my jget halfHeight] + 30}]] + 30}]] [jint [expr {[jint [expr {[my jget halfHeight] + 30}]] + 45}]] [jint [expr {[jint [expr {[my jget halfHeight] + 30}]] + 45}]]] {INT}]
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset baseRefreshHelperCharArray [jmatrix 0 {CHAR} 0 0]
        
        my jset RED [junbox [[::BasicColorFactory::getInstance] jget RED] intValue]
        return
    }

    constructor {} {
        my initDefaults_GamePerformanceInitUpdatePaintable
        next
        my initFields_GamePerformanceInitUpdatePaintable
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset defaultStringWidth [::MyFontProcessor::defaultStringWidth $font 2]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    
    method init {args} {
        if {[llength $args] == 0} {
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my jset baseRefreshHelperCharArray [[::GameStatisticsFactory::getInstance] to2DCharArray]
            return
        }
        return [next {*}$args]
    }
    

    method paint {graphics} {
        my variable yArray baseRefreshHelperCharArray
        [my jget myFontProcessor] process $graphics
        $graphics setColor [my jget RED]
        set charArray {}
        set charArray2 {}
        set size2 0
        set size3 0
        set size [jint [expr {[$baseRefreshHelperCharArray length] - 2}]]
        for {set index $size} {[expr {$index >= 0}]} {set index [jint [expr {$index - 2}]]} {
            set charArray [$baseRefreshHelperCharArray get $index]
            set charArray2 [$baseRefreshHelperCharArray get [jint [expr {$index + 1}]]]
            set size2 [$charArray length]
            set size3 [$charArray2 length]
            $graphics drawChars $charArray 0 $size2 0 [$yArray get $index] 0
            $graphics drawChars $charArray2 0 $size3 [jint [expr {$size2 * [my jget defaultStringWidth]}]] [$yArray get [jint [expr {$index + 1}]]] 0
        }
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable} ::GamePerformanceInitUpdatePaintable {::UpdateMyFontInterface}

namespace eval ::GamePerformanceInitUpdatePaintable {
}


