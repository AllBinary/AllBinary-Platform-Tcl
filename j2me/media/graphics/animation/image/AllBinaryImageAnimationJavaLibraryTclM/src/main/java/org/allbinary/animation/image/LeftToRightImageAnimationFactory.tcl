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

if {[info object isa class ::LeftToRightImageAnimationFactory]} {
    oo::define ::LeftToRightImageAnimationFactory superclass ::BaseImageAnimationFactory
} else {
oo::class create ::LeftToRightImageAnimationFactory {
    superclass ::BaseImageAnimationFactory
}
}

oo::define ::LeftToRightImageAnimationFactory {
    method initDefaults_LeftToRightImageAnimationFactory {} {
    }
    method initFields_LeftToRightImageAnimationFactory {} {
        return
    }
    
    constructor {image sequenceArray dx dy animationBehaviorFactory} {
        my initDefaults_LeftToRightImageAnimationFactory
        next $image $sequenceArray [$image getWidth] [$image getHeight] $dx $dy $animationBehaviorFactory
        my initFields_LeftToRightImageAnimationFactory
    }
    

    method getInstance {instanceId} {
        set scaledImage [[my jget animationFactoryImageScaleUtil] createImage [my getImage] [[my jget animationFactoryInitializationVisitor] jget width] [[my jget animationFactoryInitializationVisitor] jget height] [[my jget scaleProperties] jget scaleWidth] [[my jget scaleProperties] jget scaleHeight]]
        if {[expr {[expr {[[my jget animationFactoryInitializationVisitor] jget dx] != 0}] || [expr {[[my jget animationFactoryInitializationVisitor] jget dy] != 0}]}]} {
            [my jget animationFactoryImageScaleUtil] processAdjust [self]
            return [::AdjustedLeftToRightImageAnimation new $scaledImage [my getSequenceArray] [[my jget animationFactoryInitializationVisitor] jget dx] [[my jget animationFactoryInitializationVisitor] jget dy] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        } else {
            return [::LeftToRightImageAnimation new $scaledImage [my getSequenceArray] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        }
    }
}
jregisterclass {org.allbinary.animation.image.LeftToRightImageAnimationFactory} ::LeftToRightImageAnimationFactory

namespace eval ::LeftToRightImageAnimationFactory {
}


