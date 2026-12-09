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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerManager}

if {[info object isa class ::GameInputLayerManager]} {
    oo::define ::GameInputLayerManager superclass ::LayerManager
} else {
oo::class create ::GameInputLayerManager {
    superclass ::LayerManager
}
}

oo::define ::GameInputLayerManager {
    method initDefaults_GameInputLayerManager {} {
    }
    method initFields_GameInputLayerManager {} {
        return
    }
    
    constructor {} {
        my initDefaults_GameInputLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_GameInputLayerManager
    }
}
jregisterclass {org.allbinary.game.input.GameInputLayerManager} ::GameInputLayerManager

namespace eval ::GameInputLayerManager {
}


