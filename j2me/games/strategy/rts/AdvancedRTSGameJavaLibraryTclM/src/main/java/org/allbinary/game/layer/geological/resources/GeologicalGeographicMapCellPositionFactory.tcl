# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

if {[info object isa class ::GeologicalGeographicMapCellPositionFactory]} {
    oo::define ::GeologicalGeographicMapCellPositionFactory superclass ::JObject
} else {
oo::class create ::GeologicalGeographicMapCellPositionFactory {
    superclass ::JObject
}
}

oo::define ::GeologicalGeographicMapCellPositionFactory {
    method initDefaults_GeologicalGeographicMapCellPositionFactory {} {
        my jset resourcePerMapCellType {}
    }
    method initFields_GeologicalGeographicMapCellPositionFactory {} {
        
        return
    }
    
    constructor {resourcePerMapCellType} {
        my initDefaults_GeologicalGeographicMapCellPositionFactory
        next
        my initFields_GeologicalGeographicMapCellPositionFactory
        my jset resourcePerMapCellType $resourcePerMapCellType
    }
    

    method getInstance {geographicMapInterface i_column i_row columns rows width height} {
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set resources [jint [expr {[[my jget resourcePerMapCellType] get [$tiledLayer getCell $i_column $i_row]] + [[::MyRandomFactory::getInstance] getAbsoluteNextInt 1000]}]]
        return [::GeologicalGeographicMapCellPosition new $i_column $i_row $columns $rows $width $height [::GeologicalResource new $resources]]
    }
}
jregisterclass {org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory} ::GeologicalGeographicMapCellPositionFactory {::GeographicMapCellPositionFactoryInterface}

namespace eval ::GeologicalGeographicMapCellPositionFactory {
}


