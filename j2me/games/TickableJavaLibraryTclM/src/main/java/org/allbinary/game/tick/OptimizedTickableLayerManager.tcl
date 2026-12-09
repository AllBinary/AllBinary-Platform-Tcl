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

if {[info object isa class ::OptimizedTickableLayerManager]} {
    oo::define ::OptimizedTickableLayerManager superclass ::LayerManager
} else {
oo::class create ::OptimizedTickableLayerManager {
    superclass ::LayerManager
}
}

oo::define ::OptimizedTickableLayerManager {
    method initDefaults_OptimizedTickableLayerManager {} {
    }
    method initFields_OptimizedTickableLayerManager {} {
        return
    }
    
    constructor {} {
        my initDefaults_OptimizedTickableLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_OptimizedTickableLayerManager
    }
}
jregisterclass {org.allbinary.game.tick.OptimizedTickableLayerManager} ::OptimizedTickableLayerManager

namespace eval ::OptimizedTickableLayerManager {
}


