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

if {[info object isa class ::CollidableHelperFactory]} {
    oo::define ::CollidableHelperFactory superclass ::JObject
} else {
oo::class create ::CollidableHelperFactory {
    superclass ::JObject
}
}

oo::define ::CollidableHelperFactory {
    method initDefaults_CollidableHelperFactory {} {
    }
    method initFields_CollidableHelperFactory {} {
        return
    }

    constructor {} {
        my initDefaults_CollidableHelperFactory
        next
        my initFields_CollidableHelperFactory
    }
    
}
jregisterclass {org.allbinary.game.collision.CollidableHelperFactory} ::CollidableHelperFactory

namespace eval ::CollidableHelperFactory {
    proc getInstance {} {
        if {[[::Features::getInstance] isFeature [[::GameFeatureFactory::getInstance] jget COLLISIONS_WITH_SOURCE]]} {
            return [::CollisionHelper new [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]]
        } else {
            return [::SourceCollisionHelper new [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]]
        }
    }
}


