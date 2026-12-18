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

if {[info object isa class ::BaseImageAnimationFactory]} {
    oo::define ::BaseImageAnimationFactory superclass ::JObject
} else {
oo::class create ::BaseImageAnimationFactory {
    superclass ::JObject
}
}

oo::define ::BaseImageAnimationFactory {
    method initDefaults_BaseImageAnimationFactory {} {
        my variable animationFactoryImageScaleUtil image animationBehaviorFactory sequenceArray animationFactoryInitializationVisitor scaleProperties
        set animationFactoryImageScaleUtil {}
        set image {}
        set animationBehaviorFactory {}
        set sequenceArray {}
        set animationFactoryInitializationVisitor {}
        set scaleProperties {}
    }
    method initFields_BaseImageAnimationFactory {} {
        my jset animationFactoryImageScaleUtil [::AnimationFactoryImageScaleUtil::getInstance]
        
        
        
        
        my jset scaleProperties [::ScaleProperties::staticGet_instance]
        return
    }
    
    
    constructor {image sequenceArray width height dx dy animationBehaviorFactory} {
        my initDefaults_BaseImageAnimationFactory
        next
        my initFields_BaseImageAnimationFactory
        my jset animationFactoryInitializationVisitor [::AnimationFactoryInitializationVisitor new]
        my jset image $image
        [my jget animationFactoryInitializationVisitor] jset width $width
        [my jget animationFactoryInitializationVisitor] jset height $height
        my jset animationBehaviorFactory $animationBehaviorFactory
        my jset sequenceArray $sequenceArray
        [my jget animationFactoryInitializationVisitor] jset dx $dx
        [my jget animationFactoryInitializationVisitor] jset dy $dy
    }
    

    method getInstance {instanceId} {
        return [[::NullAnimationFactory::getFactoryInstance] getInstance $instanceId]
    }
    

    method getImage {} {
        return [my jget image]
    }
    

    method getSequenceArray {} {
        return [my jget sequenceArray]
    }
    

    method setInitialScale {scaleProperties} {
        my variable animationFactoryInitializationVisitor
        my jset scaleProperties $scaleProperties
        if {[[my jget scaleProperties] jget shouldScale]} {
            [my jget scaleProperties] jset scaleWidth [jint [jd2i [expr {[expr {double([$animationFactoryInitializationVisitor jget width])}] * [[my jget scaleProperties] jget scaleX]}]]]
            [my jget scaleProperties] jset scaleHeight [jint [jd2i [expr {[expr {double([$animationFactoryInitializationVisitor jget height])}] * [[my jget scaleProperties] jget scaleY]}]]]
        } else {
        }
    }
    

    method getAnimationFactoryInitializationVisitorP {} {
        return [my jget animationFactoryInitializationVisitor]
    }
    

    method getScalePropertiesP {} {
        return [my jget scaleProperties]
    }
    

    method toString {} {
        set commonSeps [::CommonSeps::getInstance]
        set commonLabels [::CommonLabels::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my [jsupermethod [self class] toString]]
        $stringBuffer append [$commonLabels jget HEIGHT_LABEL]
        $stringBuffer appendint [[my jget image] getHeight]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [jstr [my jget animationFactoryInitializationVisitor]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.animation.image.BaseImageAnimationFactory} ::BaseImageAnimationFactory {::AnimationInterfaceFactoryInterface}

namespace eval ::BaseImageAnimationFactory {
    proc createFactoryBase {image sequenceArray width height animationBehaviorFactory} {
        return [::BaseImageAnimationFactory new $image $sequenceArray $width $height 0 0 $animationBehaviorFactory]
    }
}


