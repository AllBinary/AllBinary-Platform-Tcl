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
# package org.allbinary.animation.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SingletonAnimationInterfaceFactory}

if {[info object isa class ::ImageArraySingletonAnimationInterfaceFactory]} {
    oo::define ::ImageArraySingletonAnimationInterfaceFactory superclass ::SingletonAnimationInterfaceFactory
} else {
oo::class create ::ImageArraySingletonAnimationInterfaceFactory {
    superclass ::SingletonAnimationInterfaceFactory
}
}

oo::define ::ImageArraySingletonAnimationInterfaceFactory {
    method initDefaults_ImageArraySingletonAnimationInterfaceFactory {} {
    }
    method initFields_ImageArraySingletonAnimationInterfaceFactory {} {
        return
    }
    
    constructor {imageArray} {
        my initDefaults_ImageArraySingletonAnimationInterfaceFactory
        next [::ImageArrayAnimation new $imageArray [::AnimationBehavior::getInstance]]
        my initFields_ImageArraySingletonAnimationInterfaceFactory
    }
}
jregisterclass {org.allbinary.animation.image.ImageArraySingletonAnimationInterfaceFactory} ::ImageArraySingletonAnimationInterfaceFactory

namespace eval ::ImageArraySingletonAnimationInterfaceFactory {
}


