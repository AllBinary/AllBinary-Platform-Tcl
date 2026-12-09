# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer.waypoint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointRunnableLogHelper}

if {[info object isa class ::WaypointRunnableSelectedLogHelper]} {
    oo::define ::WaypointRunnableSelectedLogHelper superclass ::WaypointRunnableLogHelper
} else {
oo::class create ::WaypointRunnableSelectedLogHelper {
    superclass ::WaypointRunnableLogHelper
}
}

oo::define ::WaypointRunnableSelectedLogHelper {
    method initDefaults_WaypointRunnableSelectedLogHelper {} {
        my jset logUtil {}
        my jset commonStrings {}
    }
    method initFields_WaypointRunnableSelectedLogHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_WaypointRunnableSelectedLogHelper
        next
        my initFields_WaypointRunnableSelectedLogHelper
    }
    
    

    method start {pathFindingLayerInterface} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [$pathFindingLayerInterface getName]] append [[my jget commonStrings] jget START_RUNNABLE]]] [self] [[my jget commonStrings] jget RUN]
    }
    

    method end {pathFindingLayerInterface} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [$pathFindingLayerInterface getName]] append [[my jget commonStrings] jget END_RUNNABLE]]] [self] [[my jget commonStrings] jget RUN]
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper} ::WaypointRunnableSelectedLogHelper

namespace eval ::WaypointRunnableSelectedLogHelper {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::WaypointRunnableSelectedLogHelper new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::WaypointRunnableSelectedLogHelper::staticGet_instanceC]
    }
}


