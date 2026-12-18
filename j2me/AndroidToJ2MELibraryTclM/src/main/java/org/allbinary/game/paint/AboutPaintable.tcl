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
# package org.allbinary.game.paint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

#AndroidToJ2ME
if {[info object isa class ::AboutPaintable]} {
    oo::define ::AboutPaintable superclass ::Paintable
} else {
oo::class create ::AboutPaintable {
    superclass ::Paintable
}
}

oo::define ::AboutPaintable {
    method initDefaults_AboutPaintable {} {
        my variable displayInfoSingleton ABOUT info developers paintableArray myFontProcessor charHeight aboutBeginWidth infoBeginWidth developersBeginWidth anchor
        set displayInfoSingleton {}
        set ABOUT {}
        set info {}
        set developers {}
        set paintableArray {}
        set myFontProcessor {}
        set charHeight 0
        set aboutBeginWidth 0
        set infoBeginWidth {}
        set developersBeginWidth {}
        set anchor 0
    }
    method initFields_AboutPaintable {} {
        my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset ABOUT [[::CanvasStrings::getInstance] jget ABOUT]
        
        
        my jset paintableArray [jarrayfrom [list [self]] {ClassOrInterfaceType}]
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        
        
        
        
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    
    constructor {info developers} {
        my initDefaults_AboutPaintable
        next
        my initFields_AboutPaintable
        my jset info $info
        my jset infoBeginWidth [jarray [[my jget info] length] 0 {INT}]
        my jset developers $developers
        my jset developersBeginWidth [jarray [[my jget developers] length] 0 {INT}]
    }
    

    method updateMeasurement {graphics} {
        my variable info developers
        set font [$graphics getFont]
        my jset charHeight [$font getHeight]
        my jset aboutBeginWidth [expr {[$font stringWidth [my jget ABOUT]] >> 1}]
        set infoSize [$info length]
        for {set index 0} {[expr {$index < $infoSize}]} {jpostincr index 1} {
            [my jget infoBeginWidth] set $index [expr {[$font stringWidth [$info get $index]] >> 1}]
        }
        set size [$developers length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget developersBeginWidth] set $index [expr {[$font stringWidth [$developers get $index]] >> 1}]
        }
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method getPaintableArrayInstance {} {
        return [my jget paintableArray]
    }
    

    method paint {graphics} {
        my variable info developers charHeight anchor
        [my jget myFontProcessor] process $graphics
        set halfWidth [[my jget displayInfoSingleton] getLastHalfWidth]
        $graphics drawString [my jget ABOUT] [jint [expr {$halfWidth - [my jget aboutBeginWidth]}]] [jint [expr {2 * $charHeight}]] $anchor
        set infoSize [$info length]
        for {set index 0} {[expr {$index < $infoSize}]} {jpostincr index 1} {
            $graphics drawString [$info get $index] [jint [expr {$halfWidth - [[my jget infoBeginWidth] get $index]}]] [jint [expr {[jint [expr {4 + $index}]] * $charHeight}]] $anchor
        }
        set size [$developers length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $graphics drawString [$developers get $index] [jint [expr {$halfWidth - [[my jget developersBeginWidth] get $index]}]] [jint [expr {[jint [expr {[jint [expr {5 + $infoSize}]] + $index}]] * $charHeight}]] $anchor
        }
    }
}
jregisterclass {org.allbinary.game.paint.AboutPaintable} ::AboutPaintable {::UpdateMyFontInterface}

namespace eval ::AboutPaintable {
    proc getInstance {info developers} {
        return [::AboutPaintable new $info $developers]
    }
}


