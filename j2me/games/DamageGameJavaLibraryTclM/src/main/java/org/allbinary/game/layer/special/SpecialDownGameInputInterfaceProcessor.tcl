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

if {[info object isa class ::SpecialDownGameInputInterfaceProcessor]} {
    oo::define ::SpecialDownGameInputInterfaceProcessor superclass ::SpecialGameInputInterfaceProcessor
} else {
oo::class create ::SpecialDownGameInputInterfaceProcessor {
    superclass ::SpecialGameInputInterfaceProcessor
}
}

oo::define ::SpecialDownGameInputInterfaceProcessor {
    method initDefaults_SpecialDownGameInputInterfaceProcessor {} {
    }
    method initFields_SpecialDownGameInputInterfaceProcessor {} {
        return
    }
    
    constructor {collidableDestroyableDamageableLayer} {
        my initDefaults_SpecialDownGameInputInterfaceProcessor
        next $collidableDestroyableDamageableLayer
        my initFields_SpecialDownGameInputInterfaceProcessor
    }
    

    method processEvent {allbinaryLayerManager gameKeyEvent} {
        [my jget specialGameInputInterface] down
    }
}
jregisterclass {org.allbinary.game.layer.special.SpecialDownGameInputInterfaceProcessor} ::SpecialDownGameInputInterfaceProcessor

namespace eval ::SpecialDownGameInputInterfaceProcessor {
}


