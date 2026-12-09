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
# package org.allbinary.game.behavior.topview.placement

if {[info object isa class ::TileMapPlacementVisitor]} {
    oo::define ::TileMapPlacementVisitor superclass ::JObject
} else {
oo::class create ::TileMapPlacementVisitor {
    superclass ::JObject
}
}

oo::define ::TileMapPlacementVisitor {
    method initDefaults_TileMapPlacementVisitor {} {
    }
    method initFields_TileMapPlacementVisitor {} {
        return
    }

    constructor {} {
        my initDefaults_TileMapPlacementVisitor
        next
        my initFields_TileMapPlacementVisitor
    }
    

    method visit {lastMap mapData} {
    }
}
jregisterclass {org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor} ::TileMapPlacementVisitor

namespace eval ::TileMapPlacementVisitor {
}


