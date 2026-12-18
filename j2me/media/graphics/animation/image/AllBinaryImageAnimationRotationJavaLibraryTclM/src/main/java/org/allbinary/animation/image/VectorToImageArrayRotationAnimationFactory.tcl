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

if {[info object isa class ::VectorToImageArrayRotationAnimationFactory]} {
    oo::define ::VectorToImageArrayRotationAnimationFactory superclass ::BaseImageAnimationFactory
} else {
oo::class create ::VectorToImageArrayRotationAnimationFactory {
    superclass ::BaseImageAnimationFactory
}
}

oo::define ::VectorToImageArrayRotationAnimationFactory {
    method initDefaults_VectorToImageArrayRotationAnimationFactory {} {
        my variable imageArray angleIncrement
        set imageArray {}
        set angleIncrement 0
    }
    method initFields_VectorToImageArrayRotationAnimationFactory {} {
        my jset imageArray [::NullImage::staticGet_NULL_IMAGE_ARRAY]
        
        return
    }
    
    constructor {vectorInfo basicColor animationBehaviorFactory} {
        my initDefaults_VectorToImageArrayRotationAnimationFactory
        next [[::AnimationFrameToImageUtil::getInstance] getInstanceTranslate [$vectorInfo getWidth] [$vectorInfo getHeight] [::VectorAnimation::createVectorAnimation [$vectorInfo getPoints] $basicColor [$animationBehaviorFactory getOrCreateInstance]]] [::PrimitiveIntUtil::getArrayInstance] 0 0 0 0 $animationBehaviorFactory
        my initFields_VectorToImageArrayRotationAnimationFactory
        my init
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        set angleFactory [::AngleFactory::getInstance]
        my jset angleIncrement [jdiv [jint [$angleFactory jget TOTAL_ANGLE]] [[::GameConfigurationCentral::getInstance] getGameControlFidelity]]
        my jset imageArray [[::ImageToRotationImageArrayUtil::getInstance] generate [my getImage] [my getAngleIncrement] [jint [$angleFactory jget TOTAL_ANGLE]]]
            return
        }
        return [next {*}$args]
    }
    

    method getInstance {instanceId} {
        my variable imageArray
        if {[expr {[expr {[[my jget animationFactoryInitializationVisitor] jget dx] != 0}] || [expr {[[my jget animationFactoryInitializationVisitor] jget dy] != 0}]}]} {
            return [::AdjustedImageArrayRotationAnimation new $imageArray [::AngleInfo::getInstance [jshort [my getAngleIncrement]]] [jint [[::AngleFactory::getInstance] jget TOTAL_ANGLE]] [[my jget animationFactoryInitializationVisitor] jget dx] [[my jget animationFactoryInitializationVisitor] jget dy] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        } else {
            return [::AdjustedImageArrayRotationAnimation::createAnimation $imageArray [::AngleInfo::getInstance [jshort [my jget angleIncrement]]] [jint [[::AngleFactory::getInstance] jget TOTAL_ANGLE]] [[my jget animationBehaviorFactory] getOrCreateInstance]]
        }
    }
    

    method getAngleIncrement {} {
        return [my jget angleIncrement]
    }
    

    method setInitialScale {scaleProperties} {
    }
}
jregisterclass {org.allbinary.animation.image.VectorToImageArrayRotationAnimationFactory} ::VectorToImageArrayRotationAnimationFactory

namespace eval ::VectorToImageArrayRotationAnimationFactory {
}


