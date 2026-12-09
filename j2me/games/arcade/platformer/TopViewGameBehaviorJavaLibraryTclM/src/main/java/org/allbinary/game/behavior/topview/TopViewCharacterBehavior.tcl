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

if {[info object isa class ::TopViewCharacterBehavior]} {
    oo::define ::TopViewCharacterBehavior superclass ::JObject
} else {
oo::class create ::TopViewCharacterBehavior {
    superclass ::JObject
}
}

oo::define ::TopViewCharacterBehavior {
    method initDefaults_TopViewCharacterBehavior {} {
    }
    method initFields_TopViewCharacterBehavior {} {
        return
    }

    constructor {} {
        my initDefaults_TopViewCharacterBehavior
        next
        my initFields_TopViewCharacterBehavior
    }
    

    method terrainEvent {layer direction x y geographicMapInterfaceArray geographicMapCellPosition} {
    }
    

    method terrainMove {layer geographicMapInterfaceArray x y} {
    }
    

    method hasSolidBlock {geographicMapInterfaceArray geographicMapCellTypeArray} {
        set size [$geographicMapInterfaceArray length]
        set basicTopViewGeographicMapCellTypeFactory {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set basicTopViewGeographicMapCellTypeFactory [[$geographicMapInterfaceArray get $index] getGeographicMapCellTypeFactory]
            if {[[$basicTopViewGeographicMapCellTypeFactory jget BLOCK_CELL_TYPE] isType [$geographicMapCellTypeArray get $index]]} {
                return true
            }
        }
        return false
    }
}
jregisterclass {org.allbinary.game.behavior.topview.TopViewCharacterBehavior} ::TopViewCharacterBehavior

namespace eval ::TopViewCharacterBehavior {
}


