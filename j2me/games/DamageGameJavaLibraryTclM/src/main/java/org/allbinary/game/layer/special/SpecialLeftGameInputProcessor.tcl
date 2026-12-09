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

if {[info object isa class ::SpecialLeftGameInputProcessor]} {
    oo::define ::SpecialLeftGameInputProcessor superclass ::SpecialGameInputProcessor
} else {
oo::class create ::SpecialLeftGameInputProcessor {
    superclass ::SpecialGameInputProcessor
}
}

oo::define ::SpecialLeftGameInputProcessor {
    method initDefaults_SpecialLeftGameInputProcessor {} {
    }
    method initFields_SpecialLeftGameInputProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialLeftGameInputProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialLeftGameInputProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget collidableDestroyableDamageableLayer] left
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialLeftGameInputProcessor} ::SpecialLeftGameInputProcessor

namespace eval ::SpecialLeftGameInputProcessor {
}


