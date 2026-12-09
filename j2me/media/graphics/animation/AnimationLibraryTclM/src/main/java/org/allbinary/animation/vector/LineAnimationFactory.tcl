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
# package org.allbinary.animation.vector

if {[info object isa class ::LineAnimationFactory]} {
    oo::define ::LineAnimationFactory superclass ::JObject
} else {
oo::class create ::LineAnimationFactory {
    superclass ::JObject
}
}

oo::define ::LineAnimationFactory {
    method initDefaults_LineAnimationFactory {} {
        my jset basicColor {}
    }
    method initFields_LineAnimationFactory {} {
        
        return
    }
    
    constructor {basicColor} {
        my initDefaults_LineAnimationFactory
        next
        my initFields_LineAnimationFactory
        my jset basicColor $basicColor
    }
    

    method getInstance {instanceId} {
        return [::LineAnimation new [my jget basicColor]]
    }
    

    method setInitialScale {scaleProperties} {
    }
}
jregisterclass {org.allbinary.animation.vector.LineAnimationFactory} ::LineAnimationFactory {::AnimationInterfaceFactoryInterface}

namespace eval ::LineAnimationFactory {
}


