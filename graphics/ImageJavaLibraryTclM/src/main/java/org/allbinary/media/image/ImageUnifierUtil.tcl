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

if {[info object isa class ::ImageUnifierUtil]} {
    oo::define ::ImageUnifierUtil superclass ::JObject
} else {
oo::class create ::ImageUnifierUtil {
    superclass ::JObject
}
}

oo::define ::ImageUnifierUtil {
    method initDefaults_ImageUnifierUtil {} {
        my variable logUtil imageUtil
        set logUtil {}
        set imageUtil {}
    }
    method initFields_ImageUnifierUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset imageUtil [::ImageUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ImageUnifierUtil
        next
        my initFields_ImageUnifierUtil
    }
    

    method getDefaultConfiguration {} {
        set ge [::GraphicsEnvironment::getLocalGraphicsEnvironment]
        set gd [$ge getDefaultScreenDevice]
        return [$gd getDefaultConfiguration]
    }
    

    method getImage {bufferedImageArray imageUnifierProperties} {
        my variable logUtil
        set newBufferedImage [[my jget imageUtil] create [$imageUnifierProperties getWidth] [$imageUnifierProperties getHeight]]
        set commonLabels [::CommonLabels::getInstance]
        $logUtil putF [string cat [string cat [string cat [string cat "Setting Image - " [$commonLabels jget WIDTH_LABEL]] [jstr [$newBufferedImage getWidth]]] [$commonLabels jget HEIGHT_LABEL]] [jstr [$newBufferedImage getHeight]]] [self] "getImage"
        set g [$newBufferedImage createGraphics]
        set columnIndex 0
        set rowIndex 0
        for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
            set x [jint [expr {[junbox [[$imageUnifierProperties getImageUnifierCell] getWidth] intValue] * [jpostincr columnIndex 1]}]]
            set y [jint [expr {[junbox [[$imageUnifierProperties getImageUnifierCell] getHeight] intValue] * $rowIndex}]]
            $logUtil putF [string cat [string cat [string cat [string cat [string cat "Adding Image: " [jstr $index]] " x: "] [jstr $x]] " y: "] [jstr $y]] [self] "getImage"
            $g drawImage [$bufferedImageArray get $index] $x $y [junbox [[$imageUnifierProperties getImageUnifierCell] getWidth] intValue] [junbox [[$imageUnifierProperties getImageUnifierCell] getHeight] intValue] {}
            set totalColumnsMinusOne [jint [expr {[junbox [$imageUnifierProperties getColumns] intValue] - 1}]]
            if {[expr {$columnIndex > $totalColumnsMinusOne}]} {
                jpostincr rowIndex 1
                set columnIndex 0
            }
        }
        $g dispose
        return $newBufferedImage
    }
}
jregisterclass {org.allbinary.media.image.ImageUnifierUtil} ::ImageUnifierUtil

namespace eval ::ImageUnifierUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageUnifierUtil new]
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
        return [::ImageUnifierUtil::staticGet_instance]
    }
}


