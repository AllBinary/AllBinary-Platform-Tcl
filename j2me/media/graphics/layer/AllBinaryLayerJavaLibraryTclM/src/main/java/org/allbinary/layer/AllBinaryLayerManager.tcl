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
# package org.allbinary.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerManager}

if {[info object isa class ::AllBinaryLayerManager]} {
    oo::define ::AllBinaryLayerManager superclass ::LayerManager
} else {
oo::class create ::AllBinaryLayerManager {
    superclass ::LayerManager
}
}

oo::define ::AllBinaryLayerManager {
    method initDefaults_AllBinaryLayerManager {} {
        my variable layerManagerEventHandler createLayerManagerEvent deleteLayerManagerEvent basicLayerProcessorArray
        set layerManagerEventHandler {}
        set createLayerManagerEvent {}
        set deleteLayerManagerEvent {}
        set basicLayerProcessorArray {}
    }
    method initFields_AllBinaryLayerManager {} {
        my jset layerManagerEventHandler [::LayerManagerEventHandler::getInstance]
        my jset createLayerManagerEvent [::LayerManagerEvent new [self] [[my jget layerManagerEventHandler] jget CREATE]]
        my jset deleteLayerManagerEvent [::LayerManagerEvent new [self] [[my jget layerManagerEventHandler] jget DELETE]]
        my jset basicLayerProcessorArray [jarray 0 {} {ClassOrInterfaceType}]
        return
    }
    
    constructor {} {
        my initDefaults_AllBinaryLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_AllBinaryLayerManager
    }
    

    method getLayerProcessorArray {} {
        return [my jget basicLayerProcessorArray]
    }
    

    method setLayerProcessorArray {layerProcessorArray} {
        my jset basicLayerProcessorArray $layerProcessorArray
    }
    

    method log {} {
        my variable basicLayerProcessorArray
        set size [$basicLayerProcessorArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set layerProcessorInterface [$basicLayerProcessorArray get $index]
        }
    }
    

    method append {layerInterface} {
        if {[expr {![my contains $layerInterface]}]} {
            my appendProcessors $layerInterface
            my [jsupermethod [self class] append] $layerInterface
        }
    }
    

    method appendAt {layerInterface index} {
        if {[expr {![my contains $layerInterface]}]} {
            my appendProcessors $layerInterface
            my [jsupermethod [self class] appendAt] $layerInterface $index
        }
    }
    

    method appendProcessors {layerInterface} {
        my variable createLayerManagerEvent basicLayerProcessorArray
        $createLayerManagerEvent setLayerInterface $layerInterface
        [my jget layerManagerEventHandler] fireEvent $createLayerManagerEvent
        set layerProcessorInterface {}
        for {set index [$basicLayerProcessorArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set layerProcessorInterface [$basicLayerProcessorArray get $index]
            if {[$layerProcessorInterface isProcessorLayer $layerInterface]} {
                [$layerProcessorInterface getLayerManager] append $layerInterface
            }
        }
    }
    

    method remove {layerInterface} {
        my variable deleteLayerManagerEvent basicLayerProcessorArray
        $deleteLayerManagerEvent setLayerInterface $layerInterface
        [my jget layerManagerEventHandler] fireDeleteEvent $deleteLayerManagerEvent
        set layerProcessorInterface {}
        for {set index [$basicLayerProcessorArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set layerProcessorInterface [$basicLayerProcessorArray get $index]
            [$layerProcessorInterface getLayerManager] remove $layerInterface
        }
        my [jsupermethod [self class] remove] $layerInterface
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        my variable basicLayerProcessorArray
        set layerProcessorInterface {}
        set size [$basicLayerProcessorArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set layerProcessorInterface [$basicLayerProcessorArray get $index]
            $layerProcessorInterface process [self]
        }
            return
        }
        return [next {*}$args]
    }
    

    method cleanup {} {
        my variable basicLayerProcessorArray
        set layerProcessorInterface {}
        set size [$basicLayerProcessorArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set layerProcessorInterface [$basicLayerProcessorArray get $index]
            [$layerProcessorInterface getLayerManager] cleanup
        }
        my [jsupermethod [self class] cleanup]
    }
}
jregisterclass {org.allbinary.layer.AllBinaryLayerManager} ::AllBinaryLayerManager

namespace eval ::AllBinaryLayerManager {
}


