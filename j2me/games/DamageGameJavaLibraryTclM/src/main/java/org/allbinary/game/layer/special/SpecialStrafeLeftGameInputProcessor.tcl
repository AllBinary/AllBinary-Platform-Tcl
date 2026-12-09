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
# package org.allbinary.game.layer.special
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SpecialGameInputProcessor}

if {[info object isa class ::SpecialStrafeLeftGameInputProcessor]} {
    oo::define ::SpecialStrafeLeftGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialStrafeLeftGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialStrafeLeftGameInputProcessor {
    method initDefaults_SpecialStrafeLeftGameInputProcessor {} {
    }
    method initFields_SpecialStrafeLeftGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialStrafeLeftGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialStrafeLeftGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget collidableDestroyableDamageableLayer] strafeLeft
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialStrafeLeftGameInputProcessor} ::SpecialStrafeLeftGameInputProcessor

namespace eval ::SpecialStrafeLeftGameInputProcessor {
}


