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
# package org.allbinary.game.collision.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerManager}

if {[info object isa class ::CollidableInterfaceLayerManager]} {
    oo::define ::CollidableInterfaceLayerManager superclass ::LayerManager
} else {
oo::class create ::CollidableInterfaceLayerManager {
    superclass ::LayerManager
}
}

oo::define ::CollidableInterfaceLayerManager {
    method initDefaults_CollidableInterfaceLayerManager {} {
    }
    method initFields_CollidableInterfaceLayerManager {} {
        return
    }
    
    constructor {} {
        my initDefaults_CollidableInterfaceLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_CollidableInterfaceLayerManager
    }
}
jregisterclass {org.allbinary.game.collision.layer.CollidableInterfaceLayerManager} ::CollidableInterfaceLayerManager

namespace eval ::CollidableInterfaceLayerManager {
}


