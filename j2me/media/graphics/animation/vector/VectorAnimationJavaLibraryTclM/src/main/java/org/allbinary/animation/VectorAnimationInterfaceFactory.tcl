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
# package org.allbinary.animation

if {[info object isa class ::VectorAnimationInterfaceFactory]} {
    oo::define ::VectorAnimationInterfaceFactory superclass ::JObject
} else {
oo::class create ::VectorAnimationInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::VectorAnimationInterfaceFactory {
    method initDefaults_VectorAnimationInterfaceFactory {} {
        my variable currentPoints basicColor animationBehaviorFactory
        set currentPoints {}
        set basicColor {}
        set animationBehaviorFactory {}
    }
    method initFields_VectorAnimationInterfaceFactory {} {
        
        my jset basicColor [[::BasicColorFactory::getInstance] jget WHITE]
        
        return
    }
    
    constructor {currentPoints basicColor animationBehaviorFactory} {
        my initDefaults_VectorAnimationInterfaceFactory
        next
        my initFields_VectorAnimationInterfaceFactory
        my jset currentPoints $currentPoints
        my setBasicColorP $basicColor
        my jset animationBehaviorFactory $animationBehaviorFactory
    }
    

    method getInstance {instanceId} {
        return [::VectorAnimation new [my jget currentPoints] [my getBasicColorP] [[my jget animationBehaviorFactory] getOrCreateInstance]]
    }
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    

    method setInitialScale {scaleProperties} {
    }
}
jregisterclass {org.allbinary.animation.VectorAnimationInterfaceFactory} ::VectorAnimationInterfaceFactory {::AnimationInterfaceFactoryInterface}

namespace eval ::VectorAnimationInterfaceFactory {
}


