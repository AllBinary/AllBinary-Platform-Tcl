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

if {[info object isa class ::DamageUtil]} {
    oo::define ::DamageUtil superclass ::JObject
} else {
oo::class create ::DamageUtil {
    superclass ::JObject
}
}

oo::define ::DamageUtil {
    method initDefaults_DamageUtil {} {
        my variable logUtil COLLIDE
        set logUtil {}
        set COLLIDE {}
    }
    method initFields_DamageUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset COLLIDE "collide"
        return
    }
    
    
    constructor {} {
        my initDefaults_DamageUtil
        next
        my initFields_DamageUtil
    }
    

    method process {damageableInterface damageableInterface2} {
        $damageableInterface damage [$damageableInterface2 getDamage 0] 0
    }
    

    method debugDamage {collidableInterfaceCompositeInterface1 collidableInterfaceCompositeInterface} {
        set collidableDestroyableDamageableLayer $collidableInterfaceCompositeInterface
        set damage [$collidableDestroyableDamageableLayer getDamage 0]
        if {[expr {$damage > 20000}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Collision "
            $stringBuffer append [jstr $collidableInterfaceCompositeInterface1]
            $stringBuffer append " with: "
            $stringBuffer append [jstr $collidableInterfaceCompositeInterface]
            $stringBuffer append " damage: "
            $stringBuffer appendint $damage
            [my jget logUtil] putF [jstr $stringBuffer] $collidableInterfaceCompositeInterface1 [my jget COLLIDE]
        }
    }
}
jregisterclass {org.allbinary.game.combat.damage.DamageUtil} ::DamageUtil

namespace eval ::DamageUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DamageUtil new]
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
        return [::DamageUtil::staticGet_instance]
    }
}


