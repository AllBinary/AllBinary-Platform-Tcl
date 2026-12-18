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
# package org.allbinary.media.image.comparison

if {[info object isa class ::ChangedPixelsUtil]} {
    oo::define ::ChangedPixelsUtil superclass ::JObject
} else {
oo::class create ::ChangedPixelsUtil {
    superclass ::JObject
}
}

oo::define ::ChangedPixelsUtil {
    method initDefaults_ChangedPixelsUtil {} {
    }
    method initFields_ChangedPixelsUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.media.image.comparison.ChangedPixelsUtil} ::ChangedPixelsUtil

namespace eval ::ChangedPixelsUtil {
    variable START_XValue {}
    variable START_XSet 0
    proc staticGet_START_X {} {
        variable START_XValue
        variable START_XSet
        if {!$START_XSet} {
            set START_XSet 1
            set START_XValue 0
        }
        return $START_XValue
    }
    proc staticSet_START_X {value} {
        variable START_XValue
        variable START_XSet
        set START_XSet 1
        set START_XValue $value
    }
    variable START_YValue {}
    variable START_YSet 0
    proc staticGet_START_Y {} {
        variable START_YValue
        variable START_YSet
        if {!$START_YSet} {
            set START_YSet 1
            set START_YValue 0
        }
        return $START_YValue
    }
    proc staticSet_START_Y {value} {
        variable START_YValue
        variable START_YSet
        set START_YSet 1
        set START_YValue $value
    }
    variable OFFSETValue {}
    variable OFFSETSet 0
    proc staticGet_OFFSET {} {
        variable OFFSETValue
        variable OFFSETSet
        if {!$OFFSETSet} {
            set OFFSETSet 1
            set OFFSETValue 0
        }
        return $OFFSETValue
    }
    proc staticSet_OFFSET {value} {
        variable OFFSETValue
        variable OFFSETSet
        set OFFSETSet 1
        set OFFSETValue $value
    }
    variable SCAN_SIZEValue {}
    variable SCAN_SIZESet 0
    proc staticGet_SCAN_SIZE {} {
        variable SCAN_SIZEValue
        variable SCAN_SIZESet
        if {!$SCAN_SIZESet} {
            set SCAN_SIZESet 1
            set SCAN_SIZEValue 0
        }
        return $SCAN_SIZEValue
    }
    proc staticSet_SCAN_SIZE {value} {
        variable SCAN_SIZEValue
        variable SCAN_SIZESet
        set SCAN_SIZESet 1
        set SCAN_SIZEValue $value
    }
    variable CLEAR_INT_ARRAYValue {}
    variable CLEAR_INT_ARRAYSet 0
    proc staticGet_CLEAR_INT_ARRAY {} {
        variable CLEAR_INT_ARRAYValue
        variable CLEAR_INT_ARRAYSet
        if {!$CLEAR_INT_ARRAYSet} {
            set CLEAR_INT_ARRAYSet 1
            set CLEAR_INT_ARRAYValue [jarray [jint [expr {1800 * 1600}]] 0 {INT}]
        }
        return $CLEAR_INT_ARRAYValue
    }
    proc staticSet_CLEAR_INT_ARRAY {value} {
        variable CLEAR_INT_ARRAYValue
        variable CLEAR_INT_ARRAYSet
        set CLEAR_INT_ARRAYSet 1
        set CLEAR_INT_ARRAYValue $value
    }
    proc generateBufferedImageChacheables {imageComparisonInfo} {
        set bufferedImageCacheables {}
        set originalBufferedImage [[$imageComparisonInfo getBufferedImages] get 0]
        set bufferedImageCacheables [jarray 2 {} {ClassOrInterfaceType}]
        set bufferedImageInfo [::BufferedImageInfoFactory::getInstance [$imageComparisonInfo jget imageWidth] [$imageComparisonInfo jget imageHeight] [$originalBufferedImage getType]]
        set poolInterface [::BufferedImagePoolSingleton::getInstance]
        for {set index 0} {[expr {$index < [$bufferedImageCacheables length]}]} {jpostincr index 1} {
            set bufferedImageCacheable [$poolInterface remove $bufferedImageInfo]
            $bufferedImageCacheables set $index $bufferedImageCacheable
            [[$bufferedImageCacheables get $index] getBufferedImage] setRGB [::ChangedPixelsUtil::staticGet_START_X] [::ChangedPixelsUtil::staticGet_START_Y] [$bufferedImageInfo getWidth] [$bufferedImageInfo getHeight] [::ChangedPixelsUtil::staticGet_CLEAR_INT_ARRAY] [::ChangedPixelsUtil::staticGet_OFFSET] [::ChangedPixelsUtil::staticGet_SCAN_SIZE]
        }
        set vector [$imageComparisonInfo getNonMatchingPixelVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set pixelDelta [$vector get $index]
            if {[expr {[$pixelDelta getColorDelta] eq {}}]} {
                puts [jstr "ColorDelta"]
                ::System::exit 0
            }
            [[$bufferedImageCacheables get 0] getBufferedImage] setRGB [[$pixelDelta getPoint] getX] [[$pixelDelta getPoint] getY] [[$pixelDelta getColorDelta] getRgb1]
            [[$bufferedImageCacheables get 1] getBufferedImage] setRGB [[$pixelDelta getPoint] getX] [[$pixelDelta getPoint] getY] [[$pixelDelta getColorDelta] getRgb2]
        }
        return $bufferedImageCacheables
    }
}


