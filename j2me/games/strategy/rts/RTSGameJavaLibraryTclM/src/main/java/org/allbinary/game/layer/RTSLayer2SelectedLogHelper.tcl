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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSLayer2LogHelper}

if {[info object isa class ::RTSLayer2SelectedLogHelper]} {
    oo::define ::RTSLayer2SelectedLogHelper superclass ::RTSLayer2LogHelper
} else {
oo::class create ::RTSLayer2SelectedLogHelper {
    superclass ::RTSLayer2LogHelper
}
}

oo::define ::RTSLayer2SelectedLogHelper {
    method initFields_RTSLayer2SelectedLogHelper {} {
        my jset logUtil {}
        my jset TRACK_TO_FIRE_OR_MOVE {}
        my jset BUILDING_CHASE {}
        my jset logUtil [::LogUtil::getInstance]
        my jset TRACK_TO_FIRE_OR_MOVE "trackTo:fireOrMove"
        my jset BUILDING_CHASE "buildingChase"
        return
    }

    constructor {} {
        next
        my initFields_RTSLayer2SelectedLogHelper
    }
    
    

    method steeringUp {pathFindingLayerInterface} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " steering - Up"] toString] [self] [my jget TRACK_TO_FIRE_OR_MOVE]
    }
    

    method steeringFireOrStop {pathFindingLayerInterface} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " steering - Fire/All Stop"] toString] [self] [my jget TRACK_TO_FIRE_OR_MOVE]
    }
    

    method buildingAbove {pathFindingLayerInterface} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " Building Above"] toString] [self] [my jget BUILDING_CHASE]
    }
    

    method buildingChaseLeft {pathFindingLayerInterface angle} {
        [my jget logUtil] putF [[[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " steering - Going Left: "] appendint $angle] toString] [self] [my jget BUILDING_CHASE]
    }
    

    method buildingChaseRight {pathFindingLayerInterface angle} {
        [my jget logUtil] putF [[[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " steering - Going Right: "] appendint $angle] toString] [self] [my jget BUILDING_CHASE]
    }
    

    method buildingDown {pathFindingLayerInterface} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " Building Below"] toString] [self] [my jget BUILDING_CHASE]
    }
    

    method buildingChaseDown {pathFindingLayerInterface angle} {
        [my jget logUtil] putF [[[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " steering - Going Down: "] appendint $angle] toString] [self] [my jget BUILDING_CHASE]
    }
    

    method buildingChaseUp {pathFindingLayerInterface angle} {
        [my jget logUtil] putF [[[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " steering - Going Up: "] appendint $angle] toString] [self] [my jget BUILDING_CHASE]
    }
    

    method buildingLeft {pathFindingLayerInterface} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " Building Left"] toString] [self] [my jget BUILDING_CHASE]
    }
    

    method buildingRight {pathFindingLayerInterface} {
        [my jget logUtil] putF [[[[::StringMaker new] append [$pathFindingLayerInterface getName]] append " Building Right"] toString] [self] [my jget BUILDING_CHASE]
    }
}

namespace eval ::RTSLayer2SelectedLogHelper {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::RTSLayer2SelectedLogHelper new]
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
        return [::RTSLayer2SelectedLogHelper::staticGet_instanceC]
    }
}


