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

if {[info object isa class ::ReverseVelocityBoundsVisitor]} {
    oo::define ::ReverseVelocityBoundsVisitor superclass ::JObject
} else {
oo::class create ::ReverseVelocityBoundsVisitor {
    superclass ::JObject
}
}

oo::define ::ReverseVelocityBoundsVisitor {
    method initDefaults_ReverseVelocityBoundsVisitor {} {
        my variable logUtil velocityInterface layerInterface
        set logUtil {}
        set velocityInterface {}
        set layerInterface {}
    }
    method initFields_ReverseVelocityBoundsVisitor {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {layerInterface} {
        my initDefaults_ReverseVelocityBoundsVisitor
        next
        my initFields_ReverseVelocityBoundsVisitor
        my jset layerInterface $layerInterface
        set velocityInterfaceCompositeInterface $layerInterface
        my jset velocityInterface [$velocityInterfaceCompositeInterface getVelocityProperties]
    }
    

    method getX {} {
        return [[my jget layerInterface] getXP]
    }
    

    method getY {} {
        return [[my jget layerInterface] getYP]
    }
    

    method minX {} {
        my variable velocityInterface
        if {[expr {[[$velocityInterface getVelocityXBasicDecimalP] getUnscaled] < 0}]} {
            [$velocityInterface getVelocityXBasicDecimalP] multiplyint [expr {-1}]
        }
    }
    

    method maxX {} {
        my variable velocityInterface
        if {[expr {[[$velocityInterface getVelocityXBasicDecimalP] getUnscaled] > 0}]} {
            [$velocityInterface getVelocityXBasicDecimalP] multiplyint [expr {-1}]
        }
    }
    

    method minY {} {
        my variable velocityInterface
        if {[expr {[[$velocityInterface getVelocityYBasicDecimalP] getUnscaled] < 0}]} {
            [$velocityInterface getVelocityYBasicDecimalP] multiplyint [expr {-1}]
        }
    }
    

    method maxY {} {
        my variable velocityInterface
        if {[expr {[[$velocityInterface getVelocityYBasicDecimalP] getUnscaled] > 0}]} {
            [$velocityInterface getVelocityYBasicDecimalP] multiplyint [expr {-1}]
        }
    }
}
jregisterclass {org.allbinary.game.ag.ai.ReverseVelocityBoundsVisitor} ::ReverseVelocityBoundsVisitor {::BoundsVisitorInterface}

namespace eval ::ReverseVelocityBoundsVisitor {
}


