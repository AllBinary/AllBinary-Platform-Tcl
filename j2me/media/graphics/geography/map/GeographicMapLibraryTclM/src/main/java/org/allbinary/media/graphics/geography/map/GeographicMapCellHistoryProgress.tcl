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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapCellHistoryProgressBase}

if {[info object isa class ::GeographicMapCellHistoryProgress]} {
    oo::define ::GeographicMapCellHistoryProgress superclass ::GeographicMapCellHistoryProgressBase
} else {
oo::class create ::GeographicMapCellHistoryProgress {
    superclass ::GeographicMapCellHistoryProgressBase
}
}

oo::define ::GeographicMapCellHistoryProgress {
    method initDefaults_GeographicMapCellHistoryProgress {} {
        my jset totalVisitedArray {}
        my jset geographicMapCellHistoryArray {}
    }
    method initFields_GeographicMapCellHistoryProgress {} {
        my jset totalVisitedArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY]
        my jset geographicMapCellHistoryArray [::GeographicMapCellHistory::staticGet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY]
        return
    }
    
    constructor {geographicMapCellHistoryArray} {
        my initDefaults_GeographicMapCellHistoryProgress
        next
        my initFields_GeographicMapCellHistoryProgress
        my jset geographicMapCellHistoryArray $geographicMapCellHistoryArray
        my init
    }
    

    method init {} {
        my jset totalVisitedArray [jarray [[my jget geographicMapCellHistoryArray] length] 0 {INT}]
    }
    

    method isAnyProgress {} {
        set isProgressing false
        set size [[my jget geographicMapCellHistoryArray] length]
        set currentTotalVisited 0
        set totalVisited 0
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set totalVisited [[[my jget geographicMapCellHistoryArray] get $index] getTotalVisited]
            set currentTotalVisited [[my jget totalVisitedArray] get $index]
            if {[expr {$currentTotalVisited < $totalVisited}]} {
                set isProgressing true
                [my jget totalVisitedArray] set $index $totalVisited
            }
        }
        return $isProgressing
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgress} ::GeographicMapCellHistoryProgress

namespace eval ::GeographicMapCellHistoryProgress {
}


