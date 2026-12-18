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
# package org.allbinary.game.combat.damage
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DamageFloaters}

if {[info object isa class ::AnimationDamageFloaters]} {
    oo::define ::AnimationDamageFloaters superclass ::DamageFloaters
} else {
oo::class create ::AnimationDamageFloaters {
    superclass ::DamageFloaters
}
}

oo::define ::AnimationDamageFloaters {
    method initDefaults_AnimationDamageFloaters {} {
        my variable logUtil layerInterface animationInterfaceArray circularIndexUtil dx dy
        set logUtil {}
        set layerInterface {}
        set animationInterfaceArray {}
        set circularIndexUtil {}
        set dx 0
        set dy 0
    }
    method initFields_AnimationDamageFloaters {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        return
    }
    
    constructor {layerInterface animationInterfaceArray dx dy} {
        my initDefaults_AnimationDamageFloaters
        next
        my initFields_AnimationDamageFloaters
        my jset animationInterfaceArray $animationInterfaceArray
        for {set index [jint [expr {[[my jget animationInterfaceArray] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [[my jget animationInterfaceArray] get $index] setFrame [jint [expr {[[[my jget animationInterfaceArray] get $index] getSize] - 1}]]
        }
        my jset layerInterface $layerInterface
        my jset circularIndexUtil [::CircularIndexUtil::createInstance [[my jget animationInterfaceArray] length]]
        my jset dx $dx
        my jset dy $dy
    }
    

    method add {damage} {
        my variable circularIndexUtil
        set i [$circularIndexUtil getIndex]
        [[my jget animationInterfaceArray] get $i] setFrame 0
        $circularIndexUtil next
    }
    

    method paint {graphics} {
        my variable animationInterfaceArray
        try {
            set viewPosition [[my jget layerInterface] getViewPosition]
            set x [$viewPosition getX]
            set y [$viewPosition getY]
            for {set index 0} {[expr {$index < [$animationInterfaceArray length]}]} {jpostincr index 1} {
                set animationInterface [$animationInterfaceArray get $index]
                if {[expr {[$animationInterface getFrame] < [jint [expr {[$animationInterface getAnimationSize] - 1}]]}]} {
                    set delta [jint [expr {[$animationInterface getFrame] * 20}]]
                    $animationInterface paintXY $graphics [jint [expr {$x + [my jget dx]}]] [jint [expr {[jint [expr {$y - $delta}]] + [my jget dy]}]]
                    $animationInterface nextFrame
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            set canvasStrings [::CanvasStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$canvasStrings jget PAINT] $e
        }
    }
}
jregisterclass {org.allbinary.game.combat.damage.AnimationDamageFloaters} ::AnimationDamageFloaters

namespace eval ::AnimationDamageFloaters {
}


