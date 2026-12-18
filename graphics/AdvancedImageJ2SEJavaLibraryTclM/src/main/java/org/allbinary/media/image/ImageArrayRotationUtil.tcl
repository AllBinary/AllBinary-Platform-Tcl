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

if {[info object isa class ::ImageArrayRotationUtil]} {
    oo::define ::ImageArrayRotationUtil superclass ::JObject
} else {
oo::class create ::ImageArrayRotationUtil {
    superclass ::JObject
}
}

oo::define ::ImageArrayRotationUtil {
    method initDefaults_ImageArrayRotationUtil {} {
        my variable logUtil commonStrings TOTAL_ANGLE
        set logUtil {}
        set commonStrings {}
        set TOTAL_ANGLE {}
    }
    method initFields_ImageArrayRotationUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset TOTAL_ANGLE "totalAngle: "
        return
    }

    constructor {} {
        my initDefaults_ImageArrayRotationUtil
        next
        my initFields_ImageArrayRotationUtil
    }
    
    

    method process {imageProcessorInput input visitor} {
        my variable commonStrings
        set totalAngle {}
        if {[expr {$input eq [$commonStrings jget UP]}]} {
            set totalAngle [jstr [expr {-90}]]
        } elseif {[expr {$input eq [$commonStrings jget DOWN]}]} {
            set totalAngle [jstr 90]
        } else {
            set totalAngle [jstr $input]
        }
        set generatedBufferedImage {}
        set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
        for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
            [my jget logUtil] putF [string cat [my jget TOTAL_ANGLE] [jstr $totalAngle]] [self] [$commonStrings jget RUN]
            set generatedBufferedImage [[::ImageJ2SERotationUtil::getInstance] getRotatedImage [$bufferedImageArray get $index] [junbox $totalAngle intValue]]
            $visitor visit $generatedBufferedImage $input $index
        }
    }
}
jregisterclass {org.allbinary.media.image.ImageArrayRotationUtil} ::ImageArrayRotationUtil

namespace eval ::ImageArrayRotationUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageArrayRotationUtil new]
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
        return [::ImageArrayRotationUtil::staticGet_instance]
    }
}


