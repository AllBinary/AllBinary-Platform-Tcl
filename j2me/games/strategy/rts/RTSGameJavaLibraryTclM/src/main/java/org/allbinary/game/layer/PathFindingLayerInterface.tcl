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

if {[info object isa class ::PathFindingLayerInterface]} {
    oo::define ::PathFindingLayerInterface superclass ::JObject
} else {
oo::class create ::PathFindingLayerInterface {
    superclass ::JObject
}
}

oo::define ::PathFindingLayerInterface {
    method initDefaults_PathFindingLayerInterface {} {
    }
    method initFields_PathFindingLayerInterface {} {
        return
    }
    

    method getEndGeographicMapCellPositionList {} {
        ::error [jexception AbstractMethodError getEndGeographicMapCellPositionList]
    }
    

    method shouldHandleStartSameAsEnd {} {
        ::error [jexception AbstractMethodError shouldHandleStartSameAsEnd]
    }
    

    method getGeographicMapCellPositionArea {} {
        ::error [jexception AbstractMethodError getGeographicMapCellPositionArea]
    }
    

    method getHudPaintable {} {
        ::error [jexception AbstractMethodError getHudPaintable]
    }
    

    method handleCost {ownerLayer} {
        ::error [jexception AbstractMethodError handleCost]
    }
    

    method getParentLayer {} {
        ::error [jexception AbstractMethodError getParentLayer]
    }
    

    method getRTSLayer2LogHelper {} {
        ::error [jexception AbstractMethodError getRTSLayer2LogHelper]
    }
    
    method setTarget {args} {
        if {[llength $args] == 1} {
            lassign $args targetGameLayer
        ::error [jexception AbstractMethodError setTarget]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.PathFindingLayerInterface} ::PathFindingLayerInterface {::WaypointLayerInterface ::GameKeyEventSourceInterface ::GroupInterfaceCompositeInterface ::DestroyableInterface}

namespace eval ::PathFindingLayerInterface {
}


