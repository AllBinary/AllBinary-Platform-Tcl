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

if {[info object isa class ::SpecialStrafeRightGameInputInterfaceProcessor]} {
    oo::define ::SpecialStrafeRightGameInputInterfaceProcessor superclass ::SpecialGameInputInterfaceProcessor
} else {
oo::class create ::SpecialStrafeRightGameInputInterfaceProcessor {
    superclass ::SpecialGameInputInterfaceProcessor
}
}

oo::define ::SpecialStrafeRightGameInputInterfaceProcessor {
    method initDefaults_SpecialStrafeRightGameInputInterfaceProcessor {} {
    }
    method initFields_SpecialStrafeRightGameInputInterfaceProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialStrafeRightGameInputInterfaceProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialStrafeRightGameInputInterfaceProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget specialGameInputInterface] strafeRight
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialStrafeRightGameInputInterfaceProcessor} ::SpecialStrafeRightGameInputInterfaceProcessor

namespace eval ::SpecialStrafeRightGameInputInterfaceProcessor {
}


