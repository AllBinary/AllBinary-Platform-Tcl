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

if {[info object isa class ::NonPlayerTopViewCharacterBehavior]} {
    oo::define ::NonPlayerTopViewCharacterBehavior superclass ::TopViewCharacterBehavior
} else {
oo::class create ::NonPlayerTopViewCharacterBehavior {
    superclass ::TopViewCharacterBehavior
}
}

oo::define ::NonPlayerTopViewCharacterBehavior {
    method initDefaults_NonPlayerTopViewCharacterBehavior {} {
        my variable geographicMapBehavior CLIFF
        set geographicMapBehavior {}
        set CLIFF {}
    }
    method initFields_NonPlayerTopViewCharacterBehavior {} {
        my jset geographicMapBehavior [::MultiGeographicMapBehavior new]
        my jset CLIFF [::BasicTerrainInfo new [[::AngleFactory::getInstance] jget DOWN]]
        return
    }

    constructor {} {
        my initDefaults_NonPlayerTopViewCharacterBehavior
        next
        my initFields_NonPlayerTopViewCharacterBehavior
    }
    
    method terrainEvent {args} {
        if {[llength $args] == 7} {
            lassign $args layer direction x y geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition
        set maxColumns [[[$geographicMapInterfaceArray get 0] getAllBinaryTiledLayer] getColumns]
        if {[expr {[expr {[$geographicMapCellPosition getColumn] > 0}] && [expr {[$geographicMapCellPosition getColumn] < $maxColumns}]}]} {
            set nextTerrainGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
            set geographicMapCellPositionFactory [[$geographicMapInterfaceArray get 0] getGeographicMapCellPositionFactory]
            if {[expr {$direction eq [[::DirectionFactory::getInstance] jget LEFT]}]} {
                set nextTerrainGeographicMapCellPosition [$geographicMapCellPositionFactory getAt [jint [expr {[$geographicMapCellPosition getColumn] - 1}]] [$geographicMapCellPosition getRow]]
            } elseif {[expr {$direction eq [[::DirectionFactory::getInstance] jget RIGHT]}]} {
                set nextTerrainGeographicMapCellPosition [$geographicMapCellPositionFactory getAt [jint [expr {[$geographicMapCellPosition getColumn] + 1}]] [$geographicMapCellPosition getRow]]
            }
            [my jget geographicMapBehavior] getCellTypeAt $geographicMapInterfaceArray $geographicMapCellTypeArray $nextTerrainGeographicMapCellPosition
            set hasSolidBlock [my hasSolidBlock $geographicMapInterfaceArray $geographicMapCellTypeArray]
            if {[expr {!$hasSolidBlock}]} {
                set terrainEvent [[::TerrainEventCircularStaticPool::getInstance] getNext [my jget CLIFF]]
                [::TerrainEventHandler::getInstance $layer] fireEvent $terrainEvent
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method terrainMove {layer geographicMapInterfaceArray x y} {
        $layer moveDXY $x $y
    }
}
jregisterclass {org.allbinary.game.behavior.topview.NonPlayerTopViewCharacterBehavior} ::NonPlayerTopViewCharacterBehavior

namespace eval ::NonPlayerTopViewCharacterBehavior {
}


