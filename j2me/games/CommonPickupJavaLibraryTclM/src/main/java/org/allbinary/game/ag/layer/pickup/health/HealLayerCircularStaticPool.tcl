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
# package org.allbinary.game.ag.layer.pickup.health
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryLayerCircularPool}

if {[info object isa class ::HealLayerCircularStaticPool]} {
    oo::define ::HealLayerCircularStaticPool superclass ::AllBinaryLayerCircularPool
} else {
oo::class create ::HealLayerCircularStaticPool {
    superclass ::AllBinaryLayerCircularPool
}
}

oo::define ::HealLayerCircularStaticPool {
    method initDefaults_HealLayerCircularStaticPool {} {
    }
    method initFields_HealLayerCircularStaticPool {} {
        return
    }
    
    constructor {allbinaryLayerFactoryInterface total} {
        my initDefaults_HealLayerCircularStaticPool
        next
        my initFields_HealLayerCircularStaticPool
        my [jsupermethod [self class] initAllBinaryLayerCircularPool] $allbinaryLayerFactoryInterface $total
    }
    

    method visit {sourceLayerInterface} {
        set healLayer [my getNextInstance]
        set healthInterfaceCompositeInterface $sourceLayerInterface
        set healthInterface [$healthInterfaceCompositeInterface getHealthInterface]
        $healLayer visit $healthInterface
    }
}
jregisterclass {org.allbinary.game.ag.layer.pickup.health.HealLayerCircularStaticPool} ::HealLayerCircularStaticPool

namespace eval ::HealLayerCircularStaticPool {
}


