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
# package org.allbinary.game.behavior.topview
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TopViewCharacterBehavior}

if {[info object isa class ::PlayerTopViewCharacterBehavior]} {
    oo::define ::PlayerTopViewCharacterBehavior superclass ::TopViewCharacterBehavior
} else {
oo::class create ::PlayerTopViewCharacterBehavior {
    superclass ::TopViewCharacterBehavior
}
}

oo::define ::PlayerTopViewCharacterBehavior {
    method initDefaults_PlayerTopViewCharacterBehavior {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PlayerTopViewCharacterBehavior {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_PlayerTopViewCharacterBehavior
        next
        my initFields_PlayerTopViewCharacterBehavior
    }
    

    method terrainEvent {layer direction x y geographicMapInterfaceArray geographicMapCellPosition} {
        [::TrackingEventHandler::getInstance] fireEvent [[::TrackingEventCircularStaticPool::getInstance] getNextInstance $layer]
    }
    

    method terrainMove {layer geographicMapInterfaceArray x y} {
        set basicGeographicMapUtil [::BasicGeographicMapUtil::getInstance]
        $basicGeographicMapUtil setPosition $geographicMapInterfaceArray $x $y
    }
    

    method moveIfOnScreen {layer ax ay} {
    }
    

    method isTiledLayerMoveable {terrainTiledLayer x y} {
        return [expr {[expr {[expr {[jint [expr {[$terrainTiledLayer getXP] + [[::DisplayInfoSingleton::getInstance] getLastWidth]}]] < [$terrainTiledLayer getWidth]}] || [expr {$x < 0}]}] && [expr {[expr {[$terrainTiledLayer getXP] > 0}] || [expr {$x > 0}]}]}]
    }
}
jregisterclass {org.allbinary.game.behavior.topview.PlayerTopViewCharacterBehavior} ::PlayerTopViewCharacterBehavior

namespace eval ::PlayerTopViewCharacterBehavior {
}


