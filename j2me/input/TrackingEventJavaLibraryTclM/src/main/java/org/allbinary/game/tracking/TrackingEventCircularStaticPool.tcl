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
# package org.allbinary.game.tracking

if {[info object isa class ::TrackingEventCircularStaticPool]} {
    oo::define ::TrackingEventCircularStaticPool superclass ::JObject
} else {
oo::class create ::TrackingEventCircularStaticPool {
    superclass ::JObject
}
}

oo::define ::TrackingEventCircularStaticPool {
    method initDefaults_TrackingEventCircularStaticPool {} {
        my variable EVENT_POOL
        set EVENT_POOL {}
    }
    method initFields_TrackingEventCircularStaticPool {} {
        my jset EVENT_POOL [::AllBinaryEventCircularPool new 20]
        return
    }

    constructor {} {
        my initDefaults_TrackingEventCircularStaticPool
        next
        my initFields_TrackingEventCircularStaticPool
    }
    
    

    method init {} {
        [my jget EVENT_POOL] initAllBinaryEventCircularPool [::TrackingEventFactory new]
    }
    

    method getNextInstance {layerInterface} {
        set trackingEvent [[my jget EVENT_POOL] getNextInstance]
        $trackingEvent setLayerInterfaceForCircularStaticPool $layerInterface
        return $trackingEvent
    }
}
jregisterclass {org.allbinary.game.tracking.TrackingEventCircularStaticPool} ::TrackingEventCircularStaticPool

namespace eval ::TrackingEventCircularStaticPool {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TrackingEventCircularStaticPool new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TrackingEventCircularStaticPool::staticGet_instance]
    }
}


