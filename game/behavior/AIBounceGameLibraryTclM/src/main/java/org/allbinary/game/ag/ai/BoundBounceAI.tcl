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
# package org.allbinary.game.ag.ai
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicAI}

if {[info object isa class ::BoundBounceAI]} {
    oo::define ::BoundBounceAI superclass ::BasicAI
} else {
oo::class create ::BoundBounceAI {
    superclass ::BasicAI
}
}

oo::define ::BoundBounceAI {
    method initDefaults_BoundBounceAI {} {
        my variable currentRelativeAngle layerBounds boundsVisitorInterface
        set currentRelativeAngle 0
        set layerBounds {}
        set boundsVisitorInterface {}
    }
    method initFields_BoundBounceAI {} {
        my jset currentRelativeAngle 0
        
        
        return
    }
    
    constructor {ownerLayerInterface gameInput layerBounds boundsVisitorInterface} {
        my initDefaults_BoundBounceAI
        next $ownerLayerInterface $gameInput
        my initFields_BoundBounceAI
        my jset layerBounds $layerBounds
        my jset boundsVisitorInterface $boundsVisitorInterface
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        set rectange [[my jget layerBounds] getRectangleP]
        $graphics drawRect [[$rectange getPoint] getX] [[$rectange getPoint] getY] [$rectange getWidth] [$rectange getHeight]
            return
        }
        return [next {*}$args]
    }
    

    method processAI {allBinaryLayerManager} {
        [my jget layerBounds] visit [my jget boundsVisitorInterface]
    }
}
jregisterclass {org.allbinary.game.ag.ai.BoundBounceAI} ::BoundBounceAI

namespace eval ::BoundBounceAI {
}


