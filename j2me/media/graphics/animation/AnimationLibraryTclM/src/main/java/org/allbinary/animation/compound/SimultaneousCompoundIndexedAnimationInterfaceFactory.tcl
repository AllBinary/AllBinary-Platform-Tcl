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

if {[info object isa class ::SimultaneousCompoundIndexedAnimationInterfaceFactory]} {
    oo::define ::SimultaneousCompoundIndexedAnimationInterfaceFactory superclass ::CompoundAnimationInterfaceFactory
} else {
oo::class create ::SimultaneousCompoundIndexedAnimationInterfaceFactory {
    superclass ::CompoundAnimationInterfaceFactory
}
}

oo::define ::SimultaneousCompoundIndexedAnimationInterfaceFactory {
    method initDefaults_SimultaneousCompoundIndexedAnimationInterfaceFactory {} {
    }
    method initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory {} {
        return
    }
    
    constructor {basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory} {
        my initDefaults_SimultaneousCompoundIndexedAnimationInterfaceFactory
        next $basicAnimationInterfaceFactoryInterfaceArray $animationBehaviorFactory
        my initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory
    }
    

    method createArray {size} {
        return [jarray $size {} {ClassOrInterfaceType}]
    }
    

    method createAnimation {animationArray} {
        return [::SimultaneousCompoundIndexedAnimation new $animationArray [[my jget animationBehaviorFactory] getOrCreateInstance]]
    }
}
jregisterclass {org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory} ::SimultaneousCompoundIndexedAnimationInterfaceFactory

namespace eval ::SimultaneousCompoundIndexedAnimationInterfaceFactory {
}


