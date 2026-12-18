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
# package org.allbinary.game.ag.layer.hud.basic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicHud}

if {[info object isa class ::NumberStringHud]} {
    oo::define ::NumberStringHud superclass ::BasicHud
} else {
oo::class create ::NumberStringHud {
    superclass ::BasicHud
}
}

oo::define ::NumberStringHud {
    method initDefaults_NumberStringHud {} {
        my variable primitiveLongUtil prependString PREPEND_STRING value max offset valueString valueTotalDigits
        set primitiveLongUtil {}
        set prependString {}
        set PREPEND_STRING {}
        set value 0
        set max 0
        set offset 0
        set valueString {}
        set valueTotalDigits 0
    }
    method initFields_NumberStringHud {} {
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {prependString max location direction bufferZone basicColor} {
        my initDefaults_NumberStringHud
        next $location $direction $bufferZone $basicColor
        my jset prependString $prependString
        my jset PREPEND_STRING [jtochararray $prependString]
        my jset valueString [[[::PrimitiveLongSingleton::getInstance] jget NUMBER_CHAR_ARRAYS] get 0]
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen [jint [expr {$max + 1}]]]
        my jset max $max
        my jset value 0
        if {[expr {$direction == 0}]} {
            ::error [jexception RuntimeException [[::BasicHudFactory::getInstance] jget DIRECTION_EXCEPTION]]
        }
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset offset [jint [expr {[$font stringWidth [my jget prependString]] + [::MyFontProcessor::defaultCharWidth $font]}]]
        my [jsupermethod [self class] updateMeasurement] $graphics
    }
    
    method get {args} {
        if {[llength $args] == 0} {
        return [my jget value]
            return
        }
        return [next {*}$args]
    }
    

    method add {value} {
        my set [jint [expr {[my jget value] + $value}]]
    }
    

    method set {value} {
        my variable primitiveLongUtil
        my jset value $value
        if {[expr {[my jget value] > [my jget max]}]} {
            my jset value 0
        }
        my jset valueString [$primitiveLongUtil getCharArray [my jget value]]
        my jset valueTotalDigits [$primitiveLongUtil getCurrentTotalDigits]
    }
    

    method reduce {value} {
        my set [jint [expr {[my jget value] - $value}]]
    }
    

    method paint {graphics} {
        my variable PREPEND_STRING
        my [jsupermethod [self class] paintDX] $graphics $PREPEND_STRING 0 [$PREPEND_STRING length] [my jget valueString] 0 [my jget valueTotalDigits] [my jget offset]
    }
    

    method paintXY {graphics x y} {
        my variable PREPEND_STRING
        [my jget myFontProcessor] process $graphics
        set charArray $PREPEND_STRING
        set len [$PREPEND_STRING length]
        set charArray2 [my jget valueString]
        set len2 [my jget valueTotalDigits]
        [my jget basicSetColorUtil] setBasicColorP $graphics [my getBasicColorP]
        $graphics drawChars $charArray 0 $len $x $y 0
        $graphics drawChars $charArray2 0 $len2 [jint [expr {$x - [my jget offset]}]] $y 0
    }
    

    method paintThreed {graphics} {
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.NumberStringHud} ::NumberStringHud {::PaintableInterface}

namespace eval ::NumberStringHud {
}


