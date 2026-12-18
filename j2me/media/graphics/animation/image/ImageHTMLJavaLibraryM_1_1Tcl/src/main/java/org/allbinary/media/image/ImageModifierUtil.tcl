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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Callback}

if {[info object isa class ::ImageModifierUtil]} {
    oo::define ::ImageModifierUtil superclass ::JObject
} else {
oo::class create ::ImageModifierUtil {
    superclass ::JObject
}
}

oo::define ::ImageModifierUtil {
    method initDefaults_ImageModifierUtil {} {
        my variable logUtil commonStrings resourceCallbackStrings alphaArray
        set logUtil {}
        set commonStrings {}
        set resourceCallbackStrings {}
        set alphaArray {}
    }
    method initFields_ImageModifierUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset resourceCallbackStrings [::ResourceCallbackStrings::getInstance]
        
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
        set canvas [$canvasImage canvas]
        $canvas clear
        $canvas setAlpha $alpha
        $canvas drawImage $originalPlaynImage 0 0
    }
    

    method setAlpha3 {image alpha} {
        set alphaF $alpha
        set alphaFloat [expr {$alphaF / 255.0}]
        set htmlImage $image
        set canvasImage [$htmlImage getImage]
        set canvas [$canvasImage canvas]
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
                set callback [::ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 new $image $imageArray $index $image3 [self]]
                $image3 addCallback $callback
            }
        } else {
            [my jget logUtil] putF [string cat [$resourceCallbackStrings jget NULL] [jstr [$image isMutable]]] [self] [$resourceCallbackStrings jget HANDLE_IMAGE]
        }
    }
    

    method copy {imageArray index image image3} {
        my variable resourceCallbackStrings
        try {
            set image2 [::Image::createImage [$image3 width] [$image3 height]]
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

if {[info object isa class ::ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1]} {
    oo::define ::ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 superclass ::Callback
} else {
oo::class create ::ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 {
    superclass ::Callback
}
}

oo::define ::ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 {
    method initDefaults_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 {} {
        my variable image imageArray index image3 jouter
        set image {}
        set imageArray {}
        set index 0
        set image3 {}
        set jouter {}
    }
    method initFields_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 {} {
            
            
            
            
            
        return
    }
        
    constructor {image imageArray index image3 jouter} {
        my initDefaults_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1
            next
            my jset image $image
            my jset imageArray $imageArray
            my jset index $index
            my jset image3 $image3
            my jset jouter $jouter
        }
        

        method onSuccess {resource} {
        my variable image jouter
            set logUtil [::LogUtil::getInstance]
            $logUtil putF [string cat [[$jouter jget resourceCallbackStrings] jget DONE] [$image getName]] [self] [[$jouter jget resourceCallbackStrings] jget HANDLE_IMAGE]
            $jouter copy [my jget imageArray] [my jget index] $image [my jget image3]
        }
        

        method onFailure {e} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            $logUtil putF [jstr [[[[::StringMaker new] append [[$jouter jget commonStrings] jget EXCEPTION_LABEL]] append [[$jouter jget resourceCallbackStrings] jget ERROR]] append [[my jget image] getName]]] [self] [[$jouter jget resourceCallbackStrings] jget HANDLE_IMAGE]
        }
}
jregisterclass {org.allbinary.media.image.ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1} ::ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1

namespace eval ::ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 {
}


