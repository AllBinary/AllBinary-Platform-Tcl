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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseImageAnimationFactory}

if {[info object isa class ::AllBinaryScreenRelationalImageAnimationInterfaceFactory]} {
    oo::define ::AllBinaryScreenRelationalImageAnimationInterfaceFactory superclass ::BaseImageAnimationFactory
} else {
oo::class create ::AllBinaryScreenRelationalImageAnimationInterfaceFactory {
    superclass ::BaseImageAnimationFactory
}
}

oo::define ::AllBinaryScreenRelationalImageAnimationInterfaceFactory {
    method initDefaults_AllBinaryScreenRelationalImageAnimationInterfaceFactory {} {
        my variable lastImage
        set lastImage {}
    }
    method initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory {} {
        my jset lastImage [::NullImage::staticGet_NULL_IMAGE]
        return
    }
    
    constructor {image animationBehaviorFactory} {
        my initDefaults_AllBinaryScreenRelationalImageAnimationInterfaceFactory
        next $image [::PrimitiveIntUtil::getArrayInstance] 0 0 0 0 $animationBehaviorFactory
        my initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory
        if {[expr {[my jget lastImage] ne [::NullImage::staticGet_NULL_IMAGE]}]} {
            set androidImageInterface [my jget lastImage]
            [$androidImageInterface getBitmap] recycle
        }
        set scale [[::ScreenRelationalUtil::getInstance] getScaleImage $image]
        my jset lastImage [[::ImageScaleUtil::getInstance] createImage [::GameFeatureImageCacheFactory::getInstance] [my getImage] $scale $scale false]
    }
    

    method getInstance {instanceId} {
        return [::ImageAnimation new [my jget lastImage] [[my jget animationBehaviorFactory] getOrCreateInstance]]
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryScreenRelationalImageAnimationInterfaceFactory} ::AllBinaryScreenRelationalImageAnimationInterfaceFactory

namespace eval ::AllBinaryScreenRelationalImageAnimationInterfaceFactory {
}


