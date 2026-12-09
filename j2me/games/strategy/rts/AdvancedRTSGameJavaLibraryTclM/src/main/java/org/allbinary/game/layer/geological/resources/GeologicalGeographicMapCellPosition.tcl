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
# package org.allbinary.game.layer.geological.resources
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapCellPosition}

if {[info object isa class ::GeologicalGeographicMapCellPosition]} {
    oo::define ::GeologicalGeographicMapCellPosition superclass ::GeographicMapCellPosition
} else {
oo::class create ::GeologicalGeographicMapCellPosition {
    superclass ::GeographicMapCellPosition
}
}

oo::define ::GeologicalGeographicMapCellPosition {
    method initDefaults_GeologicalGeographicMapCellPosition {} {
        my jset geologicalResource {}
    }
    method initFields_GeologicalGeographicMapCellPosition {} {
        
        return
    }
    
    constructor {column row columns rows width height geologicalResource} {
        my initDefaults_GeologicalGeographicMapCellPosition
        next $column $row $columns $rows $width $height
        my initFields_GeologicalGeographicMapCellPosition
        my jset geologicalResource $geologicalResource
    }
    

    method getGeologicalResource {} {
        return [my jget geologicalResource]
    }
}
jregisterclass {org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition} ::GeologicalGeographicMapCellPosition

namespace eval ::GeologicalGeographicMapCellPosition {
}


