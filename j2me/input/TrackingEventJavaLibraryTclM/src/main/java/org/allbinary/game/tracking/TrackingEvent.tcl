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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::TrackingEvent]} {
    oo::define ::TrackingEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::TrackingEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::TrackingEvent {
    method initDefaults_TrackingEvent {} {
        my variable layerInterface
        set layerInterface {}
    }
    method initFields_TrackingEvent {} {
        my jset layerInterface [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]
        return
    }
    
    constructor {allBinaryLayerInterface} {
        my initDefaults_TrackingEvent
        next $allBinaryLayerInterface
        my initFields_TrackingEvent
        if {[expr {$allBinaryLayerInterface ne [::TrackingEventHandler::getInstance]}]} {
            my setLayerInterface $allBinaryLayerInterface
        }
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args anyType
        my setSource $anyType
            return
        }
        return [next {*}$args]
    }
    

    method getLayerInterface {} {
        return [my jget layerInterface]
    }
    

    method setLayerInterface {layerInterface} {
        my jset layerInterface $layerInterface
    }
    

    method setLayerInterfaceForCircularStaticPool {layerInterface} {
        my jset layerInterface $layerInterface
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "TrackingEvent: \n"
        $stringBuffer append "LayerInterface: "
        $stringBuffer append [jstr [my jget layerInterface]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.game.tracking.TrackingEvent} ::TrackingEvent

namespace eval ::TrackingEvent {
}


