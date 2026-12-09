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

if {[info object isa class ::AutoCompoundRotationAnimationInterfaceFactory]} {
    oo::define ::AutoCompoundRotationAnimationInterfaceFactory superclass ::CompoundAnimationInterfaceFactory
} else {
oo::class create ::AutoCompoundRotationAnimationInterfaceFactory {
    superclass ::CompoundAnimationInterfaceFactory
}
}

oo::define ::AutoCompoundRotationAnimationInterfaceFactory {
    method initDefaults_AutoCompoundRotationAnimationInterfaceFactory {} {
    }
    method initFields_AutoCompoundRotationAnimationInterfaceFactory {} {
        return
    }
    
    constructor {basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory} {
        my initDefaults_AutoCompoundRotationAnimationInterfaceFactory
        next $basicAnimationInterfaceFactoryInterfaceArray $animationBehaviorFactory
        my initFields_AutoCompoundRotationAnimationInterfaceFactory
    }
    

    method createArray {size} {
        return [jarray $size {} {ClassOrInterfaceType}]
    }
    

    method createAnimation {animationInterfaceArray} {
        return [::AutoCompoundRotationAnimation new $animationInterfaceArray [[my jget animationBehaviorFactory] getOrCreateInstance]]
    }
}
jregisterclass {org.allbinary.animation.compound.AutoCompoundRotationAnimationInterfaceFactory} ::AutoCompoundRotationAnimationInterfaceFactory

namespace eval ::AutoCompoundRotationAnimationInterfaceFactory {
}


