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
# package org.allbinary.game.tick
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerManager}

if {[info object isa class ::TickableLayerManager]} {
    oo::define ::TickableLayerManager superclass ::LayerManager
} else {
oo::class create ::TickableLayerManager {
    superclass ::LayerManager
}
}

oo::define ::TickableLayerManager {
    method initDefaults_TickableLayerManager {} {
    }
    method initFields_TickableLayerManager {} {
        return
    }
    
    constructor {} {
        my initDefaults_TickableLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_TickableLayerManager
    }
}
jregisterclass {org.allbinary.game.tick.TickableLayerManager} ::TickableLayerManager

namespace eval ::TickableLayerManager {
}


