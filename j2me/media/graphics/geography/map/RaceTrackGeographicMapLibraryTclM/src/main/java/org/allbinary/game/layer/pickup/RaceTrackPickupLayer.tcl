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
# package org.allbinary.game.layer.pickup
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PickupLayer}

if {[info object isa class ::RaceTrackPickupLayer]} {
    oo::define ::RaceTrackPickupLayer superclass ::PickupLayer
} else {
oo::class create ::RaceTrackPickupLayer {
    superclass ::PickupLayer
}
}

oo::define ::RaceTrackPickupLayer {
    method initDefaults_RaceTrackPickupLayer {} {
        my variable viewPositionEventHandler
        set viewPositionEventHandler {}
    }
    method initFields_RaceTrackPickupLayer {} {
        my jset viewPositionEventHandler [::ViewPositionEventHandler::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_RaceTrackPickupLayer
        next [::RaceTrackPickupLayer::staticGet_NAME] [::RemoteInfo::staticGet_REMOTE_INFO] 0 [::CountedPickedUpLayerInterfaceFactory::staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY] [[::NullAnimationFactory::getFactoryInstance] getInstance 0] [::Rectangle new [[::PointFactory::getInstance] jget ZERO_ZERO] 0 0] [::TileLayerPositionIntoViewPosition new]
        my initFields_RaceTrackPickupLayer
    }
    

    method setTiledLayer {tiledLayer} {
        set viewPosition [my getViewPosition]
        $viewPosition setTiledLayer $tiledLayer
        [my jget viewPositionEventHandler] addListener [self]
    }
    

    method setDestroyed {destroyed} {
        my [jsupermethod [self class] setDestroyed] $destroyed
        if {[my isDestroyed]} {
            [my jget viewPositionEventHandler] removeListener [self]
        }
    }
}
jregisterclass {org.allbinary.game.layer.pickup.RaceTrackPickupLayer} ::RaceTrackPickupLayer

namespace eval ::RaceTrackPickupLayer {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "RaceTrackPickupLayer"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


