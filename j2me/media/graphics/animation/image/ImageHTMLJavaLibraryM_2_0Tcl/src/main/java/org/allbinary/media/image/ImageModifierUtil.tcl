# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image

if {[info object isa class ::ImageModifierUtil]} {
    oo::define ::ImageModifierUtil superclass ::JObject
} else {
oo::class create ::ImageModifierUtil {
    superclass ::JObject
}
}

oo::define ::ImageModifierUtil {
    method initDefaults_ImageModifierUtil {} {
        my variable logUtil commonStrings resourceCallbackStrings playnUtil alphaArray
        set logUtil {}
        set commonStrings {}
        set resourceCallbackStrings {}
        set playnUtil {}
        set alphaArray {}
    }
    method initFields_ImageModifierUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset resourceCallbackStrings [::ResourceCallbackStrings::getInstance]
        my jset playnUtil [::HTMLPlaynUtil::getInstance]
        
        return
    }

    constructor {} {
        my initDefaults_ImageModifierUtil
        next
        my initFields_ImageModifierUtil
    }
    
    

    method setColor {unusedOriginalImage image imageIndex basicColor} {
    }
    

    method changeColor {unusedOriginalImage image imageIndex basicColor} {
    }
    

    method setAlpha {originalImage image imageIndex alpha} {
        set alphaF [expr {double($alpha)}]
        set alphaFloat [expr {$alphaF / 255.0}]
        my setAlphaF $originalImage $image $imageIndex $alphaFloat
    }
    

    method setAlphaF {originalImage image imageIndex alpha} {
        my variable alphaArray
        if {[$alphaArray get $imageIndex]} {
            $alphaArray set $imageIndex false
            my setAlpha2 $originalImage $image $imageIndex $alpha
        }
    }
    

    method setAlpha2 {originalImage image imageIndex alpha} {
        set htmlImage $image
        set canvasImage [$htmlImage getImage]
        set originalPlaynImage [$originalImage getImage]
        set canvas [[my jget playnUtil] getCanvas $canvasImage]
        $canvas clear
        $canvas setAlpha $alpha
        $canvas draw $originalPlaynImage 0 0
    }
    

    method setAlpha3 {image alpha} {
        set alphaF $alpha
        set alphaFloat [expr {$alphaF / 255.0}]
        set htmlImage $image
        set canvasImage [$htmlImage getImage]
        set canvas [[my jget playnUtil] getCanvas $canvasImage]
        $canvas setAlpha $alphaFloat
    }
    

    method getImageArray {originalImageArray} {
        set size [$originalImageArray length]
        my jset alphaArray [jarray $size false {BOOLEAN}]
        set imageArray [jarray $size {} {ClassOrInterfaceType}]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $imageArray set $index [$originalImageArray get $index]
            my handleImage $imageArray $index [$originalImageArray get $index]
        }
        return $imageArray
    }
    

    method handleImage {imageArray index image} {
        my variable resourceCallbackStrings
        set image3 [$image getImage]
        if {[expr {$image3 ne {}}]} {
            if {[expr {[expr {[$image3 isReady] || [expr {[expr {[$image3 width] + [$image3 height]}] <= 0}]}] || [expr {[$image getName] eq [$resourceCallbackStrings jget FROM_DATA]}]}]} {
                my copy $imageArray $index $image $image3
            } else {
                set callback [::ImageModifierUtil_ImageCopyCallback new [self] [self] $imageArray $index $image $image3]
                $image3 addCallback $callback
            }
        } else {
            [my jget logUtil] putF [string cat [$resourceCallbackStrings jget NULL] [jstr [$image isMutable]]] [self] [$resourceCallbackStrings jget HANDLE_IMAGE]
        }
    }
    

    method copy {imageArray index image image3} {
        my variable resourceCallbackStrings
        try {
            set image2 [::Image::createImageWH [jint [$image3 width]] [jint [$image3 height]]]
            set graphics [$image2 getGraphics]
            $graphics drawImage $image 0 0 [::Anchor::staticGet_TOP_LEFT]
            $imageArray set $index $image2
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] putF [string cat [[my jget commonStrings] jget EXCEPTION_LABEL] [$resourceCallbackStrings jget DONE]] [self] [$resourceCallbackStrings jget HANDLE_IMAGE]
        }
    }
    

    method reset {} {
        my variable alphaArray
        set size [$alphaArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $alphaArray set $index true
        }
    }
}
jregisterclass {org.allbinary.media.image.ImageModifierUtil} ::ImageModifierUtil

namespace eval ::ImageModifierUtil {
    proc getInstanceOrCreate {} {
        return [::ImageModifierUtil new]
    }
}

if {[info object isa class ::ImageModifierUtil_ImageCopyCallback]} {
    oo::define ::ImageModifierUtil_ImageCopyCallback superclass ::JObject
} else {
oo::class create ::ImageModifierUtil_ImageCopyCallback {
    superclass ::JObject
}
}

oo::define ::ImageModifierUtil_ImageCopyCallback {
    method initDefaults_ImageModifierUtil_ImageCopyCallback {} {
        my variable jouter imageModifierUtil imageArray index image image3
        set jouter {}
        set imageModifierUtil {}
        set imageArray {}
        set index 0
        set image {}
        set image3 {}
    }
    method initFields_ImageModifierUtil_ImageCopyCallback {} {
            
            
            
            
            
            
        return
    }
        
    constructor {jouter imageModifierUtil imageArray index image image3} {
        my initDefaults_ImageModifierUtil_ImageCopyCallback
        next
            my jset jouter $jouter
            my jset imageModifierUtil $imageModifierUtil
            my jset imageArray $imageArray
            my jset index $index
            my jset image $image
            my jset image3 $image3
        }
        

        method onSuccess {resource} {
        my variable imageModifierUtil image
            set logUtil [::LogUtil::getInstance]
            set resourceCallbackStrings [$imageModifierUtil jget resourceCallbackStrings]
            $logUtil putF [string cat [$resourceCallbackStrings jget DONE] [$image getName]] [self] [$resourceCallbackStrings jget HANDLE_IMAGE]
            $imageModifierUtil copy [my jget imageArray] [my jget index] $image [my jget image3]
        }
        

        method onFailure {e} {
        my variable imageModifierUtil
            set logUtil [::LogUtil::getInstance]
            set resourceCallbackStrings [$imageModifierUtil jget resourceCallbackStrings]
            $logUtil put [jstr [[[[::StringMaker new] append [[$imageModifierUtil jget commonStrings] jget EXCEPTION_LABEL]] append [$resourceCallbackStrings jget ERROR]] append [[my jget image] getName]]] [self] [$resourceCallbackStrings jget HANDLE_IMAGE] $e
        }
}
jregisterclass {org.allbinary.media.image.ImageModifierUtil_ImageCopyCallback} ::ImageModifierUtil_ImageCopyCallback {::Callback}

namespace eval ::ImageModifierUtil_ImageCopyCallback {
    proc staticGet_PTR_SIGNATURE {} {::Callback::staticGet_PTR_SIGNATURE}
    proc staticGet_SIGNATURE_0 {} {::Callback::staticGet_SIGNATURE_0}
    proc staticGet_SIGNATURE_1 {} {::Callback::staticGet_SIGNATURE_1}
    proc staticGet_SIGNATURE_2 {} {::Callback::staticGet_SIGNATURE_2}
    proc staticGet_SIGNATURE_3 {} {::Callback::staticGet_SIGNATURE_3}
    proc staticGet_SIGNATURE_4 {} {::Callback::staticGet_SIGNATURE_4}
    proc staticGet_SIGNATURE_N {} {::Callback::staticGet_SIGNATURE_N}
}


