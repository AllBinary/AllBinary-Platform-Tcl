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

if {[info object isa class ::SpecialFireGameInputProcessor]} {
    oo::define ::SpecialFireGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialFireGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialFireGameInputProcessor {
    method initDefaults_SpecialFireGameInputProcessor {} {
    }
    method initFields_SpecialFireGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialFireGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialFireGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget collidableDestroyableDamageableLayer] fire $allbinaryLayerManager $gameKeyEvent
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialFireGameInputProcessor} ::SpecialFireGameInputProcessor

namespace eval ::SpecialFireGameInputProcessor {
}


