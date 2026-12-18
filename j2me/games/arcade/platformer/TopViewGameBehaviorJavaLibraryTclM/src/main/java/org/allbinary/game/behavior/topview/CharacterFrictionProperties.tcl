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
# package org.allbinary.game.behavior.topview
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::FrictionProperties}

if {[info object isa class ::CharacterFrictionProperties]} {
    oo::define ::CharacterFrictionProperties superclass ::FrictionProperties
} else {
oo::class create ::CharacterFrictionProperties {
    superclass ::FrictionProperties
}
}

oo::define ::CharacterFrictionProperties {
    method initDefaults_CharacterFrictionProperties {} {
        my variable WATER_FRICTION_NOMINATOR AIR_FRICTION_NOMINATOR COLLISION_FRICTION_NOMINATOR
        set WATER_FRICTION_NOMINATOR 0
        set AIR_FRICTION_NOMINATOR 0
        set COLLISION_FRICTION_NOMINATOR 0
    }
    method initFields_CharacterFrictionProperties {} {
        
        
        
        return
    }
    
    constructor {airFriction waterFriction collisionFriction} {
        my initDefaults_CharacterFrictionProperties
        next
        my jset AIR_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $airFriction}]]
        my jset COLLISION_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $collisionFriction}]]
        my jset WATER_FRICTION_NOMINATOR [jint [expr {[::FrictionData::getFrictionDenominator] - $waterFriction}]]
    }
    

    method getWATER_FRICTION_NOMINATOR {} {
        return [my jget WATER_FRICTION_NOMINATOR]
    }
    

    method getAIR_FRICTION_NOMINATOR {} {
        return [my jget AIR_FRICTION_NOMINATOR]
    }
    

    method getCOLLISION_FRICTION_NOMINATOR {} {
        return [my jget COLLISION_FRICTION_NOMINATOR]
    }
}
jregisterclass {org.allbinary.game.behavior.topview.CharacterFrictionProperties} ::CharacterFrictionProperties

namespace eval ::CharacterFrictionProperties {
}


