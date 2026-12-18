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
# package org.allbinary.media.image

if {[info object isa class ::ImageCopyUtil]} {
    oo::define ::ImageCopyUtil superclass ::JObject
} else {
oo::class create ::ImageCopyUtil {
    superclass ::JObject
}
}

oo::define ::ImageCopyUtil {
    method initDefaults_ImageCopyUtil {} {
        my variable logUtil commonStrings gameFeatureFactory features openGLFeatureFactory openGLUtil openGLESImageExclusionUtil NO_COPY UNABLE INFORMATION LEADERBOARD
        set logUtil {}
        set commonStrings {}
        set gameFeatureFactory {}
        set features {}
        set openGLFeatureFactory {}
        set openGLUtil {}
        set openGLESImageExclusionUtil {}
        set NO_COPY {}
        set UNABLE {}
        set INFORMATION {}
        set LEADERBOARD {}
    }
    method initFields_ImageCopyUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset gameFeatureFactory [::GameFeatureFactory::getInstance]
        my jset features [::Features::getInstance]
        my jset openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
        my jset openGLUtil [::OpenGLUtil::getInstance]
        my jset openGLESImageExclusionUtil [::OpenGLESImageExclusionUtil::getInstance]
        my jset NO_COPY "SWT should not copy images after initial loading as the alpha is not honored"
        my jset UNABLE "Unable to scale image without dimensions"
        my jset INFORMATION "about_"
        my jset LEADERBOARD "leaderboard"
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageCopyUtil
        next
        my initFields_ImageCopyUtil
    }
    

    method createImageForRotation {originalImage} {
        if {[[my jget features] isFeature [[my jget openGLFeatureFactory] jget OPENGL]]} {
            set image $originalImage
            set image [::SwtOpenGLESImageBridge::addImage [my jget openGLUtil] $image]
            return $image
        } else {
            return [my createImage $originalImage]
        }
    }
    

    method createImage {originalImage} {
        my variable features
        if {[expr {![$features isFeature [[my jget gameFeatureFactory] jget POST_IMAGE_LOADING_MODIFICATION]]}]} {
            [my jget logUtil] putF [my jget NO_COPY] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            return $originalImage
        }
        set originalImage2 $originalImage
        if {[$features isFeature [[my jget openGLFeatureFactory] jget OPENGL]]} {
            if {[expr {[$originalImage getType] >= [::OpenGLESImage::staticGet_TYPE]}]} {
                set openGLESImage [::SwtOpenGLESImageBridge::getOpenGLESImage $originalImage]
                set originalImage2 [::SwtOpenGLESImageBridge::getBitmapImage $openGLESImage]
            }
        }
        set image {}
        if {[$originalImage2 isMutable]} {
            set originalMutableImage $originalImage2
            set image [::SwtMutableImage new [::SwtDeviceComponent::createImage [[$originalMutableImage jget image] getImageData]]]
        } else {
            set originalImmutableImage $originalImage2
            set image [::SwtMutableImage new [::SwtDeviceComponent::createImage [[$originalImmutableImage jget image] getImageData]]]
        }
        set image [::SwtOpenGLESImageBridge::addImage [my jget openGLUtil] $image]
        return $image
    }
    

    method createImageWH {originalImage width height mutable} {
        my variable logUtil commonStrings features
        set originalImage2 $originalImage
        if {[expr {![$features isFeature [[my jget gameFeatureFactory] jget POST_IMAGE_LOADING_MODIFICATION]]}]} {
            $logUtil putF [my jget NO_COPY] [self] [$commonStrings jget CONSTRUCTOR]
            return $originalImage
        }
        if {[$features isFeature [[my jget openGLFeatureFactory] jget OPENGL]]} {
            if {[::SwtOpenGLESImageBridge::isCustomScaling [my jget openGLESImageExclusionUtil] $originalImage]} {
                return [my createImage2 $originalImage $width $height $mutable]
            }
            if {[expr {[$originalImage getType] >= [::OpenGLESImage::staticGet_TYPE]}]} {
                set openGLESImage [::SwtOpenGLESImageBridge::getOpenGLESImage $originalImage]
                set originalImage2 [::SwtOpenGLESImageBridge::getBitmapImage $openGLESImage]
            }
        }
        set image {}
        if {[expr {[$originalImage2 isMutable] && $mutable}]} {
            set originalMutableImage $originalImage2
            if {[expr {[$originalMutableImage getImage] ne {}}]} {
                set imageData2 [[$originalMutableImage jget image] getImageData]
                set imageData [$imageData2 scaledTo $width $height]
                set image [::SwtMutableImage new [::SwtDeviceComponent::createImage $imageData]]
            } else {
                set image [::SwtMutableImage new [$originalMutableImage getName] [::PostLoadSwtMutableImageProcessor new $originalMutableImage]]
            }
        } else {
            set originalImmutableImage $originalImage2
            if {[expr {[$originalImmutableImage getImage] ne {}}]} {
                set imageData2 [[$originalImmutableImage jget image] getImageData]
                if {[expr {[expr {$width > 0}] && [expr {$height > 0}]}]} {
                    set imageData [$imageData2 scaledTo $width $height]
                    set image [::SwtImmutableImage new [$originalImage getName] [::SwtDeviceComponent::createImage $imageData]]
                } else {
                    $logUtil putF [my jget UNABLE] [self] [$commonStrings jget CONSTRUCTOR]
                    set image [::SwtImmutableImage new [$originalImmutableImage getName] [::PostLoadSwtImmutableImageProcessor new $originalImmutableImage]]
                }
            } else {
                set image [::SwtImmutableImage new [$originalImmutableImage getName] [::PostLoadSwtImmutableImageProcessor new $originalImmutableImage]]
            }
        }
        set image [::SwtOpenGLESImageBridge::addImage [my jget openGLUtil] $image]
        return $image
    }
    

    method createImage2 {originalImage width height mutable} {
        my variable features openGLUtil LEADERBOARD
        set originalImage2 $originalImage
        if {[expr {![$features isFeature [[my jget gameFeatureFactory] jget POST_IMAGE_LOADING_MODIFICATION]]}]} {
            [my jget logUtil] putF [my jget NO_COPY] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            return $originalImage
        }
        set image {}
        if {[$features isFeature [[my jget openGLFeatureFactory] jget OPENGL]]} {
            set displayInfoSingleton [::DisplayInfoSingleton::getInstance]
            if {[expr {[$originalImage getType] >= [::OpenGLESImage::staticGet_TYPE]}]} {
                set openGLESImage [::SwtOpenGLESImageBridge::getOpenGLESImage $originalImage]
                set openGLESImageProperties [$openGLESImage jget openGLESImageProperties]
                set openGLWidth [[$openGLESImage jget openGLBitmap] getWidth]
                set openGLHeight [[$openGLESImage jget openGLBitmap] getHeight]
                $openGLESImageProperties jset scaleX2 [expr {[expr {double($width)}] / [expr {double($openGLWidth)}]}]
                $openGLESImageProperties jset scaleX [$openGLESImageProperties jget scaleX2]
                $openGLESImageProperties jset scaleY2 [expr {[expr {double($height)}] / [expr {double($openGLHeight)}]}]
                $openGLESImageProperties jset scaleY [$openGLESImageProperties jget scaleY2]
                $openGLESImageProperties jset scaleX [expr {[$openGLESImageProperties jget scaleX] * 0.75}]
                $openGLESImageProperties jset scaleY [expr {[$openGLESImageProperties jget scaleY] * 0.75}]
                if {[expr {[jrem [$originalImage getHeight] 2] != 0}]} {
                    $openGLESImageProperties jset scaleX2 [expr {[$openGLESImageProperties jget scaleX2] + [expr {1.0 / [expr {double($openGLWidth)}]}]}]
                    $openGLESImageProperties jset scaleY2 [expr {[$openGLESImageProperties jget scaleY2] + [expr {1.0 / [expr {double($openGLHeight)}]}]}]
                }
                set image [::SwtOpenGLESImageBridge::asImage $openGLESImage]
            } else {
                set image $originalImage
                set openGLESImage [::SwtOpenGLESImageBridge::getOpenGLESImage [::SwtOpenGLESImageBridge::addImage $openGLUtil $image]]
                set openGLESImageProperties [$openGLESImage jget openGLESImageProperties]
                $openGLESImageProperties jset scaleX2 [expr {[expr {double($width)}] / [expr {double([$openGLESImage getWidth])}]}]
                $openGLESImageProperties jset scaleX [$openGLESImageProperties jget scaleX2]
                $openGLESImageProperties jset scaleY2 [expr {[expr {double($height)}] / [expr {double([$openGLESImage getHeight])}]}]
                $openGLESImageProperties jset scaleY [$openGLESImageProperties jget scaleY2]
                if {[[$image getName] startsWith [my jget INFORMATION]]} {
                    $openGLESImage jset openGLESImageTranslate [::OpenGLESDeviceImageTranslate new]
                    set openGLESDeviceImageTranslate [$openGLESImage jget openGLESImageTranslate]
                    $openGLESDeviceImageTranslate jset translateX [expr {[expr {[expr {double([$displayInfoSingleton getLastWidth])}] / 1.4}] / [$openGLESImageProperties jget scaleX]}]
                    $openGLESDeviceImageTranslate jset translateY [expr {[expr {double([jdiv [$displayInfoSingleton getLastHeight] 4])}] / [$openGLESImageProperties jget scaleY]}]
                    $openGLESImageProperties jset scaleX [expr {[$openGLESImageProperties jget scaleX] * 0.25}]
                    $openGLESImageProperties jset scaleY [expr {[$openGLESImageProperties jget scaleY] * 0.25}]
                } else {
                    $openGLESImageProperties jset scaleX [expr {[$openGLESImageProperties jget scaleX] * 0.75}]
                    $openGLESImageProperties jset scaleY [expr {[$openGLESImageProperties jget scaleY] * 0.75}]
                    if {[[$image getName] startsWith $LEADERBOARD]} {
                        $openGLESImage jset openGLESImageTranslate [::OpenGLESDeviceImageTranslate new]
                        set openGLESDeviceImageTranslate [$openGLESImage jget openGLESImageTranslate]
                        $openGLESDeviceImageTranslate jset translateX [expr {[expr {double([jdiv [expr {-[$displayInfoSingleton getLastWidth]}] 40])}] / [$openGLESImageProperties jget scaleX]}]
                    }
                    if {[[$image getName] startsWith $LEADERBOARD]} {
                    } else {
                        $openGLESImageProperties jset scaleX 1.0
                        $openGLESImageProperties jset scaleY 1.0
                    }
                }
                set image [::SwtOpenGLESImageBridge::asImage $openGLESImage]
            }
        } else {
            if {[expr {[$originalImage2 isMutable] && $mutable}]} {
                set originalMutableImage $originalImage2
                if {[expr {[$originalMutableImage getImage] ne {}}]} {
                    set imageData2 [[$originalMutableImage jget image] getImageData]
                    set imageData [$imageData2 scaledTo $width $height]
                    set image [::SwtMutableImage new [::SwtDeviceComponent::createImage $imageData]]
                } else {
                    set image [::SwtMutableImage new [$originalMutableImage getName] [::PostLoadSwtMutableImageProcessor new $originalMutableImage]]
                }
            } else {
                set originalImmutableImage $originalImage2
                if {[expr {[$originalImmutableImage getImage] ne {}}]} {
                    set imageData2 [[$originalImmutableImage jget image] getImageData]
                    set imageData [$imageData2 scaledTo $width $height]
                    set image [::SwtImmutableImage new [$originalImage getName] [::SwtDeviceComponent::createImage $imageData]]
                } else {
                    set image [::SwtImmutableImage new [$originalImmutableImage getName] [::PostLoadSwtImmutableImageProcessor new $originalImmutableImage]]
                }
            }
            set image [::SwtOpenGLESImageBridge::addImage $openGLUtil $image]
        }
        return $image
    }
    

    method createImageScale {originalImage canvasScale resize} {
        if {[expr {![[my jget features] isFeature [[my jget gameFeatureFactory] jget POST_IMAGE_LOADING_MODIFICATION]]}]} {
            [my jget logUtil] putF [my jget NO_COPY] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            return $originalImage
        }
        set newWidth [jint [jd2i [expr {[expr {double([$originalImage getWidth])}] * $canvasScale}]]]
        set newHeight [jint [jd2i [expr {[expr {double([$originalImage getHeight])}] * $canvasScale}]]]
        if {$resize} {
            if {[expr {$newWidth < $newHeight}]} {
                set newWidth $newHeight
            }
            if {[expr {$newHeight < $newWidth}]} {
                set newHeight $newWidth
            }
        }
        set image [my createImageWH $originalImage $newWidth $newHeight true]
        if {[$image isMutable]} {
            set originalImageData [[$originalImage getImage] getImageData]
            set mutableImage2 $image
            set halfWidthDelta [jdiv [jint [expr {$newWidth - [$originalImage getWidth]}]] 2]
            set halfHeightDelta [jdiv [jint [expr {$newHeight - [$originalImage getHeight]}]] 2]
            set originalPixelArray [jarray [jint [expr {[$originalImage getWidth] * [$originalImage getHeight]}]] 0 {INT}]
            set newPixelArray [jarray [jint [expr {[$image getWidth] * [$image getHeight]}]] 0 {INT}]
            set width [$originalImage getWidth]
            set height [$originalImage getHeight]
            for {set i 0} {[expr {$i < $height}]} {jpostincr i 1} {
                $originalImageData getPixels 0 $i $width $originalPixelArray [jint [expr {$i * $width}]]
            }
            for {set index $halfWidthDelta} {[expr {$index < $width}]} {jpostincr index 1} {
                for {set index2 $halfHeightDelta} {[expr {$index2 < $height}]} {jpostincr index2 1} {
                    $newPixelArray set [jint [expr {$index + [jint [expr {$index2 * $width}]]}]] [$originalPixelArray get [jint [expr {[jint [expr {$index - $halfWidthDelta}]] + [jint [expr {[jint [expr {$index2 - $halfHeightDelta}]] * $width}]]}]]]
                }
            }
            [[$mutableImage2 getImage] getImageData] setPixels 0 0 [$image getWidth] $newPixelArray 0
            return $image
        } else {
            set originalImmutableImage $image
            set originalImageData [[$originalImage getImage] getImageData]
            set halfWidthDelta [jdiv [jint [expr {$newWidth - [$originalImage getWidth]}]] 2]
            set halfHeightDelta [jdiv [jint [expr {$newHeight - [$originalImage getHeight]}]] 2]
            set originalPixelArray [jarray [jint [expr {[$originalImage getWidth] * [$originalImage getHeight]}]] 0 {INT}]
            set newPixelArray [jarray [jint [expr {[$image getWidth] * [$image getHeight]}]] 0 {INT}]
            set width [$originalImage getWidth]
            set height [$originalImage getHeight]
            for {set i 0} {[expr {$i < $height}]} {jpostincr i 1} {
                $originalImageData getPixels 0 $i $width $originalPixelArray [jint [expr {$i * $width}]]
            }
            for {set index $halfWidthDelta} {[expr {$index < $width}]} {jpostincr index 1} {
                for {set index2 $halfHeightDelta} {[expr {$index2 < $height}]} {jpostincr index2 1} {
                    $newPixelArray set [jint [expr {$index + [jint [expr {$index2 * $width}]]}]] [$originalPixelArray get [jint [expr {[jint [expr {$index - $halfWidthDelta}]] + [jint [expr {[jint [expr {$index2 - $halfHeightDelta}]] * $width}]]}]]]
                }
            }
            [[$originalImmutableImage getImage] getImageData] setPixels 0 0 [$image getWidth] $newPixelArray 0
            return $image
        }
    }
}
jregisterclass {org.allbinary.media.image.ImageCopyUtil} ::ImageCopyUtil

namespace eval ::ImageCopyUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageCopyUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ImageCopyUtil::staticGet_instance]
    }
}


