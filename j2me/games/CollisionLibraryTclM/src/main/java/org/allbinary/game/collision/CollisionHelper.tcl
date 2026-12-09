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

if {[info object isa class ::CollisionHelper]} {
    oo::define ::CollisionHelper superclass ::JObject
} else {
oo::class create ::CollisionHelper {
    superclass ::JObject
}
}

oo::define ::CollisionHelper {
    method initDefaults_CollisionHelper {} {
        my jset sourceLayerInterface {}
    }
    method initFields_CollisionHelper {} {
        
        return
    }
    
    constructor {sourceLayerInterface} {
        my initDefaults_CollisionHelper
        next
        my initFields_CollisionHelper
        my jset sourceLayerInterface $sourceLayerInterface
    }
    

    method isCollidable {layerInterface} {
        return true
    }
    

    method getOwnerLayerInterface {} {
        return [my jget sourceLayerInterface]
    }
    

    method setOwnerLayerInterface {sourceLayerInterface} {
        my jset sourceLayerInterface $sourceLayerInterface
    }
}
jregisterclass {org.allbinary.game.collision.CollisionHelper} ::CollisionHelper

namespace eval ::CollisionHelper {
}


