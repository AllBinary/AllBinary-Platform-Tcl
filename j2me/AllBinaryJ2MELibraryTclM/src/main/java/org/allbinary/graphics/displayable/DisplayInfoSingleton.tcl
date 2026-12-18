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
# package org.allbinary.graphics.displayable

if {[info object isa class ::DisplayInfoSingleton]} {
    oo::define ::DisplayInfoSingleton superclass ::JObject
} else {
oo::class create ::DisplayInfoSingleton {
    superclass ::JObject
}
}

oo::define ::DisplayInfoSingleton {
    method initDefaults_DisplayInfoSingleton {} {
        my variable logUtil commonLabels commonSeps commonStrings ORIENTATION ADJUSTING_FOR_SCALING_IN_PORTRAIT ADJUSTING_FOR_SCALING_IN_LANDSCAPE last lastHalf full top left xOffset yOffset scaleLargestTo WIDTH HEIGHT CUSTOM_WIDTH CUSTOM_HEIGHT scalableListener displayRatio ratio SET_LAST_SIZE_METHOD_NAME FULL_WIDTH FULL_HEIGHT LAST_WIDTH LAST_HEIGHT PORTRAIT LANDSCAPE displayChangeEvent FIRE_METHOD_NAME REASON UPDATE_FROM_ORIENTATION_CHANGE list DISPLAY_INFO FULL LAST LAST_HALF
        set logUtil {}
        set commonLabels {}
        set commonSeps {}
        set commonStrings {}
        set ORIENTATION {}
        set ADJUSTING_FOR_SCALING_IN_PORTRAIT {}
        set ADJUSTING_FOR_SCALING_IN_LANDSCAPE {}
        set last {}
        set lastHalf {}
        set full {}
        set top 0
        set left 0
        set xOffset 0
        set yOffset 0
        set scaleLargestTo 0.0
        set WIDTH 0
        set HEIGHT 0
        set CUSTOM_WIDTH 0
        set CUSTOM_HEIGHT 0
        set scalableListener {}
        set displayRatio 0.0
        set ratio 0.0
        set SET_LAST_SIZE_METHOD_NAME {}
        set FULL_WIDTH {}
        set FULL_HEIGHT {}
        set LAST_WIDTH {}
        set LAST_HEIGHT {}
        set PORTRAIT {}
        set LANDSCAPE {}
        set displayChangeEvent {}
        set FIRE_METHOD_NAME {}
        set REASON {}
        set UPDATE_FROM_ORIENTATION_CHANGE {}
        set list {}
        set DISPLAY_INFO {}
        set FULL {}
        set LAST {}
        set LAST_HALF {}
    }
    method initFields_DisplayInfoSingleton {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonLabels [::CommonLabels::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset ORIENTATION "ORIENTATION"
        my jset ADJUSTING_FOR_SCALING_IN_PORTRAIT "Adjusting for Scaling in portrait display ratio: "
        my jset ADJUSTING_FOR_SCALING_IN_LANDSCAPE "Adjusting for Scaling in landscape display ratio: "
        my jset last [jarray 4 0 {INT}]
        my jset lastHalf [jarray 4 0 {INT}]
        my jset full [jarray 4 0 {INT}]
        
        
        
        
        
        my jset WIDTH 0
        my jset HEIGHT 1
        my jset CUSTOM_WIDTH 2
        my jset CUSTOM_HEIGHT 3
        my jset scalableListener [::BaseScalable new]
        
        my jset ratio 1.0
        my jset SET_LAST_SIZE_METHOD_NAME "setLastSize"
        my jset FULL_WIDTH " FullWidth: "
        my jset FULL_HEIGHT " FullHeight: "
        my jset LAST_WIDTH "LastWidth: "
        my jset LAST_HEIGHT " LastHeight: "
        my jset PORTRAIT "Portrait"
        my jset LANDSCAPE "Landscape"
        my jset displayChangeEvent [::DisplayChangeEvent new [self]]
        my jset FIRE_METHOD_NAME "fire"
        my jset REASON "reason: "
        my jset UPDATE_FROM_ORIENTATION_CHANGE "Updating from Orientation Change "
        my jset list [::BasicArrayListD new]
        my jset DISPLAY_INFO "Display Info: "
        my jset FULL "full"
        my jset LAST "last"
        my jset LAST_HALF "lastHalf"
        return
    }
    
    
    constructor {} {
        my initDefaults_DisplayInfoSingleton
        next
        my initFields_DisplayInfoSingleton
        set size [[my jget last] length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget last] set $index 0
            [my jget lastHalf] set $index 0
            [my jget full] set $index 0
        }
        if {[::AndroidUtil::isAndroid]} {
            my jset scaleLargestTo 640.0
        } else {
            my jset scaleLargestTo 1080.0
        }
    }
    

    method getLastHalf {} {
        return [my jget lastHalf]
    }
    

    method getLast {} {
        return [my jget last]
    }
    

    method getFull {} {
        return [my jget full]
    }
    

    method getScaleLargestTo {} {
        return [my jget scaleLargestTo]
    }
    

    method setScaleLargestTo {scaleLargestTo} {
        my jset scaleLargestTo [expr {double($scaleLargestTo)}]
    }
    

    method setLastSize {aLastWidth aLastHeight reason} {
        my variable full
        if {[expr {[expr {[$full get [my jget WIDTH]] != $aLastWidth}] || [expr {[$full get [my jget HEIGHT]] != $aLastHeight}]}]} {
            my setLastSizeForce $aLastWidth $aLastHeight $reason
        }
    }
    

    method setLastSizeForce {aLastWidth aLastHeight reason} {
        my variable logUtil last lastHalf full xOffset yOffset scaleLargestTo WIDTH HEIGHT scalableListener displayRatio ratio SET_LAST_SIZE_METHOD_NAME
        set stringMaker [::StringMaker new]
        $logUtil putF [jstr [[$stringMaker append [[::CommonLabels::getInstance] jget START_LABEL]] append $reason]] [self] $SET_LAST_SIZE_METHOD_NAME
        set aFullWidth $aLastWidth
        set aFullHeight $aLastHeight
        $stringMaker delete 0 [$stringMaker length]
        $logUtil putF [jstr [[[[[$stringMaker append [my jget FULL_WIDTH]] appendint $aFullWidth] append [my jget FULL_HEIGHT]] appendint $aFullHeight] append [jstr [self]]]] [self] $SET_LAST_SIZE_METHOD_NAME
        set operatingSystemInterface [[::OperatingSystemFactory::getInstance] getOperatingSystemInstance]
        if {[$operatingSystemInterface isOverScan]} {
            set aLastWidth [jdiv [jint [expr {$aLastWidth * [$operatingSystemInterface getOverScanXPercent]}]] 100]
            set aLastHeight [jdiv [jint [expr {$aLastHeight * [$operatingSystemInterface getOverScanYPercent]}]] 100]
        }
        if {[$operatingSystemInterface isScalable]} {
            if {[my isPortraitWH $aLastWidth $aLastHeight]} {
                if {[expr {[expr {double($aLastHeight)}] > $scaleLargestTo}]} {
                    my jset displayRatio [expr {$scaleLargestTo / [expr {double($aLastHeight)}]}]
                    my jset ratio [expr {[expr {double($aLastHeight)}] / $scaleLargestTo}]
                    $stringMaker delete 0 [$stringMaker length]
                    $logUtil putF [jstr [[$stringMaker append [my jget ADJUSTING_FOR_SCALING_IN_PORTRAIT]] appendfloat $displayRatio]] [self] $SET_LAST_SIZE_METHOD_NAME
                    set aLastWidth [jint [jd2i [expr {[expr {double($aLastWidth)}] * $displayRatio}]]]
                    set aLastHeight [jint [jd2i [expr {[expr {double($aLastHeight)}] * $displayRatio}]]]
                    $scalableListener scale $ratio
                } else {
                    my jset ratio 1.0
                    $scalableListener scale $ratio
                }
            } else {
                if {[expr {[expr {double($aLastWidth)}] > $scaleLargestTo}]} {
                    my jset displayRatio [expr {$scaleLargestTo / [expr {double($aLastWidth)}]}]
                    my jset ratio [expr {[expr {double($aLastWidth)}] / $scaleLargestTo}]
                    $stringMaker delete 0 [$stringMaker length]
                    $logUtil putF [jstr [[$stringMaker append [my jget ADJUSTING_FOR_SCALING_IN_LANDSCAPE]] appendfloat $displayRatio]] [self] $SET_LAST_SIZE_METHOD_NAME
                    set aLastWidth [jint [jd2i [expr {[expr {double($aLastWidth)}] * $displayRatio}]]]
                    set aLastHeight [jint [jd2i [expr {[expr {double($aLastHeight)}] * $displayRatio}]]]
                    $scalableListener scale $ratio
                } else {
                    my jset ratio 1.0
                    $scalableListener scale $ratio
                }
            }
        }
        $stringMaker delete 0 [$stringMaker length]
        $logUtil putF [jstr [[[[$stringMaker append [my jget LAST_WIDTH]] appendint $aLastWidth] append [my jget LAST_HEIGHT]] appendint $aLastHeight]] [self] $SET_LAST_SIZE_METHOD_NAME
        my jset xOffset [jint [expr {$aFullWidth - $aLastWidth}]]
        my jset yOffset [jint [expr {$aFullHeight - $aLastHeight}]]
        my jset left [$scalableListener getLeft $xOffset]
        my jset top [$scalableListener getTop $yOffset]
        $full set $WIDTH $aFullWidth
        $full set $HEIGHT $aFullHeight
        $last set $WIDTH $aLastWidth
        $lastHalf set $WIDTH [expr {[$last get $WIDTH] >> 1}]
        $last set $HEIGHT $aLastHeight
        $lastHalf set $HEIGHT [expr {[$last get $HEIGHT] >> 1}]
        [::SWTJOGLProcessor::getInstance] setCustom $aLastWidth $aLastHeight $ratio
        my add $SET_LAST_SIZE_METHOD_NAME
    }
    

    method isPortraitWH {lastWidth lastHeight} {
        if {[expr {$lastHeight > $lastWidth}]} {
            return true
        } else {
            return false
        }
    }
    

    method isPortrait {} {
        my variable last
        return [my isPortraitWH [$last get [my jget WIDTH]] [$last get [my jget HEIGHT]]]
    }
    

    method add {reason} {
        my variable logUtil FIRE_METHOD_NAME
        set stringMaker [::StringMaker new]
        $logUtil putF [jstr [[$stringMaker append [my jget REASON]] append $reason]] [self] $FIRE_METHOD_NAME
        $stringMaker delete 0 [$stringMaker length]
        $logUtil putF [my toStringAppend $stringMaker] [self] $FIRE_METHOD_NAME
        [my jget list] add $reason
    }
    

    method process {} {
        my variable list
        try {
            if {[expr {[$list size] > 0}]} {
                my processForced
            }
            $list clear
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [self] [my jget FIRE_METHOD_NAME] $e
        }
    }
    

    method processForced {} {
        my variable displayChangeEvent
        try {
            set swtJOGLProcessor [::SWTJOGLProcessor::getInstance]
            $swtJOGLProcessor clear
            [::DisplayChangeEventHandler::getInstance] fireEvent $displayChangeEvent
            [::LastDisplayChangeEventHandler::getInstance] fireEvent $displayChangeEvent
            $swtJOGLProcessor onSurfaceChanged
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [self] [my jget FIRE_METHOD_NAME] $e
        }
    }
    

    method update {displayable reason} {
        my variable logUtil commonStrings last lastHalf full xOffset yOffset scaleLargestTo WIDTH HEIGHT scalableListener displayRatio ratio LAST_WIDTH LAST_HEIGHT UPDATE_FROM_ORIENTATION_CHANGE
        set aLastWidth [$displayable getWidth]
        set aLastHeight [$displayable getHeight]
        set aFullWidth $aLastWidth
        set aFullHeight $aLastHeight
        set stringMaker [::StringMaker new]
        $logUtil putF [jstr [[[[[[[[$stringMaker append [[::CommonLabels::getInstance] jget START_LABEL]] append $reason] append $LAST_WIDTH] appendint $aLastWidth] append $LAST_HEIGHT] appendint $aLastHeight] append [[my jget commonSeps] jget SPACE]] append [jstr [self]]]] [self] [$commonStrings jget UPDATE]
        if {[expr {[expr {$aLastWidth > 0}] && [expr {$aLastHeight > 0}]}]} {
            set features [::Features::getInstance]
            set openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
            if {[expr {[expr {[expr {![$features isDefault [$openGLFeatureFactory jget OPENGL]]}] || [expr {[$last get $WIDTH] != $aLastWidth}]}] || [expr {[$last get $HEIGHT] != $aLastHeight}]}]} {
                $stringMaker delete 0 [$stringMaker length]
                $logUtil putF [jstr [$stringMaker append $UPDATE_FROM_ORIENTATION_CHANGE]] [self] [$commonStrings jget UPDATE]
                set operatingSystemInterface [[::OperatingSystemFactory::getInstance] getOperatingSystemInstance]
                if {[$operatingSystemInterface isOverScan]} {
                    set aLastWidth [jdiv [jint [expr {$aLastWidth * [$operatingSystemInterface getOverScanXPercent]}]] 100]
                    set aLastHeight [jdiv [jint [expr {$aLastHeight * [$operatingSystemInterface getOverScanYPercent]}]] 100]
                }
                if {[$operatingSystemInterface isScalable]} {
                    if {[my isPortraitWH $aLastWidth $aLastHeight]} {
                        if {[expr {[expr {double($aLastHeight)}] > $scaleLargestTo}]} {
                            my jset displayRatio [expr {$scaleLargestTo / [expr {double($aLastHeight)}]}]
                            my jset ratio [expr {[expr {double($aLastHeight)}] / $scaleLargestTo}]
                            $stringMaker delete 0 [$stringMaker length]
                            $logUtil putF [jstr [[$stringMaker append [my jget ADJUSTING_FOR_SCALING_IN_PORTRAIT]] appendfloat $displayRatio]] [self] [$commonStrings jget UPDATE]
                            set aLastWidth [jint [jd2i [expr {[expr {double($aLastWidth)}] * $displayRatio}]]]
                            set aLastHeight [jint [jd2i [expr {[expr {double($aLastHeight)}] * $displayRatio}]]]
                            $scalableListener scale $ratio
                        } else {
                            my jset ratio 1.0
                            $scalableListener scale $ratio
                        }
                    } else {
                        if {[expr {[expr {double($aLastWidth)}] > $scaleLargestTo}]} {
                            my jset displayRatio [expr {$scaleLargestTo / [expr {double($aLastWidth)}]}]
                            my jset ratio [expr {[expr {double($aLastWidth)}] / $scaleLargestTo}]
                            $stringMaker delete 0 [$stringMaker length]
                            $logUtil putF [jstr [[$stringMaker append [my jget ADJUSTING_FOR_SCALING_IN_LANDSCAPE]] appendfloat $displayRatio]] [self] [$commonStrings jget UPDATE]
                            set aLastWidth [jint [jd2i [expr {[expr {double($aLastWidth)}] * $displayRatio}]]]
                            set aLastHeight [jint [jd2i [expr {[expr {double($aLastHeight)}] * $displayRatio}]]]
                            $scalableListener scale $ratio
                        } else {
                            my jset ratio 1.0
                            $scalableListener scale $ratio
                        }
                    }
                }
                $stringMaker delete 0 [$stringMaker length]
                $logUtil putF [jstr [[[[[$stringMaker append $UPDATE_FROM_ORIENTATION_CHANGE] append $LAST_WIDTH] appendint $aLastWidth] append $LAST_HEIGHT] appendint $aLastHeight]] [self] [$commonStrings jget UPDATE]
                my jset xOffset [jint [expr {$aFullWidth - $aLastWidth}]]
                my jset yOffset [jint [expr {$aFullHeight - $aLastHeight}]]
                my jset left [$scalableListener getLeft $xOffset]
                my jset top [$scalableListener getTop $yOffset]
                $full set $WIDTH $aFullWidth
                $full set $HEIGHT $aFullHeight
                $last set $WIDTH $aLastWidth
                $lastHalf set $WIDTH [expr {[$last get $WIDTH] >> 1}]
                $last set $HEIGHT $aLastHeight
                $lastHalf set $HEIGHT [expr {[$last get $HEIGHT] >> 1}]
                [::SWTJOGLProcessor::getInstance] setCustom $aLastWidth $aLastHeight $ratio
                my add [$commonStrings jget UPDATE]
            }
        }
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        return [my toStringAppend $stringBuffer]
    }
    

    method toStringAppend {stringBuffer} {
        my variable commonLabels commonSeps last lastHalf full WIDTH HEIGHT FULL LAST LAST_HALF
        $stringBuffer append [my jget DISPLAY_INFO]
        $stringBuffer append $FULL
        $stringBuffer append [$commonLabels jget WIDTH_LABEL]
        $stringBuffer appendint [$full get $WIDTH]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append $FULL
        $stringBuffer append [$commonLabels jget HEIGHT_LABEL]
        $stringBuffer appendint [$full get $HEIGHT]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append $LAST
        $stringBuffer append [$commonLabels jget WIDTH_LABEL]
        $stringBuffer appendint [$last get $WIDTH]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append $LAST
        $stringBuffer append [$commonLabels jget HEIGHT_LABEL]
        $stringBuffer appendint [$last get $HEIGHT]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append $LAST_HALF
        $stringBuffer append [$commonLabels jget WIDTH_LABEL]
        $stringBuffer appendint [$lastHalf get $WIDTH]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append $LAST_HALF
        $stringBuffer append [$commonLabels jget HEIGHT_LABEL]
        $stringBuffer appendint [$lastHalf get $HEIGHT]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [expr {[my isPortrait] ? [my jget PORTRAIT] : [my jget LANDSCAPE]}]
        return [jstr $stringBuffer]
    }
    

    method getTop {} {
        return [my jget top]
    }
    

    method getLeft {} {
        return [my jget left]
    }
    

    method getLastWidth {} {
        return [[my jget last] get [my jget WIDTH]]
    }
    

    method getLastHeight {} {
        return [[my jget last] get [my jget HEIGHT]]
    }
    

    method getLastHalfWidth {} {
        return [[my jget lastHalf] get [my jget WIDTH]]
    }
    

    method getLastHalfHeight {} {
        return [[my jget lastHalf] get [my jget HEIGHT]]
    }
    

    method getCustomLastWidth {} {
        return [[my jget last] get [my jget CUSTOM_WIDTH]]
    }
    

    method getCustomLastHeight {} {
        return [[my jget last] get [my jget CUSTOM_HEIGHT]]
    }
    

    method getRawLastWidth {} {
        return [[my jget last] get [my jget WIDTH]]
    }
    

    method getRawLastHeight {} {
        return [[my jget last] get [my jget HEIGHT]]
    }
    

    method setCustom {width height} {
        my variable last lastHalf CUSTOM_WIDTH CUSTOM_HEIGHT
        $last set $CUSTOM_WIDTH $width
        $lastHalf set $CUSTOM_WIDTH [expr {[$last get $CUSTOM_WIDTH] >> 1}]
        $last set $CUSTOM_HEIGHT $height
        $lastHalf set $CUSTOM_HEIGHT [expr {[$last get $CUSTOM_HEIGHT] >> 1}]
    }
    

    method setScalableListener {scalableListener} {
        my jset scalableListener $scalableListener
    }
    

    method getScalableListener {} {
        return [my jget scalableListener]
    }
    

    method getRatio {} {
        return [my jget ratio]
    }
    

    method getDisplayRatio {} {
        return [my jget displayRatio]
    }
    

    method setOffset {left top} {
        my jset left $left
    }
    

    method getxOffset {} {
        return [my jget xOffset]
    }
    

    method getyOffset {} {
        return [my jget yOffset]
    }
}
jregisterclass {org.allbinary.graphics.displayable.DisplayInfoSingleton} ::DisplayInfoSingleton

namespace eval ::DisplayInfoSingleton {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::DisplayInfoSingleton new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::DisplayInfoSingleton::staticGet_SINGLETON]
    }
}


