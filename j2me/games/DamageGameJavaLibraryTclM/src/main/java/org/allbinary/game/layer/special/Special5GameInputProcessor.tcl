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

if {[info object isa class ::Special5GameInputProcessor]} {
    oo::define ::Special5GameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::Special5GameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::Special5GameInputProcessor {
    method initDefaults_Special5GameInputProcessor {} {
    }
    method initFields_Special5GameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_Special5GameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_Special5GameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget collidableDestroyableDamageableLayer] special5 $allbinaryLayerManager $gameKeyEvent
    }
}
jregisterclass {org.allbinary.game.layer.special.Special5GameInputProcessor} ::Special5GameInputProcessor

namespace eval ::Special5GameInputProcessor {
}


