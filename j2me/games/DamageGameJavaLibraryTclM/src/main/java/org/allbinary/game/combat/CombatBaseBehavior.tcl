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
# package org.allbinary.game.combat

if {[info object isa class ::CombatBaseBehavior]} {
    oo::define ::CombatBaseBehavior superclass ::JObject
} else {
oo::class create ::CombatBaseBehavior {
    superclass ::JObject
}
}

oo::define ::CombatBaseBehavior {
    method initDefaults_CombatBaseBehavior {} {
        my variable damageableBaseBehavior destroyableBaseBehavior readyForExplosion
        set damageableBaseBehavior {}
        set destroyableBaseBehavior {}
        set readyForExplosion false
    }
    method initFields_CombatBaseBehavior {} {
        
        
        
        return
    }
    
    constructor {damageableBaseBehavior destroyableBaseBehavior} {
        my initDefaults_CombatBaseBehavior
        next
        my jset damageableBaseBehavior $damageableBaseBehavior
        my jset destroyableBaseBehavior $destroyableBaseBehavior
    }
    

    method getDamageableBaseBehavior {} {
        return [my jget damageableBaseBehavior]
    }
    

    method getDestroyableBaseBehavior {} {
        return [my jget destroyableBaseBehavior]
    }
    

    method isReadyForExplosion {} {
        return [my jget readyForExplosion]
    }
    

    method setReadyForExplosion {readyForExplosion} {
        my jset readyForExplosion $readyForExplosion
    }
}
jregisterclass {org.allbinary.game.combat.CombatBaseBehavior} ::CombatBaseBehavior

namespace eval ::CombatBaseBehavior {
    variable NULL_COMBAT_BEHAVIORValue {}
    variable NULL_COMBAT_BEHAVIORSet 0
    proc staticGet_NULL_COMBAT_BEHAVIOR {} {
        variable NULL_COMBAT_BEHAVIORValue
        variable NULL_COMBAT_BEHAVIORSet
        if {!$NULL_COMBAT_BEHAVIORSet} {
            set NULL_COMBAT_BEHAVIORSet 1
            set NULL_COMBAT_BEHAVIORValue [::CombatBaseBehavior new [::DamageableBaseBehavior::getInstance] [::DestroyableBaseBehavior::getInstance]]
        }
        return $NULL_COMBAT_BEHAVIORValue
    }
    proc staticSet_NULL_COMBAT_BEHAVIOR {value} {
        variable NULL_COMBAT_BEHAVIORValue
        variable NULL_COMBAT_BEHAVIORSet
        set NULL_COMBAT_BEHAVIORSet 1
        set NULL_COMBAT_BEHAVIORValue $value
    }
}


