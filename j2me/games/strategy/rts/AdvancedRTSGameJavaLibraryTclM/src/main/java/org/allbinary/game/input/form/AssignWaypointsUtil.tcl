# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

if {[info object isa class ::AssignWaypointsUtil]} {
    oo::define ::AssignWaypointsUtil superclass ::JObject
} else {
oo::class create ::AssignWaypointsUtil {
    superclass ::JObject
}
}

oo::define ::AssignWaypointsUtil {
    method initDefaults_AssignWaypointsUtil {} {
        my variable logUtil WAYPOINT_EVENT
        set logUtil {}
        set WAYPOINT_EVENT {}
    }
    method initFields_AssignWaypointsUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset WAYPOINT_EVENT [::RTSLayerEvent new [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]]
        return
    }

    constructor {} {
        my initDefaults_AssignWaypointsUtil
        next
        my initFields_AssignWaypointsUtil
    }
    
    

    method set {unitLayer ownerAdvancedRTSGameLayer} {
        my variable WAYPOINT_EVENT
        try {
            set list [[$ownerAdvancedRTSGameLayer getWaypointBehavior] getOwnedWaypointList]
            set unitWaypointBehavior [$unitLayer getWaypointBehavior]
            for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set ownedWaypointLayer [$list get $index]
                $WAYPOINT_EVENT setRtsLayer $ownedWaypointLayer
                $unitWaypointBehavior onWaypointEvent $WAYPOINT_EVENT
            }
            set waypointLayer [[::PrimaryWaypointHelper::getInstance] getWaypointLayer]
            if {[expr {$waypointLayer ne [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]}]} {
                $WAYPOINT_EVENT setRtsLayer $waypointLayer
                $unitWaypointBehavior onWaypointEvent $WAYPOINT_EVENT
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "set" $e
        }
    }
}
jregisterclass {org.allbinary.game.input.form.AssignWaypointsUtil} ::AssignWaypointsUtil

namespace eval ::AssignWaypointsUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AssignWaypointsUtil new]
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
        return [::AssignWaypointsUtil::staticGet_instance]
    }
}


