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

if {[info object isa class ::Special3GameInputProcessor]} {
    oo::define ::Special3GameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::Special3GameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::Special3GameInputProcessor {
    method initDefaults_Special3GameInputProcessor {} {
    }
    method initFields_Special3GameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_Special3GameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_Special3GameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget collidableDestroyableDamageableLayer] special3 $allbinaryLayerManager $gameKeyEvent
    }
}
jregisterclass {org.allbinary.game.layer.special.Special3GameInputProcessor} ::Special3GameInputProcessor

namespace eval ::Special3GameInputProcessor {
}


