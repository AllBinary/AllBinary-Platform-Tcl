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
# package org.allbinary.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseGameStatistics}

if {[info object isa class ::AndroidGameStatistics]} {
    oo::define ::AndroidGameStatistics superclass ::BaseGameStatistics
} else {
oo::class create ::AndroidGameStatistics {
    superclass ::BaseGameStatistics
}
}

oo::define ::AndroidGameStatistics {
    method initDefaults_AndroidGameStatistics {} {
        my variable view totalOnDraws ANDROID_STRING_ARRAY TOTAL_ONDRAWS ONDRAWS_RATE
        set view {}
        set totalOnDraws 0
        set ANDROID_STRING_ARRAY {}
        set TOTAL_ONDRAWS {}
        set ONDRAWS_RATE {}
    }
    method initFields_AndroidGameStatistics {} {
        my jset view [::BaseViewWrapper::staticGet_NULL_VIEW_WRAPPER]
        
        my jset ANDROID_STRING_ARRAY [jarray 14 {} {ClassOrInterfaceType}]
        my jset TOTAL_ONDRAWS " Total onDraws: "
        my jset ONDRAWS_RATE " onDraws(/10) Sec: "
        return
    }
    
    constructor {} {
        my initDefaults_AndroidGameStatistics
        next
        my initFields_AndroidGameStatistics
        set stringUtil [::StringUtil::getInstance]
        for {set index 0} {[expr {$index < [[my jget ANDROID_STRING_ARRAY] length]}]} {jpostincr index 1} {
            [my jget ANDROID_STRING_ARRAY] set $index [$stringUtil jget EMPTY_STRING]
        }
    }
    

    method initView {view} {
        my [jsupermethod [self class] init]
        my jset view [::ViewWrapper new $view]
        my jset totalOnDraws 0
    }
    

    method process {} {
        [my jget view] postInvalidate
    }
    

    method nextOnDraw {} {
        my jpostinc totalOnDraws 1
    }
    

    method toStringArray {} {
        my variable totalOnDraws ANDROID_STRING_ARRAY
        set stringArray [my [jsupermethod [self class] toStringArray]]
        for {set index 0} {[expr {$index < [$stringArray length]}]} {jpostincr index 1} {
            $ANDROID_STRING_ARRAY set $index [$stringArray get $index]
        }
        set totalTime [[my getTimeDelayHelper] getElapsed [[my jget gameTickTimeDelayHelper] jget startTime]]
        set totalTime [jdiv $totalTime 10000]
        $ANDROID_STRING_ARRAY set 10 [my jget TOTAL_ONDRAWS]
        $ANDROID_STRING_ARRAY set 11 [jstr $totalOnDraws]
        $ANDROID_STRING_ARRAY set 12 [my jget ONDRAWS_RATE]
        $ANDROID_STRING_ARRAY set 13 [jstr [jdiv $totalOnDraws $totalTime]]
        return $ANDROID_STRING_ARRAY
    }
    

    method toString {} {
        my variable totalOnDraws
        set totalTime [[my getTimeDelayHelper] getElapsed [[my jget gameTickTimeDelayHelper] jget startTime]]
        set totalTime [jdiv $totalTime 1000]
        if {[expr {$totalTime > 0}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [my [jsupermethod [self class] toStringAt] $totalTime]
            if {[expr {$totalOnDraws > 0}]} {
                $stringBuffer append [my jget TOTAL_ONDRAWS]
                $stringBuffer append [jstr $totalOnDraws]
                $stringBuffer append [my jget ONDRAWS_RATE]
                set drawsOverTime [jstr [jdiv $totalOnDraws $totalTime]]
                $stringBuffer append $drawsOverTime
            }
            return [jstr $stringBuffer]
        } else {
            return [my jget NOT]
        }
    }
}
jregisterclass {org.allbinary.canvas.AndroidGameStatistics} ::AndroidGameStatistics

namespace eval ::AndroidGameStatistics {
}


