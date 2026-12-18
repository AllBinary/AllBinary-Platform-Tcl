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
# package org.allbinary.game.layer.hud.basic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicHud}

if {[info object isa class ::VelocityWidget]} {
    oo::define ::VelocityWidget superclass ::BasicHud
} else {
oo::class create ::VelocityWidget {
    superclass ::BasicHud
}
}

oo::define ::VelocityWidget {
    method initDefaults_VelocityWidget {} {
        my variable KILOMETERS_PER_HOUR_STR totalChars velocity maxVelocity string totalDigits powerOfTenVelocity primitiveLongUtil offset offset2
        set KILOMETERS_PER_HOUR_STR {}
        set totalChars 0
        set velocity 0
        set maxVelocity 0
        set string {}
        set totalDigits 0
        set powerOfTenVelocity 0
        set primitiveLongUtil {}
        set offset 0
        set offset2 0
    }
    method initFields_VelocityWidget {} {
        my jset KILOMETERS_PER_HOUR_STR [jarrayfrom [list [scan " " %c] [scan "k" %c] [scan "m" %c] [scan "/" %c] [scan "h" %c]] {CHAR}]
        my jset totalChars [[my jget KILOMETERS_PER_HOUR_STR] length]
        
        
        my jset string [[::PrimitiveLongSingleton::getInstance] jget ZERO]
        my jset totalDigits 1
        
        
        my jset offset 0
        my jset offset2 0
        return
    }
    
    constructor {powerOfTenVelocity location direction basicColor} {
        my initDefaults_VelocityWidget
        next $location $direction 2 $basicColor
        my initFields_VelocityWidget
        my jset powerOfTenVelocity $powerOfTenVelocity
        my jset maxVelocity $powerOfTenVelocity
        my jset velocity 0
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen $powerOfTenVelocity]
        my jset updateMaxHeight 14
    }
    

    method updateMeasurement {graphics} {
        my variable offset
        set font [$graphics getFont]
        my jset updateMaxWidth [jint [expr {[$font getSize] * [jint [expr {[jint [expr {5 + [[::MathUtil::getInstance] getTotalDigits [my jget powerOfTenVelocity]]}]] + 1}]]}]]
        my [jsupermethod [self class] updateMeasurement] $graphics
        my jset offset [jint [expr {[::MyFontProcessor::defaultStringWidth $font [[my jget primitiveLongUtil] getMaxDigits]] + [::MyFontProcessor::defaultStringWidth $font 2]}]]
        my jset offset2 [jint [expr {[jint [expr {$offset - [::MyFontProcessor::defaultStringWidth $font [my jget totalDigits]]}]] - [::MyFontProcessor::defaultStringWidth $font 2]}]]
    }
    
    method get {args} {
        if {[llength $args] == 0} {
        return [my jget velocity]
            return
        }
        return [next {*}$args]
    }
    

    method add {value} {
        my set [jint [expr {[my jget velocity] + $value}]]
    }
    

    method set {value} {
        my variable velocity totalDigits primitiveLongUtil
        set lastVelocity $velocity
        my jset velocity $value
        if {[expr {$velocity > [my jget maxVelocity]}]} {
            my jset velocity 0
        }
        if {[expr {$lastVelocity != $velocity}]} {
            my jset string [$primitiveLongUtil getCharArray [jint [expr {$velocity * 18}]]]
            if {[[::OpenGLFeatureUtil::getInstance] isAnyThreed]} {
                my jset totalDigits [jint [expr {[$primitiveLongUtil getCurrentTotalDigits] + 1}]]
            } else {
                my jset totalDigits [$primitiveLongUtil getCurrentTotalDigits]
            }
            my jset myFontProcessor [my jget updateMyFontProcessor]
        }
    }
    

    method reduce {value} {
        my set [jint [expr {[my jget velocity] - $value}]]
    }
    

    method paint {graphics} {
        my [jsupermethod [self class] paintDXY] $graphics [my jget string] 0 [my jget totalDigits] [my jget KILOMETERS_PER_HOUR_STR] 0 [my jget totalChars] [my jget offset2] [my jget offset]
    }
}
jregisterclass {org.allbinary.game.layer.hud.basic.VelocityWidget} ::VelocityWidget

namespace eval ::VelocityWidget {
}


