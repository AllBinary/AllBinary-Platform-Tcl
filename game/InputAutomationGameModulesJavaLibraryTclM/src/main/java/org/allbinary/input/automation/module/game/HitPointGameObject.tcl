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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MeteredGameObject}

if {[info object isa class ::HitPointGameObject]} {
    oo::define ::HitPointGameObject superclass ::MeteredGameObject
} else {
oo::class create ::HitPointGameObject {
    superclass ::MeteredGameObject
}
}

oo::define ::HitPointGameObject {
    method initDefaults_HitPointGameObject {} {
        my variable damaged closeDeath HP_LABEL IS_DAMAGED_LABEL IS_CLOSE_DEATH_LABEL
        set damaged false
        set closeDeath false
        set HP_LABEL {}
        set IS_DAMAGED_LABEL {}
        set IS_CLOSE_DEATH_LABEL {}
    }
    method initFields_HitPointGameObject {} {
        my jset damaged false
        my jset closeDeath false
        my jset HP_LABEL "HP: "
        my jset IS_DAMAGED_LABEL "isDamaged: "
        my jset IS_CLOSE_DEATH_LABEL "isCloseDeath: "
        return
    }
    
    constructor {bufferedImage minX maxX y} {
        my initDefaults_HitPointGameObject
        next $bufferedImage $minX $maxX $y
        my initFields_HitPointGameObject
        if {[expr {[junbox [[my getRatios] get [jint [expr {[$bufferedImage length] - 1}]]] doubleValue] < [expr {double(1.0)}]}]} {
            my setDamaged true
        } else {
            my setDamaged false
        }
        if {[expr {[junbox [[my getRatios] get [jint [expr {[$bufferedImage length] - 1}]]] doubleValue] > [expr {double(0.25)}]}]} {
            my jset closeDeath false
        } else {
            my jset closeDeath true
        }
    }
    

    method isMoreThan {aFloat} {
        if {[expr {[junbox [[my getRatios] get [jint [expr {[[my getRatios] length] - 1}]]] doubleValue] > [expr {double($aFloat)}]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isCloseDeath {} {
        return [my jget closeDeath]
    }
    

    method setCloseDeath {closeDeath} {
        my jset closeDeath $closeDeath
    }
    

    method isDamaged {} {
        return [my jget damaged]
    }
    

    method setDamaged {damaged} {
        my jset damaged $damaged
    }
    

    method toString {} {
        set commonSeps [::CommonSeps::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget HP_LABEL]
        $stringBuffer append [my [jsupermethod [self class] toString]]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append [my jget IS_DAMAGED_LABEL]
        $stringBuffer appendboolean [my isDamaged]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append [my jget IS_CLOSE_DEATH_LABEL]
        $stringBuffer appendboolean [my isCloseDeath]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.HitPointGameObject} ::HitPointGameObject {::HitPointGameObjectInterface}

namespace eval ::HitPointGameObject {
}


