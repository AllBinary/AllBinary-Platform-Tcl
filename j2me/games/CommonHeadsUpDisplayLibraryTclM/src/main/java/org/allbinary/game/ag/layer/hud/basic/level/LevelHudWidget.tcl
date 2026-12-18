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
# package org.allbinary.game.ag.layer.hud.basic.level
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicHud}

if {[info object isa class ::LevelHudWidget]} {
    oo::define ::LevelHudWidget superclass ::BasicHud
} else {
oo::class create ::LevelHudWidget {
    superclass ::BasicHud
}
}

oo::define ::LevelHudWidget {
    method initDefaults_LevelHudWidget {} {
        my variable level maxlevel levelString levelNumberCharArray levelNumberTotalDigits offset primitiveLongUtil
        set level 0
        set maxlevel 0
        set levelString {}
        set levelNumberCharArray {}
        set levelNumberTotalDigits 0
        set offset 0
        set primitiveLongUtil {}
    }
    method initFields_LevelHudWidget {} {
        
        
        
        my jset levelNumberCharArray [[::NullUtil::getInstance] jget NULL_CHAR_ARRAY]
        
        
        
        return
    }
    
    
    constructor {maxlevel location direction} {
        my initDefaults_LevelHudWidget
        next $location $direction 2 [[::BasicColorFactory::getInstance] jget GREY]
        my initFields_LevelHudWidget
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen 1000]
        set LEVEL "Lv "
        my jset levelString [jtochararray $LEVEL]
        my jset maxlevel $maxlevel
        my jset level $maxlevel
        my update
        my jset updateMaxHeight 14
    }
    

    method updateMeasurement {graphics} {
        my variable levelString
        set font [$graphics getFont]
        my jset updateMaxWidth [jint [expr {[$font getSize] * 4}]]
        my jset offset [jint [expr {[$font charsWidth $levelString 0 [$levelString length]] + [$font getSize]}]]
        my [jsupermethod [self class] updateMeasurement] $graphics
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable primitiveLongUtil
        my jset levelNumberCharArray [$primitiveLongUtil getCharArray [my jget level]]
        my jset levelNumberTotalDigits [$primitiveLongUtil getCurrentTotalDigits]
            return
        }
        return [next {*}$args]
    }
    

    method setLevel {level} {
        my jset level $level
        my update
    }
    

    method nextLevel {} {
        my jpostinc level 1
        my update
    }
    

    method previousLevel {} {
        my variable level
        my jpostinc level -1
        if {[expr {$level < 0}]} {
            my jset level 0
        }
        my update
    }
    

    method isComplete {} {
        if {[expr {[my jget level] <= [my jget maxlevel]}]} {
            return false
        } else {
            return true
        }
    }
    

    method paint {graphics} {
        my variable levelString
        my [jsupermethod [self class] paintDX] $graphics $levelString 0 [$levelString length] [my jget levelNumberCharArray] 0 [my jget levelNumberTotalDigits] [my jget offset]
    }
    

    method paintThreed {graphics} {
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.level.LevelHudWidget} ::LevelHudWidget {::PaintableInterface}

namespace eval ::LevelHudWidget {
    proc createHud {maxlevel location direction} {
        return [::LevelHudWidget new $maxlevel $location $direction]
    }
}


