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
# package org.allbinary.game.ag.layer.pickup.life
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryLayerCircularPool}

if {[info object isa class ::LifeLayerCircularStaticPool]} {
    oo::define ::LifeLayerCircularStaticPool superclass ::AllBinaryLayerCircularPool
} else {
oo::class create ::LifeLayerCircularStaticPool {
    superclass ::AllBinaryLayerCircularPool
}
}

oo::define ::LifeLayerCircularStaticPool {
    method initDefaults_LifeLayerCircularStaticPool {} {
    }
    method initFields_LifeLayerCircularStaticPool {} {
        return
    }
    
    constructor {allbinaryLayerFactoryInterface total} {
        my initDefaults_LifeLayerCircularStaticPool
        next
        my initFields_LifeLayerCircularStaticPool
        my [jsupermethod [self class] initAllBinaryLayerCircularPool] $allbinaryLayerFactoryInterface $total
    }
    

    method visit {sourceLayerInterface} {
        set lifeLayer [my getNextInstance]
        set lifeInterfaceCompositeInterface $sourceLayerInterface
        set lifeInterface [$lifeInterfaceCompositeInterface getLifeInterface]
        $lifeLayer visit $lifeInterface
    }
}
jregisterclass {org.allbinary.game.ag.layer.pickup.life.LifeLayerCircularStaticPool} ::LifeLayerCircularStaticPool

namespace eval ::LifeLayerCircularStaticPool {
}


