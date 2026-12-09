#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

if {[info object isa class ::VehicleLayerInterface]} {
    oo::define ::VehicleLayerInterface superclass ::JObject
} else {
oo::class create ::VehicleLayerInterface {
    superclass ::JObject
}
}

oo::define ::VehicleLayerInterface {
    method initDefaults_VehicleLayerInterface {} {
    }
    method initFields_VehicleLayerInterface {} {
        return
    }
    

    method getGameKeyEventList {} {
        ::error [jexception AbstractMethodError getGameKeyEventList]
    }
    

    method getSpeedBasicDecimal {} {
        ::error [jexception AbstractMethodError getSpeedBasicDecimal]
    }
    

    method isReadyForExplosion {} {
        ::error [jexception AbstractMethodError isReadyForExplosion]
    }
    

    method getRotationAnimationInterface {} {
        ::error [jexception AbstractMethodError getRotationAnimationInterface]
    }
    

    method setRotationAnimationInterface {animationInterface} {
        ::error [jexception AbstractMethodError setRotationAnimationInterface]
    }
    

    method isDestroyed {} {
        ::error [jexception AbstractMethodError isDestroyed]
    }
    

    method isFinish {} {
        ::error [jexception AbstractMethodError isFinish]
    }
    

    method getFinalPosition {} {
        ::error [jexception AbstractMethodError getFinalPosition]
    }
    

    method handleFinish {} {
        ::error [jexception AbstractMethodError handleFinish]
    }
    

    method getGeographicMapCellPositionTracking {} {
        ::error [jexception AbstractMethodError getGeographicMapCellPositionTracking]
    }
    

    method getGeographicMapCellHistoryArray {} {
        ::error [jexception AbstractMethodError getGeographicMapCellHistoryArray]
    }
    

    method setGeographicMapCellHistoryArray {geographicMapCellHistory} {
        ::error [jexception AbstractMethodError setGeographicMapCellHistoryArray]
    }
}
jregisterclass {org.allbinary.game.layer.VehicleLayerInterface} ::VehicleLayerInterface {::LayerInterface ::VehiclePropertiesCompositeInterface}

namespace eval ::VehicleLayerInterface {
}


