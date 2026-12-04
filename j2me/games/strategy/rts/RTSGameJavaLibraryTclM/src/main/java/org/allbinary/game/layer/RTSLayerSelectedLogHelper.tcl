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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSLayerLogHelper}

if {[info object isa class ::RTSLayerSelectedLogHelper]} {
    oo::define ::RTSLayerSelectedLogHelper superclass ::RTSLayerLogHelper
} else {
oo::class create ::RTSLayerSelectedLogHelper {
    superclass ::RTSLayerLogHelper
}
}

oo::define ::RTSLayerSelectedLogHelper {
    method initFields_RTSLayerSelectedLogHelper {} {
        my jset logUtil {}
        my jset commonSeps {}
        my jset positionStrings {}
        my jset TRACKTO_TURNTO {}
        my jset logUtil [::LogUtil::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset positionStrings [::PositionStrings::getInstance]
        my jset TRACKTO_TURNTO "trackTo:turnTo"
        return
    }

    constructor {} {
        next
        my initFields_RTSLayerSelectedLogHelper
    }
    
    

    method setClosestGeographicMapCellHistory {associatedAdvancedRTSGameLayer pathsList} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [[::CommonLabels::getInstance] jget START]
        $stringBuffer appendint [$pathsList size]
        $stringBuffer append " -> "
        $stringBuffer append [[::StringUtil::getInstance] toString1 $pathsList]
        [my jget logUtil] putF [$stringBuffer toString] [self] "selected: setClosestGeographicMapCellHistory"
    }
    

    method trackTo {associatedAdvancedRTSGameLayer nextUnvisitedPathGeographicMapCellPosition dx dy reason} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [[::StringUtil::getInstance] toString1 $nextUnvisitedPathGeographicMapCellPosition]
        $stringBuffer append [[my jget positionStrings] jget DX_LABEL]
        $stringBuffer appendint $dx
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [[my jget positionStrings] jget DY_LABEL]
        $stringBuffer appendint $dy
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append $reason
        [my jget logUtil] putF [$stringBuffer toString] [self] "selected: trackTo"
    }
    

    method turnTo {associatedAdvancedRTSGameLayer dx dy angleInfo angle movementAngle evading targetAngle} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$associatedAdvancedRTSGameLayer getName]
        $stringBuffer append " steering - "
        $stringBuffer append [[my jget positionStrings] jget DX_LABEL]
        $stringBuffer appendint $dx
        $stringBuffer append [[my jget commonSeps] jget SPACE]
        $stringBuffer append [[my jget positionStrings] jget DY_LABEL]
        $stringBuffer appendint $dy
        $stringBuffer append " angle: "
        $stringBuffer appendint $angle
        $stringBuffer append " movementAngle: "
        $stringBuffer append [$movementAngle jget name]
        $stringBuffer append [[my jget commonSeps] jget FORWARD_SLASH]
        $stringBuffer appendshort [jshort [$movementAngle getValue]]
        if {[expr {$angleInfo ne {}}]} {
            set angleIncrement [[$angleInfo getAngleIncrementInfo] getAngleIncrement]
            $stringBuffer append " angleIncrement: "
            $stringBuffer appendshort $angleIncrement
        }
        $stringBuffer append " Evading: "
        $stringBuffer appendboolean $evading
        [my jget logUtil] putF [$stringBuffer toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method doneMoving {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - done moving 0,0"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method closeEnough {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - close enough"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method movingLeft {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - allow movingLeft"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method movingRight {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - allow movingRight"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method movingUp {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - allow movingUp"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method movingDown {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - allow movingDown"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method currentMoveEnded {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - correct angle, but movement not needed for current deltas so reseting movement angle"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method evade {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - evade"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method rotateLeft {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - rotating left"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method rotateRight {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - rotating right"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method handle {associatedAdvancedRTSGameLayer movementAngle} {
        [my jget logUtil] putF [[[[[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - movementAngle: "] append [$movementAngle jget name]] append [[my jget commonSeps] jget FORWARD_SLASH]] appendshort [jshort [$movementAngle getValue]]] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method noRotation {associatedAdvancedRTSGameLayer} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append " steering - Do not rotate"] toString] [self] [my jget TRACKTO_TURNTO]
    }
    

    method notOnPath {associatedAdvancedRTSGameLayer geographicMapCellHistory currentGeographicMapCellPosition pathList} {
        set stringUtil [::StringUtil::getInstance]
        [my jget logUtil] putF [[[[[[[[[::StringMaker new] append [$associatedAdvancedRTSGameLayer getName]] append [[::CommonSeps::getInstance] jget SPACE]] appendint [jint [$geographicMapCellHistory getTotalVisited]]] append [[::CommonSeps::getInstance] jget SPACE]] append [$stringUtil toString1 $currentGeographicMapCellPosition]] append " - trying to move but not on path: "] append [$stringUtil toString1 $pathList]] toString] [self] "turnTo"
    }
}

namespace eval ::RTSLayerSelectedLogHelper {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::RTSLayerSelectedLogHelper new]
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
        return [::RTSLayerSelectedLogHelper::staticGet_instanceC]
    }
}


