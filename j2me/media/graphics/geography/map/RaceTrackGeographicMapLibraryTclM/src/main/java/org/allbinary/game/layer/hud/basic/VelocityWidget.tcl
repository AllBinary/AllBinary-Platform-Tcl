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
    method initFields_VelocityWidget {} {
        my jset KILOMETERS_PER_HOUR_STR {}
        my jset totalChars 0
        my jset velocity 0
        my jset maxVelocity 0
        my jset string {}
        my jset totalDigits 0
        my jset powerOfTenVelocity 0
        my jset primitiveLongUtil {}
        my jset offset 0
        my jset offset2 0
        my jset KILOMETERS_PER_HOUR_STR [jarrayfrom [list [scan " " %c] [scan "k" %c] [scan "m" %c] [scan "/" %c] [scan "h" %c]]]
        my jset totalChars [[my jget KILOMETERS_PER_HOUR_STR] length]
        
        
        my jset string [[::PrimitiveLongSingleton::getInstance] jget ZERO]
        my jset totalDigits 1
        
        
        my jset offset 0
        my jset offset2 0
        return
    }
    

    constructor {powerOfTenVelocity location direction basicColor} {
        next $location $direction 2 $basicColor
        my initFields_VelocityWidget
        my jset powerOfTenVelocity $powerOfTenVelocity
        my jset maxVelocity $powerOfTenVelocity
        my jset velocity 0
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen $powerOfTenVelocity]
        my jset updateMaxHeight 14
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset updateMaxWidth [expr {[$font getSize] * ([expr {[expr {5 + [[::MathUtil::getInstance] getTotalDigits [my jget powerOfTenVelocity]]}] + 1}])}]
        next $graphics
        my jset offset [expr {[::MyFontProcessor::defaultStringWidth $font [[my jget primitiveLongUtil] getMaxDigits]] + [::MyFontProcessor::defaultStringWidth $font 2]}]
        my jset offset2 [expr {[expr {[my jget offset] - [::MyFontProcessor::defaultStringWidth $font [my jget totalDigits]]}] - [::MyFontProcessor::defaultStringWidth $font 2]}]
    }
    

    method get {} {
        return [my jget velocity]
    }
    

    method add {value} {
        my set [jint [expr {[my jget velocity] + $value}]]
    }
    

    method set {value} {
        set lastVelocity [my jget velocity]
        my jset velocity $value
        if {[expr {[my jget velocity] > [my jget maxVelocity]}]} {
            my jset velocity 0
        }
        if {[expr {$lastVelocity != [my jget velocity]}]} {
            my jset string [[my jget primitiveLongUtil] getCharArray [jint [expr {[my jget velocity] * 18}]]]
            if {[[::OpenGLFeatureUtil::getInstance] isAnyThreed]} {
                my jset totalDigits [expr {[[my jget primitiveLongUtil] getCurrentTotalDigits] + 1}]
            } else {
                my jset totalDigits [[my jget primitiveLongUtil] getCurrentTotalDigits]
            }
            my jset myFontProcessor [my jget updateMyFontProcessor]
        }
    }
    

    method reduce {value} {
        my set [jint [expr {[my jget velocity] - $value}]]
    }
    

    method paint {graphics} {
        next $graphics [my jget string] 0 [my jget totalDigits] [my jget KILOMETERS_PER_HOUR_STR] 0 [my jget totalChars] [my jget offset2] [my jget offset]
    }
}

namespace eval ::VelocityWidget {
}


