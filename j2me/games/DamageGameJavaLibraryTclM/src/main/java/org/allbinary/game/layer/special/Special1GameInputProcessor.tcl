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

if {[info object isa class ::Special1GameInputProcessor]} {
    oo::define ::Special1GameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::Special1GameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::Special1GameInputProcessor {
    method initDefaults_Special1GameInputProcessor {} {
    }
    method initFields_Special1GameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_Special1GameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_Special1GameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget collidableDestroyableDamageableLayer] special1 $allbinaryLayerManager $gameKeyEvent
    }
}
jregisterclass {org.allbinary.game.layer.special.Special1GameInputProcessor} ::Special1GameInputProcessor

namespace eval ::Special1GameInputProcessor {
}


