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
# package org.allbinary.media.graphics.geography.pathfinding

if {[info object isa class ::GeographicMapCellPathHistoryInfo]} {
    oo::define ::GeographicMapCellPathHistoryInfo superclass ::JObject
} else {
oo::class create ::GeographicMapCellPathHistoryInfo {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPathHistoryInfo {
    method initDefaults_GeographicMapCellPathHistoryInfo {} {
        my variable previousGeographicMapCellPosition previousOnPathGeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition nextOnPathGeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition
        set previousGeographicMapCellPosition {}
        set previousOnPathGeographicMapCellPosition {}
        set nextUnvisitedOnPathGeographicMapCellPosition {}
        set nextOnPathGeographicMapCellPosition {}
        set nextChosenOnPathGeographicMapCellPosition {}
    }
    method initFields_GeographicMapCellPathHistoryInfo {} {
        my jset previousGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset previousOnPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset nextUnvisitedOnPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset nextOnPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset nextChosenOnPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        return
    }

    constructor {} {
        my initDefaults_GeographicMapCellPathHistoryInfo
        next
        my initFields_GeographicMapCellPathHistoryInfo
    }
    

    method getPreviousGeographicMapCellPosition {} {
        return [my jget previousGeographicMapCellPosition]
    }
    

    method setPreviousGeographicMapCellPosition {previousGeographicMapCellPosition} {
        my jset previousGeographicMapCellPosition $previousGeographicMapCellPosition
    }
    

    method getPreviousOnPathGeographicMapCellPosition {} {
        return [my jget previousOnPathGeographicMapCellPosition]
    }
    

    method setPreviousOnPathGeographicMapCellPosition {previousOnPathGeographicMapCellPosition} {
        my jset previousOnPathGeographicMapCellPosition $previousOnPathGeographicMapCellPosition
    }
    

    method getNextUnvisitedOnPathGeographicMapCellPosition {} {
        return [my jget nextUnvisitedOnPathGeographicMapCellPosition]
    }
    

    method setNextUnvisitedOnPathGeographicMapCellPosition {nextUnvisitedOnPathGeographicMapCellPosition} {
        my jset nextUnvisitedOnPathGeographicMapCellPosition $nextUnvisitedOnPathGeographicMapCellPosition
    }
    

    method getNextOnPathGeographicMapCellPosition {} {
        return [my jget nextOnPathGeographicMapCellPosition]
    }
    

    method setNextOnPathGeographicMapCellPosition {nextOnPathGeographicMapCellPosition} {
        my jset nextOnPathGeographicMapCellPosition $nextOnPathGeographicMapCellPosition
    }
    

    method getNextChosenOnPathGeographicMapCellPosition {} {
        return [my jget nextChosenOnPathGeographicMapCellPosition]
    }
    

    method setNextChosenOnPathGeographicMapCellPosition {nextChosenOnPathGeographicMapCellPosition} {
        my jset nextChosenOnPathGeographicMapCellPosition $nextChosenOnPathGeographicMapCellPosition
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo} ::GeographicMapCellPathHistoryInfo

namespace eval ::GeographicMapCellPathHistoryInfo {
}


