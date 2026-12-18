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
# package org.allbinary.game.ag.layer.hud.basic.time
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicHud}

if {[info object isa class ::TimeHudWidget]} {
    oo::define ::TimeHudWidget superclass ::BasicHud
} else {
oo::class create ::TimeHudWidget {
    superclass ::BasicHud
}
}

oo::define ::TimeHudWidget {
    method initDefaults_TimeHudWidget {} {
        my variable TIME_STRING TIME_CHAR_ARRAY offset string totalDigits timer
        set TIME_STRING {}
        set TIME_CHAR_ARRAY {}
        set offset 0
        set string {}
        set totalDigits 0
        set timer {}
    }
    method initFields_TimeHudWidget {} {
        my jset TIME_STRING "Time "
        my jset TIME_CHAR_ARRAY [jarrayfrom [list [scan "T" %c] [scan "i" %c] [scan "m" %c] [scan "e" %c] [scan " " %c]] {CHAR}]
        
        my jset string [[::PrimitiveLongSingleton::getInstance] jget ZERO]
        my jset totalDigits 1
        
        return
    }
    
    
    constructor {location direction bufferZone basicColor timer} {
        my initDefaults_TimeHudWidget
        next $location $direction $bufferZone $basicColor
        my initFields_TimeHudWidget
        my jset timer $timer
        my set
        my jset updateMaxHeight 14
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset updateMaxWidth [jint [expr {[$font getSize] * 5}]]
        my jset offset [jint [expr {[$font stringWidth [my jget TIME_STRING]] + [::MyFontProcessor::defaultStringWidth $font 3]}]]
        my [jsupermethod [self class] updateMeasurement] $graphics
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        [my jget timer] update
        my set
            return
        }
        return [next {*}$args]
    }
    

    method set {} {
        my variable timer
        my jset string [$timer getTimeChars]
        my jset totalDigits [$timer getCurrentTotalDigits]
    }
    

    method getTimer {} {
        return [my jget timer]
    }
    

    method paint {graphics} {
        my variable TIME_CHAR_ARRAY
        my [jsupermethod [self class] paintDX] $graphics $TIME_CHAR_ARRAY 0 [$TIME_CHAR_ARRAY length] [my jget string] 0 [my jget totalDigits] [my jget offset]
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.time.TimeHudWidget} ::TimeHudWidget

namespace eval ::TimeHudWidget {
    proc getInstance {location direction basicColor timer} {
        return [::TimeHudWidget new $location $direction 2 $basicColor $timer]
    }
}


