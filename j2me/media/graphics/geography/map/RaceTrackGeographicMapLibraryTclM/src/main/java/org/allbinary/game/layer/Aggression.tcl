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
# package org.allbinary.game.layer

if {[info object isa class ::Aggression]} {
    oo::define ::Aggression superclass ::JObject
} else {
oo::class create ::Aggression {
    superclass ::JObject
}
}

oo::define ::Aggression {
    method initDefaults_Aggression {} {
        my variable ram projectile drops
        set ram {}
        set projectile {}
        set drops {}
    }
    method initFields_Aggression {} {
        my jset ram [[::SmallIntegerSingletonFactory::getInstance] getAt 0]
        my jset projectile [[::SmallIntegerSingletonFactory::getInstance] getAt 0]
        my jset drops [[::SmallIntegerSingletonFactory::getInstance] getAt 0]
        return
    }
    
    constructor {ram projectile drops} {
        my initDefaults_Aggression
        next
        my initFields_Aggression
        my setRam $ram
        my setProjectile $projectile
        my setDrops $drops
    }
    

    method getRam {} {
        return [my jget ram]
    }
    

    method setRam {ram} {
        my jset ram $ram
    }
    

    method getProjectile {} {
        return [my jget projectile]
    }
    

    method setProjectile {projectile} {
        my jset projectile $projectile
    }
    

    method getDrops {} {
        return [my jget drops]
    }
    

    method setDrops {drops} {
        my jset drops $drops
    }
}
jregisterclass {org.allbinary.game.layer.Aggression} ::Aggression

namespace eval ::Aggression {
}


