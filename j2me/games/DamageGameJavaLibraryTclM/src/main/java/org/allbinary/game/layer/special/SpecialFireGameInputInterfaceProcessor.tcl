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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SpecialGameInputInterfaceProcessor}

if {[info object isa class ::SpecialFireGameInputInterfaceProcessor]} {
    oo::define ::SpecialFireGameInputInterfaceProcessor superclass ::SpecialGameInputInterfaceProcessor
} else {
oo::class create ::SpecialFireGameInputInterfaceProcessor {
    superclass ::SpecialGameInputInterfaceProcessor
}
}

oo::define ::SpecialFireGameInputInterfaceProcessor {
    method initDefaults_SpecialFireGameInputInterfaceProcessor {} {
    }
    method initFields_SpecialFireGameInputInterfaceProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialFireGameInputInterfaceProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialFireGameInputInterfaceProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget specialGameInputInterface] fire $allbinaryLayerManager $gameKeyEvent
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialFireGameInputInterfaceProcessor} ::SpecialFireGameInputInterfaceProcessor

namespace eval ::SpecialFireGameInputInterfaceProcessor {
}


