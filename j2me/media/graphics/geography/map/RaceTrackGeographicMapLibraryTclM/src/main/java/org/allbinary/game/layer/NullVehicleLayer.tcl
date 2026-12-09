# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::NullVehicleLayer]} {
    oo::define ::NullVehicleLayer superclass ::JObject
} else {
oo::class create ::NullVehicleLayer {
    superclass ::JObject
}
}

oo::define ::NullVehicleLayer {
    method initDefaults_NullVehicleLayer {} {
    }
    method initFields_NullVehicleLayer {} {
        return
    }

    constructor {} {
        my initDefaults_NullVehicleLayer
        next
        my initFields_NullVehicleLayer
    }
    

    method getName {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGroupInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setPosition {x y z} {
        ::error [jexception RuntimeException {}]
    }
    

    method getHeight {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getWidth {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getHalfHeight {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getHalfWidth {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getXP {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getYP {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getZP {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getX2 {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getY2 {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getZ2 {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isVisible {} {
        ::error [jexception RuntimeException {}]
    }
    

    method moveDXYZ {dx dy dz} {
        ::error [jexception RuntimeException {}]
    }
    

    method setVisible {visible} {
        ::error [jexception RuntimeException {}]
    }
    

    method implmentsTickableInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method implmentsCollidableInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method implmentsGameInputInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method implmentsArtificialIntelligenceCompositeInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getType {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getVehicleProperties {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGameKeyEventList {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getSpeedBasicDecimal {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isReadyForExplosion {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getRotationAnimationInterface {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setRotationAnimationInterface {animationInterface} {
        ::error [jexception RuntimeException {}]
    }
    

    method isDestroyed {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isFinish {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getFinalPosition {} {
        ::error [jexception RuntimeException {}]
    }
    

    method handleFinish {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGeographicMapCellPositionTracking {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getGeographicMapCellHistoryArray {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setGeographicMapCellHistoryArray {geographicMapCellHistory} {
        ::error [jexception RuntimeException {}]
    }
    

    method paint {graphics} {
    }
    

    method paintThreed {graphics} {
    }
}
jregisterclass {org.allbinary.game.layer.NullVehicleLayer} ::NullVehicleLayer {::VehicleLayerInterface}

namespace eval ::NullVehicleLayer {
    variable NULL_VEHICLE_LAYERValue {}
    variable NULL_VEHICLE_LAYERSet 0
    proc staticGet_NULL_VEHICLE_LAYER {} {
        variable NULL_VEHICLE_LAYERValue
        variable NULL_VEHICLE_LAYERSet
        if {!$NULL_VEHICLE_LAYERSet} {
            set NULL_VEHICLE_LAYERSet 1
            set NULL_VEHICLE_LAYERValue [::NullVehicleLayer new]
        }
        return $NULL_VEHICLE_LAYERValue
    }
    proc staticSet_NULL_VEHICLE_LAYER {value} {
        variable NULL_VEHICLE_LAYERValue
        variable NULL_VEHICLE_LAYERSet
        set NULL_VEHICLE_LAYERSet 1
        set NULL_VEHICLE_LAYERValue $value
    }
}


