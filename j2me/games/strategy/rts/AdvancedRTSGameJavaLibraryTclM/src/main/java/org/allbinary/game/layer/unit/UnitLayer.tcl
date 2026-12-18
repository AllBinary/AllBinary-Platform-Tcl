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
# package org.allbinary.game.layer.unit
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AdvancedRTSGameLayer}

if {[info object isa class ::UnitLayer]} {
    oo::define ::UnitLayer superclass ::AdvancedRTSGameLayer
} else {
oo::class create ::UnitLayer {
    superclass ::AdvancedRTSGameLayer
}
}

oo::define ::UnitLayer {
    method initDefaults_UnitLayer {} {
        my variable basicColorFactory groupCommonFactory layerPartialCellPositionsUtil layerDistanceUtil angleFactory cellPositionFactory maxResourceLoad vehicleProperties accelerationBasicDecimal decelerationBasicDecimal trackingEvent damageFloaters damageFloatersPaintableInterface healthBar moveSoundInterface initResourceAnimation resourceAnimation initPathAnimation pathAnimation captionAnimationHelper decalAnimation waypointLayerInterfaceFactoryInterface resourceLoad weaponRange rtsLogHelper rotationAnimationInterfaceP movementAngle steeringInsideGeographicMapCellPosition sensorGeographicMapCellPositionList CAPITAL_EVENT
        set basicColorFactory {}
        set groupCommonFactory {}
        set layerPartialCellPositionsUtil {}
        set layerDistanceUtil {}
        set angleFactory {}
        set cellPositionFactory {}
        set maxResourceLoad 0
        set vehicleProperties {}
        set accelerationBasicDecimal {}
        set decelerationBasicDecimal {}
        set trackingEvent {}
        set damageFloaters {}
        set damageFloatersPaintableInterface {}
        set healthBar {}
        set moveSoundInterface {}
        set initResourceAnimation {}
        set resourceAnimation {}
        set initPathAnimation {}
        set pathAnimation {}
        set captionAnimationHelper {}
        set decalAnimation {}
        set waypointLayerInterfaceFactoryInterface {}
        set resourceLoad 0
        set weaponRange 0
        set rtsLogHelper {}
        set rotationAnimationInterfaceP {}
        set movementAngle {}
        set steeringInsideGeographicMapCellPosition {}
        set sensorGeographicMapCellPositionList {}
        set CAPITAL_EVENT {}
    }
    method initFields_UnitLayer {} {
        my jset basicColorFactory [::BasicColorFactory::getInstance]
        my jset groupCommonFactory [::GroupCommonFactory::getInstance]
        my jset layerPartialCellPositionsUtil [::LayerPartialCellPositionsUtil::getInstance]
        my jset layerDistanceUtil [::LayerDistanceUtil::getInstance]
        my jset angleFactory [::AngleFactory::getInstance]
        my jset cellPositionFactory [::CellPositionFactory::getInstance]
        
        
        my jset accelerationBasicDecimal [::BasicDecimal new 1600]
        my jset decelerationBasicDecimal [::BasicDecimal new [expr {-1000}]]
        
        
        
        
        
        
        my jset resourceAnimation [[::NullIndexedAnimationFactory::getFactoryInstance] getInstance 0]
        
        my jset pathAnimation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        my jset captionAnimationHelper [::CaptionAnimationHelper new [[[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] get [[::LayerCaptionResources::getInstance] jget RESOURCE]] getInstance 0] [expr {-23}] [expr {-25}] 6 0]
        
        
        my jset resourceLoad 0
        
        my jset rtsLogHelper [::RTSLayerLogHelper::getInstance]
        
        my jset movementAngle [[my jget angleFactory] jget NOT_ANGLE]
        my jset steeringInsideGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset sensorGeographicMapCellPositionList [::BasicArrayListD new]
        my jset CAPITAL_EVENT [::CapitalEvent new [self]]
        return
    }
    
    constructor {remoteInfo parentLayer advancedRTSProperties groupInterface rootName name vehicleProperties healthInterface maxResourceLoad moveSoundInterface waypointLayerInterfaceFactoryInterface animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface decalAnimationInterfaceFactoryInterface resourceAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle direction x y z viewPosition} {
        my initDefaults_UnitLayer
        next $remoteInfo $parentLayer $advancedRTSProperties $groupInterface $rootName $name $healthInterface [::WaypointRTSFormInput new $groupInterface true] $animationInterfaceFactoryInterface $emptyAnimationInterfaceFactoryInterface $baseAnimationInterfaceFactoryInterface $buildAnimationInterfaceFactoryInterface $verticleBuildAnimationInterfaceFactoryInterface $proceduralAnimationInterfaceFactoryInterface $rectangle $x $y $viewPosition
        my initFields_UnitLayer
        my setCollidableInferface [::CollidableUnitBehavior new true]
        my jset waypointLayerInterfaceFactoryInterface $waypointLayerInterfaceFactoryInterface
        my jset maxResourceLoad [junbox $maxResourceLoad shortValue]
        my jset moveSoundInterface $moveSoundInterface
        if {[[::Features::getInstance] isFeature [[::GameFeatureFactory::getInstance] jget DAMAGE_FLOATERS]]} {
            my jset damageFloaters [::PtsDamageFloaters new [self]]
            my jset damageFloatersPaintableInterface [my jget damageFloaters]
        } else {
            my jset damageFloatersPaintableInterface [::NullPaintable::getInstance]
            my jset damageFloaters [::DamageFloaters new]
        }
        if {[[::Features::getInstance] isFeature [[::GameFeatureFactory::getInstance] jget HEALTH_BARS]]} {
            my jset healthBar [::HealthBar new [self] [my getHealthInterface] [::HealthBarTwodAnimation new [self] [[::BasicHudFactory::getInstance] jget BOTTOMLEFT]] [expr {-1}]]
        } else {
            my jset healthBar [::NullPaintable::getInstance]
        }
        my jset decalAnimation [$decalAnimationInterfaceFactoryInterface getInstance 0]
        my jset initResourceAnimation [$resourceAnimationInterfaceFactoryInterface getInstance 0]
        [my jget initResourceAnimation] setFrameByDirection $direction
        [my jget decalAnimation] setFrameByDirection $direction
        my jset rotationAnimationInterfaceP [my jget indexedButShouldBeRotationAnimationInterface]
        [my jget rotationAnimationInterfaceP] setFrameByDirection $direction
        my setMaxLevel 12
        my jset vehicleProperties $vehicleProperties
        my jset trackingEvent [::TrackingEvent new [self]]
        my jset initPathAnimation [::PathAnimation new [self] [::LinePathRelativeAnimation::getInstance]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        [my jget initPathAnimation] setAllBinaryGameLayerManager $allBinaryGameLayerManager
    }
    

    method updateWaypointBehavior {geographicMapInterface} {
        set hashtable [[::StdUtil::getInstance] createHashtable]
        $hashtable put [[my jget groupCommonFactory] jget ID] [my getGroupInterface]
        $hashtable put [::Layer::staticGet_ID] [self]
        $hashtable put [::AllBinaryGameLayerManager::staticGet_ID] [my jget allBinaryGameLayerManagerP]
        my setWaypointBehavior [::UnitWaypointBehavior2 new [self] [[my jget waypointLayerInterfaceFactoryInterface] getNextInstance $hashtable [my jget x] [my jget y] [my jget z]]]
        set features [::Features::getInstance]
        set waypoint [expr {[::J2MEUtil::isHTML] ? [::MultipassNoCacheWaypoint new [self] [::AttackSound::getInstance]] : [::NoCacheWaypoint new [self] [::AttackSound::getInstance]]}]
        [my getWaypointBehavior] setWaypoint $waypoint
        my [jsupermethod [self class] updateWaypointBehavior] $geographicMapInterface
        my initRangeHack
    }
    

    method construct {rtsPlayerLayerInterface} {
        my [jsupermethod [self class] construct] $rtsPlayerLayerInterface
        [::TrackingEventHandler::getInstance] addListenerInterface [self]
        [::WaypointEventHandlerFactory::getInstance [[my getGroupInterface] get 0]] addListenerInterface [my getUnitWaypointBehavior]
        [::BuildingEventHandler::getInstance] addListenerInterface [self]
        [my getUnitWaypointBehavior] setCurrentPathGeographicMapCellPosition [my getCurrentGeographicMapCellPosition]
        my updateSensorGeographicMapCellPositionList
        [my getUnitWaypointBehavior] setLastPathGeographicMapCellPosition [[my getUnitWaypointBehavior] getCurrentPathGeographicMapCellPosition]
    }
    

    method updateSensorGeographicMapCellPositionList {} {
        my variable sensorGeographicMapCellPositionList
        if {[[::VisibleCellPositionsSingleton::getInstance] shouldProcess]} {
            set currentGeographicMapCellPosition [my getCurrentGeographicMapCellPosition]
            $sensorGeographicMapCellPositionList clear
            $sensorGeographicMapCellPositionList add $currentGeographicMapCellPosition
            set sensorRange [jint [expr {[my jget weaponRange] * [::UnitLayer::staticGet_SENSOR_RANGE_MULTIPLIER]}]]
            set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
            set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
            set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
            set totalCells [jdiv [jdiv $sensorRange [$tiledLayer getCellHeight]] 2]
            set geographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
            set column [$currentGeographicMapCellPosition getColumn]
            set row [$currentGeographicMapCellPosition getRow]
            set lastColumn [jint [expr {$column + $totalCells}]]
            set lastRow [jint [expr {$row + $totalCells}]]
            if {[expr {$lastColumn > [$tiledLayer getColumns]}]} {
                set lastColumn [$tiledLayer getColumns]
            }
            if {[expr {$lastRow > [$tiledLayer getRows]}]} {
                set lastRow [$tiledLayer getRows]
            }
            set firstColumn [jint [expr {$column - $totalCells}]]
            set firstRow [jint [expr {$row - $totalCells}]]
            if {[expr {$firstColumn < 0}]} {
                set firstColumn 0
            }
            if {[expr {$firstRow < 0}]} {
                set firstRow 0
            }
            for {set index [jint [expr {$lastColumn - 1}]]} {[expr {$index >= $firstColumn}]} {jpostincr index -1} {
                for {set index2 [jint [expr {$lastRow - 1}]]} {[expr {$index2 >= $firstRow}]} {jpostincr index2 -1} {
                    set geographicMapCellPosition [$geographicMapCellPositionFactory getAt $index $index2]
                    if {[expr {![$sensorGeographicMapCellPositionList contains $geographicMapCellPosition]}]} {
                        $sensorGeographicMapCellPositionList add $geographicMapCellPosition
                    }
                }
            }
        }
    }
    

    method getSensorGeographicMapCellPositionList {} {
        return [my jget sensorGeographicMapCellPositionList]
    }
    
    method select {args} {
        if {[llength $args] == 0} {
        my jset pathAnimation [my jget initPathAnimation]
        my [jsupermethod [self class] select]
            return
        }
        return [next {*}$args]
    }
    
    method deselect {args} {
        if {[llength $args] == 0} {
        my jset pathAnimation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        my [jsupermethod [self class] deselect]
            return
        }
        return [next {*}$args]
    }
    

    method setSelected {selected} {
        my variable rtsLogHelper
        my [jsupermethod [self class] setSelected] $selected
        if {$selected} {
            if {[my jget debug]} {
                my jset rtsLogHelper [::RTSLayerSelectedLogHelper::getInstance]
            }
            my jset rtsLayer2LogHelper [::RTSLayer2SelectedLogHelper::getInstance]
        } else {
            if {[my jget debug]} {
                my jset rtsLogHelper [::RTSLayerLogHelper::getInstance]
            }
            my jset rtsLayer2LogHelper [::RTSLayer2LogHelper::getInstance]
        }
    }
    
    method setClosestGeographicMapCellHistory {args} {
        if {[llength $args] == 1} {
            lassign $args pathsList
        [my jget rtsLogHelper] setClosestGeographicMapCellHistory [self] $pathsList
        set closestIndex [expr {-1}]
        set shortestDistance [::Integer::staticGet_MAX_VALUE]
        set currentDistance [::Integer::staticGet_MAX_VALUE]
        for {set index [jint [expr {[$pathsList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set geographicMapCellPositionBasicArrayList [$pathsList get $index]
            set geographicMapCellPosition [$geographicMapCellPositionBasicArrayList get [jint [expr {[$geographicMapCellPositionBasicArrayList size] - 1}]]]
            set currentDistance [[my jget layerDistanceUtil] getDistanceAt [self] [$geographicMapCellPosition getMidPoint]]
            if {[expr {$currentDistance < $shortestDistance}]} {
                set shortestDistance $currentDistance
                set closestIndex $index
            }
        }
        if {[expr {$closestIndex >= 0}]} {
            set geographicMapCellPositionBasicArrayList [$pathsList get $closestIndex]
            set geographicMapCellPosition [$geographicMapCellPositionBasicArrayList get 0]
            my teleportTo $geographicMapCellPosition
        }
            return
        }
        return [next {*}$args]
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args geographicMapCellHistory geographicMapCellPositionBasicArrayList
        $geographicMapCellHistory trackAll $geographicMapCellPositionBasicArrayList
            return
        }
        return [next {*}$args]
    }
    

    method onMovement {trackingEvent} {
        try {
            set layerInterface [$trackingEvent getLayerInterface]
            if {[expr {[[$layerInterface getGroupInterface] get 0] != [[my getGroupInterface] get 0]}]} {
                [[my getUnitWaypointBehavior] getPossibleTargetList] add $layerInterface
                $layerInterface onMovementFound [my getTrackingEvent]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "onMovement" $e
        }
    }
    

    method onMovementFound {trackingEvent} {
        set layerInterface [$trackingEvent getLayerInterface]
        if {[expr {[[$layerInterface getGroupInterface] get 0] != [[my getGroupInterface] get 0]}]} {
            [[my getUnitWaypointBehavior] getPossibleTargetList] add $layerInterface
        }
    }
    

    method initRangeHack {} {
        my variable basicColorFactory weaponRange
        set basicWeaponPart [[my getPartInterfaceArray] get 0]
        set weaponProperties [$basicWeaponPart getWeaponProperties]
        my jset weaponRange [$weaponProperties getRange]
        my jset initRangeAnimation [::AdjustedCircleAnimation::createW $weaponRange $weaponRange [my getWidth] [$basicColorFactory jget GREEN]]
        set sensorRange [jint [expr {$weaponRange * [::UnitLayer::staticGet_SENSOR_RANGE_MULTIPLIER]}]]
        my jset initSensorRangeAnimation [::AdjustedCircleAnimation::createW $sensorRange $sensorRange [my getWidth] [$basicColorFactory jget RED]]
        [my getUnitWaypointBehavior] initRange $weaponRange
        [my jget fireTimeHelper] jset delay [jint [$weaponProperties getReloadTime]]
    }
    

    method processBuiltTick {allBinaryLayerManager} {
        if {[expr {![[my getHealthInterface] isAlive]}]} {
            if {[my isReadyForExplosion]} {
                set currentFrame [[my jget destroyAnimationInterface] getFrame]
                set size [expr {[[my jget destroyAnimationInterface] getSize] - 1}]
                if {[expr {$currentFrame == $size}]} {
                    if {[expr {![[my getHealthInterface] isAlive]}]} {
                        my setDestroyed true
                    }
                } else {
                    [my jget destroyAnimationInterface] nextFrame
                }
            } else {
                my setAnimationInterface [my jget destroyAnimationInterface]
                [::SecondaryPlayerQueueFactory::getInstance] add [::ExplosionBasicSound::getInstance]
                [my jget shakeListener] onSmallShakeEvent
                [my jget vibration] vibrate [my jget duration] 0 0
                my setReadyForExplosion true
            }
        } else {
            my [jsupermethod [self class] processBuiltTick] $allBinaryLayerManager
        }
        [my jget captionAnimationHelper] tick
        [my getUnitWaypointBehavior] processTick $allBinaryLayerManager
    }
    

    method teleportTo {geographicMapCellPosition} {
        set point [$geographicMapCellPosition getMidPoint]
        my setPosition [jint [expr {[$point getX] - [my getHalfWidth]}]] [jint [expr {[$point getY] - [my getHalfHeight]}]] [my jget z]
    }
    

    method getCurrentGeographicMapCellPosition {} {
        set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set geographicMapCellPosition [$geographicMapInterface getCellPositionAtXY [expr {[my jget x] + [my getHalfWidth]}] [expr {[my jget y] + [my getHalfHeight]}]]
        set raceTrackGeographicMap $geographicMapInterface
        if {[expr {![$raceTrackGeographicMap isValid $geographicMapCellPosition]}]} {
            ::error [jexception Exception [string cat "Position is not really on the map: " [jstr $geographicMapCellPosition]]]
        }
        return $geographicMapCellPosition
    }
    

    method fire {layerManager gameKeyEvent} {
        if {[[my jget fireTimeHelper] isTimeTNT]} {
            my fireAll $layerManager
        } else {
            my reload
        }
    }
    

    method left {} {
        [my jget initResourceAnimation] previousRotation
        [my jget decalAnimation] previousRotation
        [my jget rotationAnimationInterfaceP] previousRotation
    }
    

    method right {} {
        [my jget initResourceAnimation] nextRotation
        [my jget decalAnimation] nextRotation
        [my jget rotationAnimationInterfaceP] nextRotation
    }
    

    method down {} {
        set velocityProperties [[my getVehicleProperties] getVelocityProperties]
        if {[expr {![$velocityProperties isOverXYMaxForwardVelocity]}]} {
            my accelerate [my jget decelerationBasicDecimal]
        }
    }
    

    method up {} {
        set velocityProperties [[my getVehicleProperties] getVelocityProperties]
        if {[expr {![$velocityProperties isOverXYMaxForwardVelocity]}]} {
            my accelerate [my jget accelerationBasicDecimal]
        }
    }
    

    method initInputProcessors {} {
        [my jget inputProcessorArray] set [::Canvas::staticGet_RIGHT] [::SpecialRightGameInputProcessor new [self]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_LEFT] [::SpecialLeftGameInputProcessor new [self]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_KEY_NUM0] [::SpecialFireGameInputProcessor new [self]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_KEY_POUND] [[my jget inputProcessorArray] get [::Canvas::staticGet_KEY_NUM0]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_DOWN] [::SpecialDownGameInputProcessor new [self]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_UP] [::SpecialUpGameInputProcessor new [self]]
        my [jsupermethod [self class] initInputProcessors]
    }
    

    method processInput {layerManager} {
        set list [my getGameKeyEventList]
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set anyType [$list get $index]
            set key [::GameKeyEventUtil::getKey $anyType]
            [[my jget inputProcessorArray] get $key] processEvent $layerManager [::GameKeyEvent::staticGet_NONE]
        }
        $list clear
        my groundFriction
        my move
    }
    

    method accelerate {accelerate} {
        [[my getVehicleProperties] getVelocityProperties] addVelocityi [$accelerate getUnscaled] [jint [[[my jget rotationAnimationInterfaceP] getAngleInfoP] getAngle]] 90
    }
    

    method fireAll {layerManager} {
        set angleInfo [[my jget rotationAnimationInterfaceP] getAngleInfoP]
        set angle [jint [expr {[$angleInfo getAngle] + [my jget slightAngle]}]]
        [my jget hashtable] put [[::SmallIntegerSingletonFactory::getInstance] getAt 1] [[::SmallIntegerSingletonFactory::getInstance] getAt [jint [[[::AngleFactory::getInstance] getAt $angle] getValue]]]
        set salvoInterface [[my getPartInterfaceArray] get 0]
        $salvoInterface process $layerManager [jshort $angle] [jshort 90]
    }
    
    method downgrade {args} {
        if {[llength $args] == 0} {
        if {[expr {[my getLevel] > 1}]} {
            my [jsupermethod [self class] downgrade]
        }
            return
        }
        return [next {*}$args]
    }
    
    method upgrade {args} {
        if {[llength $args] == 0} {
        my [jsupermethod [self class] upgrade]
        my initRangeHack
            return
        }
        return [next {*}$args]
    }
    

    method groundFriction {} {
        set vehicleFrictionProperties [[my getVehicleProperties] getVehicleFrictionProperties]
        [[my getVehicleProperties] getVehicleFrictionProperties] friction [[my getVehicleProperties] getVelocityProperties] [$vehicleFrictionProperties getTireFrictionNominator]
    }
    
    method trackTo {args} {
        if {[llength $args] == 1} {
            lassign $args reason
        set waypointBehaviorBase [my jget waypointBehaviorBase]
        set nextUnvisitedPathGeographicMapCellPosition [$waypointBehaviorBase getNextUnvisitedPathGeographicMapCellPosition]
        set point [$nextUnvisitedPathGeographicMapCellPosition getMidPoint]
        set dx [jint [expr {[jint [expr {[my getXP] + [my getHalfWidth]}]] - [$point getX]}]]
        set dy [jint [expr {[jint [expr {[my getYP] + [my getHalfHeight]}]] - [$point getY]}]]
        [my jget rtsLogHelper] trackTo [self] $nextUnvisitedPathGeographicMapCellPosition $dx $dy $reason
        my trackToDXY $dx $dy
            return
        }
        return [next {*}$args]
    }
    

    method trackToDXY {dx dy} {
        set angleOfTarget 0
        my trackToDXYTargetAngle $dx $dy $angleOfTarget
    }
    
    method turnTo {args} {
        if {[llength $args] == 3} {
            lassign $args dx dy targetAngle
        my variable angleFactory rtsLogHelper movementAngle
        set waypointBehaviorBase [my jget waypointBehaviorBase]
        set nextUnvisitedPathGeographicMapCellPosition [$waypointBehaviorBase getNextUnvisitedPathGeographicMapCellPosition]
        set evading false
        if {[expr {[[my getUnitWaypointBehavior] getSensorAction] == [[::SensorActionFactory::getInstance] jget EVADE]}]} {
            $rtsLogHelper evade [self]
            set evading true
            set targetAngle [jint [expr {$targetAngle + 180}]]
        }
        set angleInfo [[my jget rotationAnimationInterfaceP] getAngleInfoP]
        set angle [[::FrameUtil::getInstance] adjustAngleToFrameAngle [jint [expr {[jint [$angleInfo getAngle]] - 270}]]]
        $rtsLogHelper turnTo [self] $dx $dy $angleInfo $angle $movementAngle $evading $targetAngle
        set gameKeyEventFactory [::GameKeyEventFactory::getInstance]
        if {[expr {[expr {$dx == 0}] && [expr {$dy == 0}]}]} {
            $rtsLogHelper doneMoving [self]
            return true
        } elseif {[expr {[jint [$movementAngle getValue]] == $angle}]} {
            if {[expr {[expr {$dx > 0}] && [expr {$movementAngle eq [$angleFactory jget LEFT]}]}]} {
                $rtsLogHelper movingLeft [self]
                return false
            }
            if {[expr {[expr {$dx < 0}] && [expr {$movementAngle eq [$angleFactory jget RIGHT]}]}]} {
                $rtsLogHelper movingRight [self]
                return false
            }
            if {[expr {[expr {$dy > 0}] && [expr {$movementAngle eq [$angleFactory jget UP]}]}]} {
                $rtsLogHelper movingUp [self]
                return false
            }
            if {[expr {[expr {$dy < 0}] && [expr {$movementAngle eq [$angleFactory jget DOWN]}]}]} {
                $rtsLogHelper movingDown [self]
                return false
            }
            $rtsLogHelper currentMoveEnded [self]
            if {[expr {[expr {$movementAngle eq [$angleFactory jget LEFT]}] || [expr {$movementAngle eq [$angleFactory jget RIGHT]}]}]} {
                my handleDeltalY $dx $dy
            } elseif {[expr {[expr {$movementAngle eq [$angleFactory jget UP]}] || [expr {$movementAngle eq [$angleFactory jget DOWN]}]}]} {
                my handleDeltalX $dx $dy
            }
            return true
        } else {
            if {[expr {$nextUnvisitedPathGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
                if {[expr {[my jget steeringInsideGeographicMapCellPosition] ne $nextUnvisitedPathGeographicMapCellPosition}]} {
                    if {[expr {[expr {[expr {abs($dx)}] > [expr {abs($dy)}]}] && [expr {$dy != 0}]}]} {
                        my handleDeltalY $dx $dy
                    } elseif {[expr {$dx != 0}]} {
                        my handleDeltalX $dx $dy
                    } else {
                        my handleDeltalY $dx $dy
                    }
                }
                set deltaAngle2 [expr {[$movementAngle getValue] - $angle}]
                if {[expr {$deltaAngle2 > 0}]} {
                    $rtsLogHelper rotateRight [self]
                    [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_RIGHT]]
                } else {
                    $rtsLogHelper rotateLeft [self]
                    [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_LEFT]]
                }
                return true
            } else {
                $rtsLogHelper noRotation [self]
            }
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method handleDeltalX {dx dy} {
        my variable angleFactory movementAngle steeringInsideGeographicMapCellPosition
        set waypointBehaviorBase [my jget waypointBehaviorBase]
        set nextUnvisitedPathGeographicMapCellPosition [$waypointBehaviorBase getNextUnvisitedPathGeographicMapCellPosition]
        if {[expr {$dx > 0}]} {
            my jset movementAngle [$angleFactory jget LEFT]
            my jset steeringInsideGeographicMapCellPosition $nextUnvisitedPathGeographicMapCellPosition
        } else {
            my jset movementAngle [$angleFactory jget RIGHT]
            my jset steeringInsideGeographicMapCellPosition $nextUnvisitedPathGeographicMapCellPosition
        }
        [my jget rtsLogHelper] handle [self] $movementAngle
    }
    

    method handleDeltalY {dx dy} {
        my variable angleFactory movementAngle steeringInsideGeographicMapCellPosition
        set waypointBehaviorBase [my jget waypointBehaviorBase]
        set nextUnvisitedPathGeographicMapCellPosition [$waypointBehaviorBase getNextUnvisitedPathGeographicMapCellPosition]
        if {[expr {$dy > 0}]} {
            my jset movementAngle [$angleFactory jget UP]
            my jset steeringInsideGeographicMapCellPosition $nextUnvisitedPathGeographicMapCellPosition
        } else {
            my jset movementAngle [$angleFactory jget DOWN]
            my jset steeringInsideGeographicMapCellPosition $nextUnvisitedPathGeographicMapCellPosition
        }
        [my jget rtsLogHelper] handle [self] $movementAngle
    }
    

    method trackToDXYTargetAngle {dx dy targetAngle} {
        set list [[my getUnitWaypointBehavior] getSteeringVisitorList]
        if {[expr {[$list size] > 0}]} {
            for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set steeringVisitor [$list get $index]
                set anyType [$steeringVisitor visit [self]]
                if {[expr {$anyType eq {}}]} {
                    $list removeAt $index
                }
            }
            my fireOrMove
        } elseif {[expr {![my turnTo $dx $dy $targetAngle]}]} {
            my fireOrMove
        }
    }
    

    method fireOrMove {} {
        my variable basicColorFactory captionAnimationHelper
        set gameKeyEventFactory [::GameKeyEventFactory::getInstance]
        if {[[my getUnitWaypointBehavior] needToMove]} {
            [my jget rtsLayer2LogHelper] steeringUp [self]
            if {[expr {[my jget showMoreCaptionStates] && [expr {![$captionAnimationHelper isShowing]}]}]} {
                $captionAnimationHelper update [::UnitLayer::staticGet_MOVE] [$basicColorFactory jget GREEN]
            }
            [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_UP]]
        } else {
            $captionAnimationHelper update [[::CommonPhoneStrings::getInstance] jget FIRE] [$basicColorFactory jget RED]
            [my jget rtsLayer2LogHelper] steeringFireOrStop [self]
            my allStop
            [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_KEY_NUM0]]
            [::TrackingEventHandler::getInstance] fireEvent [my getTrackingEvent]
        }
    }
    
    method move {args} {
        if {[llength $args] == 0} {
        try {
            set velocityProperties [[my getVehicleProperties] getVelocityProperties]
            set velocityXScaled [[$velocityProperties getVelocityXBasicDecimalP] getScaled]
            set velocityYScaled [[$velocityProperties getVelocityYBasicDecimalP] getScaled]
            [my getUnitWaypointBehavior] move
            if {[expr {[expr {$velocityXScaled != 0}] || [expr {$velocityYScaled != 0}]}]} {
                [my getUnitWaypointBehavior] setMoving true
                set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
                set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
                [my jget layerPartialCellPositionsUtil] getAllDXY $geographicMapInterface [self] [jint $velocityXScaled] [jint $velocityYScaled] [::UnitLayer::getPartialpositionlist]
                set cellPosition [[::DropCellPositionHistory::getInstance] getCellPositionWithDrop [::UnitLayer::getPartialpositionlist]]
                if {[expr {$cellPosition eq [[my jget cellPositionFactory] jget NONE]}]} {
                    set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
                    set tiledLayerUtil [::TiledLayerUtil::getInstance]
                    set x [expr {[my jget x] + [jint $velocityXScaled]}]
                    set y [expr {[my jget y] + [jint $velocityYScaled]}]
                    set x [$tiledLayerUtil keepOnMapX $tiledLayer $x [my getWidth]]
                    set y [$tiledLayerUtil keepOnMapY $tiledLayer $y [my getHeight]]
                    my setPosition $x $y [my jget z]
                } else {
                    set allbinaryLayer [[::DropCellPositionHistory::getInstance] getLayerInterface $cellPosition]
                    [my getUnitWaypointBehavior] setMovingFromStopped false
                    [my getUnitWaypointBehavior] addBuildingChase $allbinaryLayer $cellPosition
                }
            }
            if {[[my getUnitWaypointBehavior] isMoving]} {
                [::TrackingEventHandler::getInstance] fireEvent [my getTrackingEvent]
            } else {
                [my getUnitWaypointBehavior] setMovingFromStopped false
            }
            if {[expr {[[my getUnitWaypointBehavior] isMovingFromStopped] && [my isVisible]}]} {
                [::SecondaryPlayerQueueFactory::getInstance] add [my jget moveSoundInterface]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "move" $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method allStop {} {
        set velocityProperties [[my getVehicleProperties] getVelocityProperties]
        [$velocityProperties getVelocityXBasicDecimalP] setint 0
        [$velocityProperties getVelocityYBasicDecimalP] setint 0
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        if {[my isVisible]} {
            my [jsupermethod [self class] paint] $graphics
            set viewPosition [my getViewPosition]
            set viewX [$viewPosition getX]
            set viewY [$viewPosition getY]
            [my jget decalAnimation] paintXY $graphics $viewX $viewY
            [my jget rangeAnimation] paintXY $graphics $viewX $viewY
            [my jget sensorRangeAnimation] paintXY $graphics $viewX $viewY
            [my jget damageFloatersPaintableInterface] paint $graphics
            [my jget healthBar] paint $graphics
            [my jget captionAnimationHelper] paintXY $graphics $viewX $viewY
            [my jget pathAnimation] paintXY $graphics $viewX $viewY
            [my jget resourceAnimation] paintXY $graphics $viewX $viewY
        }
            return
        }
        return [next {*}$args]
    }
    

    method onBuildingEvent {event} {
        set buildingLayer [$event getRtsLayer]
        [my getUnitWaypointBehavior] moveAwayFromBuilding $buildingLayer
    }
    

    method getVehicleProperties {} {
        return [my jget vehicleProperties]
    }
    
    method damage {args} {
        if {[llength $args] == 2} {
            lassign $args damage damageType
        my [jsupermethod [self class] damage] $damage $damageType
        [my jget damageFloaters] add $damage
        if {[expr {$damage > 0}]} {
            [my getHealthInterface] damage $damage
        }
            return
        }
        return [next {*}$args]
    }
    
    method getDamage {args} {
        if {[llength $args] == 1} {
            lassign $args damageType
        return 0
            return
        }
        return [next {*}$args]
    }
    

    method setDestroyed {destroyed} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "setDestroyed"
        my [jsupermethod [self class] setDestroyed] $destroyed
        if {[my isDestroyed]} {
            [::WaypointEventHandlerFactory::getInstance [[my getGroupInterface] get 0]] removeListener [my getUnitWaypointBehavior]
            [::TrackingEventHandler::getInstance] removeListener [self]
            [::BuildingEventHandler::getInstance] removeListener [self]
            if {[expr {![[my getHealthInterface] isAlive]}]} {
                set damage [[my getHealthInterface] getMaxHealth]
                if {[expr {$damage > 10}]} {
                    [::SecondaryPlayerQueueFactory::getInstance] add [::ExplosionBasicSound::getInstance]
                    if {[expr {$damage < 100}]} {
                        [my jget shakeListener] onSmallShakeEvent
                        [my jget vibration] vibrate [my jget duration] 0 0
                    } elseif {[expr {$damage < 1000}]} {
                        [my jget shakeListener] onMediumShakeEvent
                        [my jget vibration] vibrate [expr {[my jget duration] * 2}] 0 0
                    } elseif {[expr {$damage < 3000}]} {
                        [my jget shakeListener] onLargeShakeEvent
                        [my jget vibration] vibrate [expr {[my jget duration] * 4}] 0 0
                    }
                }
            }
        }
    }
    

    method getLoad {} {
        return [my jget resourceLoad]
    }
    

    method clearResourceAnimation {} {
        my jset resourceAnimation [[::NullIndexedAnimationFactory::getFactoryInstance] getInstance 0]
    }
    

    method setLoad {resource} {
        if {[expr {$resource > 0}]} {
            my jset resourceAnimation [my jget initResourceAnimation]
        } else {
            my clearResourceAnimation
        }
        my jset resourceLoad $resource
    }
    

    method addLoad {resource} {
        my jset resourceLoad [jint [expr {[my jget resourceLoad] + $resource}]]
    }
    

    method handleCost {ownerLayer} {
        my variable CAPITAL_EVENT
        if {[expr {[my getLoad] > 0}]} {
            $CAPITAL_EVENT setValue [my getLoad]
            [::CapitalEventHandlerFactory::getInstance [[$ownerLayer getGroupInterface] get 0]] fireEvent $CAPITAL_EVENT
            my setLoad 0
        }
    }
    

    method createHudPaintable {} {
        set rtsLayerHudPaintable [::RTSLayerHudPaintable::getInstance]
        $rtsLayerHudPaintable setBasicColorP [[my jget allBinaryGameLayerManagerP] getForegroundBasicColor]
        $rtsLayerHudPaintable setRtsLayer [self]
        return $rtsLayerHudPaintable
    }
    

    method getHudPaintable {} {
        set rtsLayerHudPaintable [::RTSLayerHudPaintable::getInstance]
        return $rtsLayerHudPaintable
    }
    

    method getType {} {
        return 1
    }
    
    

    method getUnitWaypointBehavior {} {
        return [my getWaypointBehavior]
    }
    

    method getTrackingEvent {} {
        return [my jget trackingEvent]
    }
    

    method getCaptionAnimationHelper {} {
        return [my jget captionAnimationHelper]
    }
    

    method isSelfUpgradeable {} {
        return false
    }
    

    method getMaxResourceLoad {} {
        return [my jget maxResourceLoad]
    }
    
}
jregisterclass {org.allbinary.game.layer.unit.UnitLayer} ::UnitLayer {::BuildingEventListenerInterface ::TrackingEventListenerInterface}

namespace eval ::UnitLayer {
    variable partialPositionListValue {}
    variable partialPositionListSet 0
    proc staticGet_partialPositionList {} {
        variable partialPositionListValue
        variable partialPositionListSet
        if {!$partialPositionListSet} {
            set partialPositionListSet 1
            set partialPositionListValue [::BasicArrayListS new 4]
        }
        return $partialPositionListValue
    }
    proc staticSet_partialPositionList {value} {
        variable partialPositionListValue
        variable partialPositionListSet
        set partialPositionListSet 1
        set partialPositionListValue $value
    }
    variable SENSOR_RANGE_MULTIPLIERValue {}
    variable SENSOR_RANGE_MULTIPLIERSet 0
    proc staticGet_SENSOR_RANGE_MULTIPLIER {} {
        variable SENSOR_RANGE_MULTIPLIERValue
        variable SENSOR_RANGE_MULTIPLIERSet
        if {!$SENSOR_RANGE_MULTIPLIERSet} {
            set SENSOR_RANGE_MULTIPLIERSet 1
            set SENSOR_RANGE_MULTIPLIERValue 6
        }
        return $SENSOR_RANGE_MULTIPLIERValue
    }
    proc staticSet_SENSOR_RANGE_MULTIPLIER {value} {
        variable SENSOR_RANGE_MULTIPLIERValue
        variable SENSOR_RANGE_MULTIPLIERSet
        set SENSOR_RANGE_MULTIPLIERSet 1
        set SENSOR_RANGE_MULTIPLIERValue $value
    }
    variable MOVEValue {}
    variable MOVESet 0
    proc staticGet_MOVE {} {
        variable MOVEValue
        variable MOVESet
        if {!$MOVESet} {
            set MOVESet 1
            set MOVEValue "Moving"
        }
        return $MOVEValue
    }
    proc staticSet_MOVE {value} {
        variable MOVEValue
        variable MOVESet
        set MOVESet 1
        set MOVEValue $value
    }
    proc getStaticType {} {
        return 1
    }
    proc getPartialpositionlist {} {
        return [::UnitLayer::staticGet_partialPositionList]
    }
}


