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

if {[info object isa class ::BaseGameStatistics]} {
    oo::define ::BaseGameStatistics superclass ::JObject
} else {
oo::class create ::BaseGameStatistics {
    superclass ::JObject
}
}

oo::define ::BaseGameStatistics {
    method initDefaults_BaseGameStatistics {} {
        my variable timeDelayHelper updateDelayHelper totalRefreshes totalFrames gameTickTimeDelayHelper DEFAULT_SCALE_FACTOR NOT EMPTY_STRING STRING_ARRAY SPACE_CHAR PLUS_CHAR X_CHAR CHAR_ARRAY primitiveLongSingleton
        set timeDelayHelper {}
        set updateDelayHelper {}
        set totalRefreshes 0
        set totalFrames 0
        set gameTickTimeDelayHelper {}
        set DEFAULT_SCALE_FACTOR 0
        set NOT {}
        set EMPTY_STRING {}
        set STRING_ARRAY {}
        set SPACE_CHAR 0
        set PLUS_CHAR 0
        set X_CHAR 0
        set CHAR_ARRAY {}
        set primitiveLongSingleton {}
    }
    method initFields_BaseGameStatistics {} {
        my jset timeDelayHelper [::TimeDelayHelper new [::Integer::staticGet_MAX_VALUE]]
        my jset updateDelayHelper [::TimeDelayHelper new 2000]
        
        
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        my jset DEFAULT_SCALE_FACTOR [[::ScaleFactorFactory::getInstance] jget DEFAULT_SCALE_FACTOR]
        my jset NOT "Not enough Time to Calculate"
        my jset EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset STRING_ARRAY [jarrayfrom [list " Total Time: " [my jget EMPTY_STRING] " Total Frames: " [my jget EMPTY_STRING] " Frames/10 Sec: " [my jget EMPTY_STRING] " Total Paints: " [my jget EMPTY_STRING] " Paints/10 Sec: " [my jget EMPTY_STRING]] {ClassOrInterfaceType}]
        my jset SPACE_CHAR [scan " " %c]
        my jset PLUS_CHAR [scan "+" %c]
        my jset X_CHAR [scan "X" %c]
        my jset CHAR_ARRAY [jarrayfrom [list [jarrayfrom [list [scan "F" %c] [scan "r" %c] [scan "a" %c] [scan "m" %c] [scan "e" %c] [scan "s" %c] [scan "/" %c] [scan "1" %c] [scan "0" %c] [scan " " %c] [scan "S" %c] [scan "e" %c] [scan "c" %c] [scan ":" %c]] {CHAR}] [jarrayfrom [list [scan "X" %c] [scan "X" %c]] {CHAR}] [jarrayfrom [list [scan "P" %c] [scan "a" %c] [scan "i" %c] [scan "n" %c] [scan "t" %c] [scan "s" %c] [scan "/" %c] [scan "1" %c] [scan "0" %c] [scan " " %c] [scan "S" %c] [scan "e" %c] [scan "c" %c] [scan ":" %c]] {CHAR}] [jarrayfrom [list [scan "X" %c] [scan "X" %c]] {CHAR}]] {CHAR}]
        my jset primitiveLongSingleton [::PrimitiveLongSingleton::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_BaseGameStatistics
        next
        my initFields_BaseGameStatistics
    }
    

    method init {} {
        [my jget timeDelayHelper] setStartTimeTNT
        my jset totalRefreshes 0
        my jset totalFrames 0
    }
    

    method add {string} {
    }
    

    method process {} {
    }
    

    method nextFrame {} {
        my jpostinc totalFrames 1
    }
    

    method nextRefresh {} {
        my jpostinc totalRefreshes 1
    }
    

    method getRefreshRate {} {
        set elapsed [[my jget timeDelayHelper] getElapsed [[my jget gameTickTimeDelayHelper] jget startTime]]
        if {[expr {$elapsed > 1}]} {
            set time [jshort [jdiv [my jget totalRefreshes] [expr {$elapsed >> [my jget DEFAULT_SCALE_FACTOR]}]]]
            return $time
        } else {
            return 0
        }
    }
    

    method getTimeDelayHelper {} {
        return [my jget timeDelayHelper]
    }
    

    method to2DCharArray {} {
        my variable gameTickTimeDelayHelper PLUS_CHAR CHAR_ARRAY primitiveLongSingleton
        set totalTime [[my jget timeDelayHelper] getElapsed [$gameTickTimeDelayHelper jget startTime]]
        set totalTime [expr {$totalTime >> [my jget DEFAULT_SCALE_FACTOR]}]
        if {[expr {[expr {$totalTime > 0}] && [[my jget updateDelayHelper] isTime [$gameTickTimeDelayHelper jget startTime]]}]} {
            set framesPerSec [jint [jdiv [my jget totalFrames] $totalTime]]
            if {[expr {$framesPerSec < 10}]} {
                {*}[$CHAR_ARRAY rowCommand 1] set 0 [my jget SPACE_CHAR]
                {*}[$CHAR_ARRAY rowCommand 1] set 1 [[$primitiveLongSingleton jget NUMBER_CHAR_ARRAY] get $framesPerSec]
            } elseif {[expr {$framesPerSec < 100}]} {
                set tens [jdiv $framesPerSec 10]
                set removeTens [jint [expr {$tens * 10}]]
                {*}[$CHAR_ARRAY rowCommand 1] set 0 [[$primitiveLongSingleton jget NUMBER_CHAR_ARRAY] get $tens]
                {*}[$CHAR_ARRAY rowCommand 1] set 1 [[$primitiveLongSingleton jget NUMBER_CHAR_ARRAY] get [jint [expr {$framesPerSec - $removeTens}]]]
            } else {
                {*}[$CHAR_ARRAY rowCommand 1] set 0 $PLUS_CHAR
                {*}[$CHAR_ARRAY rowCommand 1] set 1 $PLUS_CHAR
            }
            set refreshesPerSec [jint [jdiv [my jget totalRefreshes] $totalTime]]
            if {[expr {$refreshesPerSec < 10}]} {
                {*}[$CHAR_ARRAY rowCommand 3] set 0 [my jget X_CHAR]
                {*}[$CHAR_ARRAY rowCommand 3] set 1 [[$primitiveLongSingleton jget NUMBER_CHAR_ARRAY] get $refreshesPerSec]
            } elseif {[expr {$refreshesPerSec < 100}]} {
                set tens [jdiv $refreshesPerSec 10]
                set removeTens [jint [expr {$tens * 10}]]
                {*}[$CHAR_ARRAY rowCommand 3] set 0 [[$primitiveLongSingleton jget NUMBER_CHAR_ARRAY] get [jdiv $refreshesPerSec 10]]
                {*}[$CHAR_ARRAY rowCommand 3] set 1 [[$primitiveLongSingleton jget NUMBER_CHAR_ARRAY] get [jint [expr {$refreshesPerSec - $removeTens}]]]
            } else {
                {*}[$CHAR_ARRAY rowCommand 3] set 0 $PLUS_CHAR
                {*}[$CHAR_ARRAY rowCommand 3] set 1 $PLUS_CHAR
            }
        }
        return $CHAR_ARRAY
    }
    

    method toStringArray {} {
        my variable totalRefreshes totalFrames STRING_ARRAY
        set totalTime [[my jget timeDelayHelper] getElapsed [[my jget gameTickTimeDelayHelper] jget startTime]]
        set totalTime [jdiv $totalTime 10000]
        if {[expr {$totalTime > 0}]} {
            $STRING_ARRAY set 1 [jstr $totalTime]
            $STRING_ARRAY set 3 [jstr $totalFrames]
            $STRING_ARRAY set 5 [jstr [jdiv $totalFrames $totalTime]]
            $STRING_ARRAY set 7 [jstr $totalRefreshes]
            $STRING_ARRAY set 9 [jstr [jdiv $totalRefreshes $totalTime]]
        } else {
            set string [my jget EMPTY_STRING]
            $STRING_ARRAY set 1 $string
            $STRING_ARRAY set 3 $string
            $STRING_ARRAY set 5 $string
            $STRING_ARRAY set 7 $string
            $STRING_ARRAY set 9 $string
        }
        return $STRING_ARRAY
    }
    

    method toStringAt {totalTime} {
        my variable totalRefreshes totalFrames STRING_ARRAY
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$STRING_ARRAY get 0]
        $stringBuffer appendlong $totalTime
        $stringBuffer append [$STRING_ARRAY get 2]
        $stringBuffer appendlong $totalFrames
        $stringBuffer append [$STRING_ARRAY get 4]
        $stringBuffer appendlong [jdiv $totalFrames $totalTime]
        if {[expr {$totalRefreshes > 0}]} {
            $stringBuffer append [$STRING_ARRAY get 6]
            $stringBuffer appendlong $totalRefreshes
            $stringBuffer append [$STRING_ARRAY get 8]
            $stringBuffer appendlong [jdiv $totalRefreshes $totalTime]
            $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        }
        return [jstr $stringBuffer]
    }
    

    method toString {} {
        set totalTime [[my jget timeDelayHelper] getElapsed [[my jget gameTickTimeDelayHelper] jget startTime]]
        set totalTime [jdiv $totalTime 1000]
        if {[expr {$totalTime > 0}]} {
            return [my toStringAt $totalTime]
        } else {
            return [my jget NOT]
        }
    }
}
jregisterclass {org.allbinary.canvas.BaseGameStatistics} ::BaseGameStatistics

namespace eval ::BaseGameStatistics {
}


