# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.rts.technology

if {[info object isa class ::DamageTechnology]} {
    oo::define ::DamageTechnology superclass ::JObject
} else {
oo::class create ::DamageTechnology {
    superclass ::JObject
}
}

oo::define ::DamageTechnology {
    method initDefaults_DamageTechnology {} {
        my jset level 0
        my jset maxLevel 0
    }
    method initFields_DamageTechnology {} {
        
        
        return
    }
    
    constructor {maxLevel} {
        my initDefaults_DamageTechnology
        next
        my initFields_DamageTechnology
        my jset maxLevel $maxLevel
    }
    

    method isCompleted {} {
        return false
    }
    

    method getPercentComplete {} {
        return 0
    }
    

    method getLevel {} {
        return [my jget level]
    }
    

    method getMaxLevel {} {
        return [my jget maxLevel]
    }
    

    method getCost {} {
        return 0
    }
    

    method downgrade {} {
    }
    

    method getDowngradeCost {} {
        return 0
    }
    

    method isDowngradeable {} {
        return false
    }
    

    method getUpgradeCost {} {
        return [jint [expr {[jint [expr {[my getLevel] * [my getLevel]}]] * 1000}]]
    }
    

    method isUpgradeable {} {
        if {[expr {[my getLevel] < [my getMaxLevel]}]} {
            return true
        } else {
            return false
        }
    }
    

    method upgrade {} {
        my jpostinc level 1
        set unitTechnologySingletonFactory [::UnitTechnologySingletonFactory::getInstance]
        $unitTechnologySingletonFactory setDamage [jint [expr {[$unitTechnologySingletonFactory getDamage] + [jint [expr {[my getLevel] * 100}]]}]]
    }
    

    method isSelfUpgradeable {} {
        return false
    }
}
jregisterclass {org.allbinary.game.rts.technology.DamageTechnology} ::DamageTechnology {::RTSInterface}

namespace eval ::DamageTechnology {
}


