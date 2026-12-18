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
# package org.allbinary.game.ai.path

if {[info object isa class ::BasicAIProcessor]} {
    oo::define ::BasicAIProcessor superclass ::JObject
} else {
oo::class create ::BasicAIProcessor {
    superclass ::JObject
}
}

oo::define ::BasicAIProcessor {
    method initDefaults_BasicAIProcessor {} {
        my variable name geographicMapCellHistory geographicMapCellPositionBasicArrayList geographicMapCellPathHistoryInfo basicAI geographicMapDirectionUtil
        set name {}
        set geographicMapCellHistory {}
        set geographicMapCellPositionBasicArrayList {}
        set geographicMapCellPathHistoryInfo {}
        set basicAI {}
        set geographicMapDirectionUtil {}
    }
    method initFields_BasicAIProcessor {} {
        
        
        
        
        
        my jset geographicMapDirectionUtil [::GeographicMapDirectionUtil::getInstance]
        return
    }
    
    constructor {name geographicMapCellHistory geographicMapCellPathHistoryInfo chosenPathList angleInfo seed} {
        my initDefaults_BasicAIProcessor
        next
        my initFields_BasicAIProcessor
        my jset name $name
        my jset geographicMapCellHistory $geographicMapCellHistory
        my jset geographicMapCellPositionBasicArrayList $chosenPathList
        my jset geographicMapCellPathHistoryInfo $geographicMapCellPathHistoryInfo
        my setName $name
        my setNewPath $geographicMapCellHistory $chosenPathList
        my jset basicAI [::BasicDirectionAIHelper new [my getName] $angleInfo]
    }
    

    method setNewPath {geographicMapCellHistory chosenPathList} {
        my setGeographicMapCellHistory $geographicMapCellHistory
        my jset geographicMapCellPositionBasicArrayList $chosenPathList
        my init
    }
    

    method init {} {
        my variable geographicMapCellPositionBasicArrayList geographicMapCellPathHistoryInfo
        my jset geographicMapCellPathHistoryInfo [::GeographicMapCellPathHistoryInfo new]
        $geographicMapCellPathHistoryInfo setPreviousOnPathGeographicMapCellPosition [$geographicMapCellPositionBasicArrayList get [jint [expr {[$geographicMapCellPositionBasicArrayList size] - 1}]]]
        $geographicMapCellPathHistoryInfo setNextOnPathGeographicMapCellPosition [$geographicMapCellPositionBasicArrayList get [jint [expr {[$geographicMapCellPositionBasicArrayList size] - 1}]]]
        my update
    }
    

    method goTowardNextChosenOnPathPosition {currentGeographicMapCellPosition} {
        my variable geographicMapDirectionUtil
        set keyDirection [expr {-1}]
        set goToGeographicMapCellPosition [[my jget geographicMapCellPathHistoryInfo] getNextChosenOnPathGeographicMapCellPosition]
        set geographicMapDirectionData [$geographicMapDirectionUtil getDirectionFromCellPositionToAdjacentCellPosition $currentGeographicMapCellPosition $goToGeographicMapCellPosition]
        if {[expr {$geographicMapDirectionData eq [[::DirectionFactory::getInstance] jget NOT_BORDERED_WITH]}]} {
            set geographicMapDirectionData [$geographicMapDirectionUtil getDirectionFromCellPositionToCellPosition $currentGeographicMapCellPosition $goToGeographicMapCellPosition]
        }
        set keyDirection [[my jget basicAI] getAIKeyPressedFromDirection $geographicMapDirectionData]
        return $keyDirection
    }
    

    method update {} {
        my variable geographicMapCellPathHistoryInfo
        $geographicMapCellPathHistoryInfo setNextUnvisitedOnPathGeographicMapCellPosition [[my getGeographicMapCellHistory] getFirstUnvisited]
        $geographicMapCellPathHistoryInfo setNextChosenOnPathGeographicMapCellPosition [$geographicMapCellPathHistoryInfo getNextUnvisitedOnPathGeographicMapCellPosition]
    }
    

    method processAI {myManager currentGeographicMapCellPosition} {
        set keyDirection [expr {-1}]
        if {[[my jget geographicMapCellPositionBasicArrayList] contains $currentGeographicMapCellPosition]} {
            my update
            set keyDirection [my goTowardNextChosenOnPathPosition $currentGeographicMapCellPosition]
            [my jget geographicMapCellPathHistoryInfo] setPreviousOnPathGeographicMapCellPosition $currentGeographicMapCellPosition
        } else {
            set keyDirection [my goTowardNextChosenOnPathPosition $currentGeographicMapCellPosition]
        }
        return $keyDirection
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method getGeographicMapCellPathHistoryInfo {} {
        return [my jget geographicMapCellPathHistoryInfo]
    }
    

    method setGeographicMapCellPathHistoryInfo {geographicMapCellPathHistoryInfo} {
        my jset geographicMapCellPathHistoryInfo $geographicMapCellPathHistoryInfo
    }
    

    method getGeographicMapCellHistory {} {
        return [my jget geographicMapCellHistory]
    }
    

    method setGeographicMapCellHistory {geographicMapCellHistory} {
        my jset geographicMapCellHistory $geographicMapCellHistory
    }
}
jregisterclass {org.allbinary.game.ai.path.BasicAIProcessor} ::BasicAIProcessor

namespace eval ::BasicAIProcessor {
}


