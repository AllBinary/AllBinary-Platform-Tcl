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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CompoundAnimationInterfaceFactory}

if {[info object isa class ::CompoundRotationAnimationInterfaceFactory]} {
    oo::define ::CompoundRotationAnimationInterfaceFactory superclass ::CompoundAnimationInterfaceFactory
} else {
oo::class create ::CompoundRotationAnimationInterfaceFactory {
    superclass ::CompoundAnimationInterfaceFactory
}
}

oo::define ::CompoundRotationAnimationInterfaceFactory {
    method initDefaults_CompoundRotationAnimationInterfaceFactory {} {
    }
    method initFields_CompoundRotationAnimationInterfaceFactory {} {
        return
    }
    
    constructor {basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory} {
        my initDefaults_CompoundRotationAnimationInterfaceFactory
        next $basicAnimationInterfaceFactoryInterfaceArray $animationBehaviorFactory
        my initFields_CompoundRotationAnimationInterfaceFactory
        if {[expr {$animationBehaviorFactory eq [::AnimationBehaviorFactory::getInstance]}]} {
            ::ForcedLogUtil::log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" [self]
        }
    }
    

    method createArray {size} {
        return [jarray $size {} {ClassOrInterfaceType}]
    }
    

    method createAnimation {animationInterfaceArray} {
        return [::CompoundRotationAnimation new $animationInterfaceArray [[my jget animationBehaviorFactory] getOrCreateInstance]]
    }
}
jregisterclass {org.allbinary.animation.compound.CompoundRotationAnimationInterfaceFactory} ::CompoundRotationAnimationInterfaceFactory

namespace eval ::CompoundRotationAnimationInterfaceFactory {
}


