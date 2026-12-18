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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::GeographicMapCellHistory]} {
    oo::define ::GeographicMapCellHistory superclass ::JObject
} else {
oo::class create ::GeographicMapCellHistory {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellHistory {
    method initDefaults_GeographicMapCellHistory {} {
        my variable logUtil booleanFactory list visitedList MISSED_INFO animation myFontProcessor totalVisited halfWidth fontHeight RED
        set logUtil {}
        set booleanFactory {}
        set list {}
        set visitedList {}
        set MISSED_INFO {}
        set animation {}
        set myFontProcessor {}
        set totalVisited 0
        set halfWidth 0
        set fontHeight 0
        set RED 0
    }
    method initFields_GeographicMapCellHistory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset booleanFactory [::BooleanFactory::getInstance]
        
        
        my jset MISSED_INFO "Missed"
        my jset animation [::TextAnimation new [my jget MISSED_INFO] [::AnimationBehavior::getInstance]]
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        
        my jset halfWidth 0
        my jset fontHeight 0
        my jset RED [junbox [[::BasicColorFactory::getInstance] jget RED] intValue]
        return
    }
    
    constructor {} {
        my initDefaults_GeographicMapCellHistory
        next
        my initFields_GeographicMapCellHistory
        my jset list [::BasicArrayListD new]
        my jset visitedList [::BasicArrayListD new]
        my init
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset fontHeight [$font getHeight]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method getTotalVisited {} {
        return [my jget totalVisited]
    }
    

    method getTotalNotVisited {} {
        return [jint [expr {[my getSize] - [my jget totalVisited]}]]
    }
    

    method getSize {} {
        return [[my jget list] size]
    }
    

    method trackAll {list} {
        set size [$list size]
        [my jget list] ensureCapacity $size
        [my jget visitedList] ensureCapacity $size
        set geographicMapCellPosition {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set geographicMapCellPosition [$list get $index]
            my track $geographicMapCellPosition
        }
    }
    

    method track {geographicMapCellPosition} {
        my variable list
        if {[expr {![$list contains $geographicMapCellPosition]}]} {
            $list add $geographicMapCellPosition
            [my jget visitedList] add [[my jget booleanFactory] jget FALSE]
        }
    }
    

    method getTracked {} {
        return [my jget list]
    }
    

    method getVisited {} {
        return [my jget visitedList]
    }
    

    method getAfterIfNotLast {geographicMapCellPosition} {
        set localList [my jget list]
        set index [$localList indexOf $geographicMapCellPosition]
        if {[expr {[$localList size] > [jint [expr {$index + 1}]]}]} {
            return [$localList get [jint [expr {$index + 1}]]]
        }
        return $geographicMapCellPosition
    }
    

    method getFirstUnvisited {} {
        my variable visitedList
        set localList [my jget list]
        set localVisitedList $visitedList
        set size [$localVisitedList size]
        set value {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set value [$visitedList get $index]
            if {[expr {$value eq [[my jget booleanFactory] jget FALSE]}]} {
                return [$localList get $index]
            }
        }
        return [$localList get 0]
    }
    

    method getFirstUnvisitedIndex {} {
        my variable visitedList
        set localVisitedList $visitedList
        set size [$localVisitedList size]
        set value {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set value [$visitedList get $index]
            if {[expr {$value eq [[my jget booleanFactory] jget FALSE]}]} {
                return $index
            }
        }
        return 0
    }
    

    method getInPathButNotTracked {pathList} {
        set inPathButNotTrackedList [::BasicArrayListD new]
        set localList [my jget list]
        set size [$pathList size]
        set geographicMapCellPosition {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set geographicMapCellPosition [$pathList get $index]
            if {[expr {![$localList contains $geographicMapCellPosition]}]} {
                $inPathButNotTrackedList add $geographicMapCellPosition
            }
        }
        return $inPathButNotTrackedList
    }
    

    method isVisited {geographicMapCellPosition} {
        set index [[my jget list] indexOf $geographicMapCellPosition]
        if {[expr {$index != [expr {-1}]}]} {
            set value [[my jget visitedList] get $index]
            if {[expr {$value eq [[my jget booleanFactory] jget TRUE]}]} {
                return true
            }
        } else {
        }
        return false
    }
    

    method visit {geographicMapCellPosition} {
        my variable visitedList
        set index [[my jget list] indexOf $geographicMapCellPosition]
        set value {}
        if {[expr {$index != [expr {-1}]}]} {
            set value [$visitedList get $index]
            set TRUE [[my jget booleanFactory] jget TRUE]
            if {[expr {$value ne $TRUE}]} {
                $visitedList set $index $TRUE
                my jpostinc totalVisited 1
                return true
            }
        } else {
        }
        return false
    }
    

    method isAllVisited {} {
        if {[expr {[my jget totalVisited] == [jint [expr {[my getSize] - 1}]]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isAllVisited2 {} {
        if {[expr {[my jget totalVisited] == [my getSize]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isPortionVisited {basicDecimal} {
        set size [my getSize]
        set numberRequired [jdiv [jint [expr {$size << [$basicDecimal getScaledFactor]}]] [jint [$basicDecimal getUnscaled]]]
        set numberNotVisited [jint [expr {[jint [expr {[my getSize] - 1}]] - [my jget totalVisited]}]]
        if {[expr {[jint [expr {$size - $numberNotVisited}]] > $numberRequired}]} {
            return true
        } else {
            return false
        }
    }
    

    method reset {} {
        set localVisitedList [my jget visitedList]
        set localFalseBoolean [[my jget booleanFactory] jget FALSE]
        set size [$localVisitedList size]
        for {set index [jint [expr {$size - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            $localVisitedList set $index $localFalseBoolean
        }
        my jset totalVisited 0
    }
    

    method paintNotVisitedRelativeToPoint {graphics tiledLayer point} {
        my variable halfWidth
        set x [jint [expr {[$point getX] - [$tiledLayer getXP]}]]
        set y [jint [expr {[$point getY] - [$tiledLayer getYP]}]]
        if {[expr {$halfWidth == 0}]} {
            my jset halfWidth [expr {[[$graphics getFont] stringWidth [my jget MISSED_INFO]] >> 1}]
        }
        set height [jint [expr {2 * [my jget fontHeight]}]]
        [my jget animation] paintXY $graphics [jint [expr {$x + $halfWidth}]] [jint [expr {$y + $height}]]
    }
    

    method paintNotVisited {graphics geographicMapInterface} {
        try {
            [my jget myFontProcessor] process $graphics
            $graphics setColor [my jget RED]
            set localVisitedList [my jget visitedList]
            set size [$localVisitedList size]
            set geographicMapCellPosition {}
            set isCellVisitedBoolean {}
            for {set index $size} {[expr {[jpreincr index -1] >= 0}]} {} {
                set geographicMapCellPosition [[my jget list] get $index]
                set isCellVisitedBoolean [$localVisitedList get $index]
                if {[expr {![junbox $isCellVisitedBoolean booleanValue]}]} {
                    my paintNotVisitedRelativeToPoint $graphics [$geographicMapInterface getAllBinaryTiledLayer] [$geographicMapCellPosition getPoint]
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "paintNotVisited" $e
        }
    }
    

    method init {} {
        [my jget list] clear
        [my jget visitedList] clear
        my jset totalVisited 0
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellHistory} ::GeographicMapCellHistory {::UpdateMyFontInterface}

namespace eval ::GeographicMapCellHistory {
    variable NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue {}
    variable NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet 0
    proc staticGet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY {} {
        variable NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue
        variable NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet
        if {!$NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet} {
            set NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet 1
            set NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue [jarray 0 {} {ClassOrInterfaceType}]
        }
        return $NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue
    }
    proc staticSet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY {value} {
        variable NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue
        variable NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet
        set NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet 1
        set NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue $value
    }
}


