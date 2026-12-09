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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CollisionHelper}

if {[info object isa class ::SourceCollisionHelper]} {
    oo::define ::SourceCollisionHelper superclass ::CollisionHelper
} else {
oo::class create ::SourceCollisionHelper {
    superclass ::CollisionHelper
}
}

oo::define ::SourceCollisionHelper {
    method initDefaults_SourceCollisionHelper {} {
    }
    method initFields_SourceCollisionHelper {} {
        return
    }
    
    constructor {layerInterface} {
        my initDefaults_SourceCollisionHelper
        next $layerInterface
        my initFields_SourceCollisionHelper
    }
    

    method isCollidable {layerInterface} {
        if {[expr {[my jget sourceLayerInterface] ne $layerInterface}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.game.collision.SourceCollisionHelper} ::SourceCollisionHelper

namespace eval ::SourceCollisionHelper {
}


