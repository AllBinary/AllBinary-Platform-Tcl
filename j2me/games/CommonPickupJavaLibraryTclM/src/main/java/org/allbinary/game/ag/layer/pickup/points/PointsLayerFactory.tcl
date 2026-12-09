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
# package org.allbinary.game.ag.layer.pickup.points

if {[info object isa class ::PointsLayerFactory]} {
    oo::define ::PointsLayerFactory superclass ::JObject
} else {
oo::class create ::PointsLayerFactory {
    superclass ::JObject
}
}

oo::define ::PointsLayerFactory {
    method initDefaults_PointsLayerFactory {} {
        my jset points 0
    }
    method initFields_PointsLayerFactory {} {
        
        return
    }
    
    constructor {points} {
        my initDefaults_PointsLayerFactory
        next
        my initFields_PointsLayerFactory
        my jset points $points
    }
    

    method getInstance {} {
        return [::PointsLayer new [my jget points]]
    }
}
jregisterclass {org.allbinary.game.ag.layer.pickup.points.PointsLayerFactory} ::PointsLayerFactory {::AllBinaryLayerFactoryInterface}

namespace eval ::PointsLayerFactory {
}


