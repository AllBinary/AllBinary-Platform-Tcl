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
# package org.allbinary.game.input

if {[info object isa class ::J2MEKeyFactory]} {
    oo::define ::J2MEKeyFactory superclass ::JObject
} else {
oo::class create ::J2MEKeyFactory {
    superclass ::JObject
}
}

oo::define ::J2MEKeyFactory {
    method initDefaults_J2MEKeyFactory {} {
        my variable gameKeyFactory
        set gameKeyFactory {}
    }
    method initFields_J2MEKeyFactory {} {
        my jset gameKeyFactory [::GameKeyFactory::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_J2MEKeyFactory
        next
        my initFields_J2MEKeyFactory
    }
    

    method init {} {
        my variable gameKeyFactory
        set gameKeyArray [jarrayfrom [list [$gameKeyFactory jget DOWN] [$gameKeyFactory jget FIRE] [$gameKeyFactory jget GAME_A] [$gameKeyFactory jget GAME_B] [$gameKeyFactory jget GAME_C] [$gameKeyFactory jget GAME_D] [$gameKeyFactory jget KEY_NUM0] [$gameKeyFactory jget KEY_NUM1] [$gameKeyFactory jget KEY_NUM2] [$gameKeyFactory jget KEY_NUM3] [$gameKeyFactory jget KEY_NUM4] [$gameKeyFactory jget KEY_NUM5] [$gameKeyFactory jget KEY_NUM6] [$gameKeyFactory jget KEY_NUM7] [$gameKeyFactory jget KEY_NUM8] [$gameKeyFactory jget KEY_NUM9] [$gameKeyFactory jget KEY_POUND] [$gameKeyFactory jget KEY_STAR] [$gameKeyFactory jget LEFT] [$gameKeyFactory jget LEVEL_DOWN] [$gameKeyFactory jget LEVEL_UP] [$gameKeyFactory jget NONE] [$gameKeyFactory jget RIGHT] [$gameKeyFactory jget UP]] {ClassOrInterfaceType}]
        set inputFactory [::InputFactory::getInstance]
        for {set index [$gameKeyArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            $inputFactory add [[$gameKeyArray get $index] getId] [$gameKeyArray get $index]
        }
    }
    

    method isSubmission {input} {
        if {[expr {$input eq [[my jget gameKeyFactory] jget FIRE]}]} {
            return true
        }
        return false
    }
    

    method isDelete {input} {
        if {[expr {$input eq [[my jget gameKeyFactory] jget GAME_D]}]} {
            return true
        }
        return false
    }
    

    method isBackSpace {input} {
        return false
    }
    

    method isUp {input} {
        if {[expr {$input eq [[my jget gameKeyFactory] jget UP]}]} {
            return true
        }
        return false
    }
    

    method isDown {input} {
        if {[expr {$input eq [[my jget gameKeyFactory] jget DOWN]}]} {
            return true
        }
        return false
    }
    

    method isLeft {input} {
        if {[expr {$input eq [[my jget gameKeyFactory] jget LEFT]}]} {
            return true
        }
        return false
    }
    

    method isRight {input} {
        if {[expr {$input eq [[my jget gameKeyFactory] jget RIGHT]}]} {
            return true
        }
        return false
    }
    

    method isEnter {input} {
        if {[expr {$input eq [[my jget gameKeyFactory] jget FIRE]}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.game.input.J2MEKeyFactory} ::J2MEKeyFactory

namespace eval ::J2MEKeyFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::J2MEKeyFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::J2MEKeyFactory::staticGet_instance]
    }
}


