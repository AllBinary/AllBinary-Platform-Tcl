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

if {[info object isa class ::CompoundIndexedAnimationInterfaceFactory]} {
    oo::define ::CompoundIndexedAnimationInterfaceFactory superclass ::CompoundAnimationInterfaceFactory
} else {
oo::class create ::CompoundIndexedAnimationInterfaceFactory {
    superclass ::CompoundAnimationInterfaceFactory
}
}

oo::define ::CompoundIndexedAnimationInterfaceFactory {
    method initDefaults_CompoundIndexedAnimationInterfaceFactory {} {
    }
    method initFields_CompoundIndexedAnimationInterfaceFactory {} {
        return
    }
    
    constructor {basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory} {
        my initDefaults_CompoundIndexedAnimationInterfaceFactory
        next $basicAnimationInterfaceFactoryInterfaceArray $animationBehaviorFactory
        my initFields_CompoundIndexedAnimationInterfaceFactory
    }
    

    method createArray {size} {
        return [jarray $size {} {ClassOrInterfaceType}]
    }
    

    method createAnimation {animationArray} {
        return [::CompoundIndexedAnimation new $animationArray [[my jget animationBehaviorFactory] getOrCreateInstance]]
    }
}
jregisterclass {org.allbinary.animation.compound.CompoundIndexedAnimationInterfaceFactory} ::CompoundIndexedAnimationInterfaceFactory

namespace eval ::CompoundIndexedAnimationInterfaceFactory {
}


