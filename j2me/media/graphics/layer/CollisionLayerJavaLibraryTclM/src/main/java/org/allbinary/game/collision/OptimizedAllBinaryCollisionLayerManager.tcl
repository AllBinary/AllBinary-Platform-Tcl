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
# package org.allbinary.game.collision
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerManager}

if {[info object isa class ::OptimizedAllBinaryCollisionLayerManager]} {
    oo::define ::OptimizedAllBinaryCollisionLayerManager superclass ::LayerManager
} else {
oo::class create ::OptimizedAllBinaryCollisionLayerManager {
    superclass ::LayerManager
}
}

oo::define ::OptimizedAllBinaryCollisionLayerManager {
    method initDefaults_OptimizedAllBinaryCollisionLayerManager {} {
    }
    method initFields_OptimizedAllBinaryCollisionLayerManager {} {
        return
    }
    
    constructor {} {
        my initDefaults_OptimizedAllBinaryCollisionLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_OptimizedAllBinaryCollisionLayerManager
    }
}
jregisterclass {org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerManager} ::OptimizedAllBinaryCollisionLayerManager

namespace eval ::OptimizedAllBinaryCollisionLayerManager {
}


