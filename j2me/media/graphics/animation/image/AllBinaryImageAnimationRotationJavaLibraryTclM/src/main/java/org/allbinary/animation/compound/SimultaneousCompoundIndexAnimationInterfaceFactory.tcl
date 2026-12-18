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
# package org.allbinary.animation.compound

if {[info object isa class ::SimultaneousCompoundIndexAnimationInterfaceFactory]} {
    oo::define ::SimultaneousCompoundIndexAnimationInterfaceFactory superclass ::JObject
} else {
oo::class create ::SimultaneousCompoundIndexAnimationInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::SimultaneousCompoundIndexAnimationInterfaceFactory {
    method initDefaults_SimultaneousCompoundIndexAnimationInterfaceFactory {} {
        my variable basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory
        set basicAnimationInterfaceFactoryInterfaceArray {}
        set animationBehaviorFactory {}
    }
    method initFields_SimultaneousCompoundIndexAnimationInterfaceFactory {} {
        
        
        return
    }
    
    constructor {basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory} {
        my initDefaults_SimultaneousCompoundIndexAnimationInterfaceFactory
        next
        my jset basicAnimationInterfaceFactoryInterfaceArray $basicAnimationInterfaceFactoryInterfaceArray
        my jset animationBehaviorFactory $animationBehaviorFactory
    }
    

    method getInstance {instanceId} {
        my variable basicAnimationInterfaceFactoryInterfaceArray
        set size [$basicAnimationInterfaceFactoryInterfaceArray length]
        set animationInterfaceArray [jarray $size {} {ClassOrInterfaceType}]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $animationInterfaceArray set $index [[$basicAnimationInterfaceFactoryInterfaceArray get $index] getInstance $instanceId]
        }
        return [my getOrCreate $animationInterfaceArray]
    }
    

    method getOrCreate {animationInterfaceArray} {
        return [::SimultaneousCompoundIndexAnimation new $animationInterfaceArray [[my jget animationBehaviorFactory] getOrCreateInstance]]
    }
    

    method getBasicAnimationInterfaceFactoryInterfaceArray {} {
        return [my jget basicAnimationInterfaceFactoryInterfaceArray]
    }
    

    method setInitialScale {scaleProperties} {
    }
}
jregisterclass {org.allbinary.animation.compound.SimultaneousCompoundIndexAnimationInterfaceFactory} ::SimultaneousCompoundIndexAnimationInterfaceFactory {::AnimationInterfaceFactoryInterface}

namespace eval ::SimultaneousCompoundIndexAnimationInterfaceFactory {
}


