# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::RTSLayerEvent]} {
    oo::define ::RTSLayerEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::RTSLayerEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::RTSLayerEvent {
    method initDefaults_RTSLayerEvent {} {
        my variable rtsLayer
        set rtsLayer {}
    }
    method initFields_RTSLayerEvent {} {
        my jset rtsLayer [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        return
    }
    
    constructor {rtsLayer} {
        my initDefaults_RTSLayerEvent
        next $rtsLayer
        my initFields_RTSLayerEvent
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "RTSLayerEvent: \n"
        $stringBuffer append "RTSLayer: "
        $stringBuffer append [jstr [my getRtsLayer]]
        return [jstr $stringBuffer]
    }
    

    method getRtsLayer {} {
        return [my jget rtsLayer]
    }
    

    method setRtsLayer {rtsLayer} {
        my jset rtsLayer $rtsLayer
    }
}
jregisterclass {org.allbinary.game.layer.RTSLayerEvent} ::RTSLayerEvent

namespace eval ::RTSLayerEvent {
}


