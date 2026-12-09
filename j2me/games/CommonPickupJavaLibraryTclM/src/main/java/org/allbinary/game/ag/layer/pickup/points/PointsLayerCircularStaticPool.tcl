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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryLayerCircularPool}

if {[info object isa class ::PointsLayerCircularStaticPool]} {
    oo::define ::PointsLayerCircularStaticPool superclass ::AllBinaryLayerCircularPool
} else {
oo::class create ::PointsLayerCircularStaticPool {
    superclass ::AllBinaryLayerCircularPool
}
}

oo::define ::PointsLayerCircularStaticPool {
    method initDefaults_PointsLayerCircularStaticPool {} {
    }
    method initFields_PointsLayerCircularStaticPool {} {
        return
    }
    
    constructor {allbinaryLayerFactoryInterface total} {
        my initDefaults_PointsLayerCircularStaticPool
        next
        my initFields_PointsLayerCircularStaticPool
        my [jsupermethod [self class] initAllBinaryLayerCircularPool] $allbinaryLayerFactoryInterface $total
    }
    

    method visit {sourceLayerInterface} {
        set pointsLayer [my getNextInstance]
        set scoreableInterface $sourceLayerInterface
        $pointsLayer visit $scoreableInterface
    }
}
jregisterclass {org.allbinary.game.ag.layer.pickup.points.PointsLayerCircularStaticPool} ::PointsLayerCircularStaticPool

namespace eval ::PointsLayerCircularStaticPool {
}


