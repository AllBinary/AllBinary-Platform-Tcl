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

if {[info object isa class ::PtsDamageFloaters]} {
    oo::define ::PtsDamageFloaters superclass ::DamageFloaters
} else {
oo::class create ::PtsDamageFloaters {
    superclass ::DamageFloaters
}
}

oo::define ::PtsDamageFloaters {
    method initDefaults_PtsDamageFloaters {} {
        my variable basicSetColorUtil layerInterface lastDamage lastDamageString lastDamageStringSizeArray circularIndexUtil primitiveLongUtil myRandomFactory
        set basicSetColorUtil {}
        set layerInterface {}
        set lastDamage {}
        set lastDamageString {}
        set lastDamageStringSizeArray {}
        set circularIndexUtil {}
        set primitiveLongUtil {}
        set myRandomFactory {}
    }
    method initFields_PtsDamageFloaters {} {
        my jset basicSetColorUtil [::BasicColorSetUtil::getInstance]
        
        my jset lastDamage [jarray 5 0 {INT}]
        my jset lastDamageString [jmatrix 0 {CHAR} 5 0]
        my jset lastDamageStringSizeArray [jarray 5 0 {INT}]
        my jset circularIndexUtil [::CircularIndexUtil::createInstance 5]
        
        my jset myRandomFactory [::MyRandomFactory::getInstance]
        return
    }
    
    constructor {layerInterface} {
        my initDefaults_PtsDamageFloaters
        next
        my initFields_PtsDamageFloaters
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen 100000]
        my jset layerInterface $layerInterface
        set CHAR_ARRAY [[::CharArrayFactory::getInstance] getZeroCharArray]
        for {set index [jint [expr {[[my jget lastDamageString] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [my jget lastDamageString] set $index $CHAR_ARRAY
        }
    }
    

    method add {damage} {
        my variable lastDamage circularIndexUtil primitiveLongUtil
        set index [$circularIndexUtil getIndex]
        $lastDamage set $index $damage
        [my jget lastDamageString] set $index [$primitiveLongUtil getCharArray [$lastDamage get $index]]
        [my jget lastDamageStringSizeArray] set $index [$primitiveLongUtil getCurrentTotalDigits]
        $circularIndexUtil next
    }
    

    method paint {graphics} {
        my variable lastDamage
        set viewPosition [[my jget layerInterface] getViewPosition]
        set x [$viewPosition getX]
        set y [$viewPosition getY]
        for {set index [jint [expr {[$lastDamage length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            if {[expr {[$lastDamage get $index] != 0}]} {
                set delta [jint [expr {10 * [jint [expr {$index + 2}]]}]]
                [my jget basicSetColorUtil] setBasicColorP $graphics [[::PtsDamageFloaters::staticGet_basicColorArrayIndexer] get]
                $graphics drawChars [[my jget lastDamageString] get $index] 0 [[my jget lastDamageStringSizeArray] get $index] [jint [expr {$x - [[my jget myRandomFactory] getNextInt $delta]}]] [jint [expr {$y - $delta}]] 0
                [::PtsDamageFloaters::staticGet_basicColorArrayIndexer] next
            }
            $lastDamage set $index 0
        }
    }
}
jregisterclass {org.allbinary.game.combat.damage.PtsDamageFloaters} ::PtsDamageFloaters

namespace eval ::PtsDamageFloaters {
    variable basicColorArrayIndexerValue {}
    variable basicColorArrayIndexerSet 0
    proc staticGet_basicColorArrayIndexer {} {
        variable basicColorArrayIndexerValue
        variable basicColorArrayIndexerSet
        if {!$basicColorArrayIndexerSet} {
            set basicColorArrayIndexerSet 1
            set basicColorArrayIndexerValue [::BasicColorArrayIndexer new [jarrayfrom [list [[::BasicColorFactory::getInstance] jget WHITE] [[::BasicColorFactory::getInstance] jget RED] [[::BasicColorFactory::getInstance] jget YELLOW] [[::BasicColorFactory::getInstance] jget BLUE]] {ClassOrInterfaceType}]]
        }
        return $basicColorArrayIndexerValue
    }
    proc staticSet_basicColorArrayIndexer {value} {
        variable basicColorArrayIndexerValue
        variable basicColorArrayIndexerSet
        set basicColorArrayIndexerSet 1
        set basicColorArrayIndexerValue $value
    }
}


