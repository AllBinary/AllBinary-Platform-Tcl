# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSFormInput}

if {[info object isa class ::BuildingRTSFormInput]} {
    oo::define ::BuildingRTSFormInput superclass ::RTSFormInput
} else {
oo::class create ::BuildingRTSFormInput {
    superclass ::RTSFormInput
}
}

oo::define ::BuildingRTSFormInput {
    method initDefaults_BuildingRTSFormInput {} {
        my variable isUnitProducer buildOnPathGameNotificationEvent spotTakenGameNotificationEvent selectBuildSpotGameNotificationEvent roadCollisionGameNotificationEvent noMoneyGameNotificationEvent buildingCollisionGameNotificationEvent structureToCloseCollisionGameNotificationEvent buildingGameNotificationEvent mapEdgeGameNotificationEvent dropCellPositionHistory
        set isUnitProducer false
        set buildOnPathGameNotificationEvent {}
        set spotTakenGameNotificationEvent {}
        set selectBuildSpotGameNotificationEvent {}
        set roadCollisionGameNotificationEvent {}
        set noMoneyGameNotificationEvent {}
        set buildingCollisionGameNotificationEvent {}
        set structureToCloseCollisionGameNotificationEvent {}
        set buildingGameNotificationEvent {}
        set mapEdgeGameNotificationEvent {}
        set dropCellPositionHistory {}
    }
    method initFields_BuildingRTSFormInput {} {
        
        
        
        
        
        
        
        
        
        
        my jset dropCellPositionHistory [::DropCellPositionHistory::getInstance]
        return
    }
    
    constructor {groupInterface isUnitProducer} {
        my initDefaults_BuildingRTSFormInput
        next $groupInterface
        my initFields_BuildingRTSFormInput
        my jset isUnitProducer $isUnitProducer
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        set basicColorFactory [::BasicColorFactory::getInstance]
        my jset buildOnPathGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget BUILD_ON_PATH] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset spotTakenGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget SPOT_TAKEN] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset selectBuildSpotGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget SELECT_BUILD_SPOT] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset roadCollisionGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget ROAD_COLLISION] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset noMoneyGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget NO_MONEY] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset buildingCollisionGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget BUILDING_COLLISION] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset structureToCloseCollisionGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget STRUCTURE_TO_CLOSE] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset buildingGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget BUILDING] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset mapEdgeGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget MAP_EDGE] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        [my jget buildOnPathGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget spotTakenGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget selectBuildSpotGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget roadCollisionGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget noMoneyGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget buildingCollisionGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget structureToCloseCollisionGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget buildingGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget mapEdgeGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
    }
    

    method processGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item itemIndex} {
        my [jsupermethod [self class] process] $layerManager
        my buildFromMotionInput $rtsPlayerLayerInterface $layerManager $item $itemIndex
    }
    

    method isPositionBlocked {} {
        return [[my jget dropCellPositionHistory] isCellPositionWithDrop [my getSelectedGeographicCellPosition]]
    }
    
    method isDemoLocked {args} {
        if {[llength $args] == 1} {
            lassign $args item
        set factoryItem $item
        set layerInterfaceFactoryInterface [$factoryItem getLayerInterfaceFactoryInterface]
        if {[expr {[[::LockedUtil::getInstance] isLocked] && [$layerInterfaceFactoryInterface isDemoLocked]}]} {
            return true
        } else {
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method buildFromMotionInput {rtsPlayerLayerInterface layerManager item itemIndex} {
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF [$commonStrings jget START] [self] "buildFromMotionInput"
        if {[expr {$layerManager eq {}}]} {
            ::error [jexception RuntimeException {}]
        }
        set geographicMapCompositeInterface $layerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        if {[my isDemoLocked $item]} {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            [::LockedFeatureNotificationUtil::getInstance] fireWithColor [$geographicMapInterface getForegroundBasicColor]
            return
        }
        set geographicMapCellPosition [my getSelectedGeographicCellPosition]
        if {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            if {[expr {![my isPositionBlocked]}]} {
                set geographicMapCellType [$geographicMapInterface getCellTypeAt $geographicMapCellPosition]
                set raceTrackGeographicMapCellTypeFactory [$geographicMapInterface getGeographicMapCellTypeFactory]
                if {[expr {![$raceTrackGeographicMapCellTypeFactory isPath $geographicMapCellType]}]} {
                    if {[expr {[[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex] == [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
                        [my jget newUnconstructedRTSLayerInterfaceArray] set $itemIndex [my getInstance $layerManager $item $geographicMapCellPosition]
                    } else {
                        set positionedLayer [[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex]
                        set cellPoint [$geographicMapCellPosition getPoint]
                        $positionedLayer setPosition [$cellPoint getX] [$cellPoint getY] [$cellPoint getZ]
                        [$positionedLayer jget geographicMapCellPositionAreaBase] update $geographicMapInterface
                    }
                    set rtsLayer [[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex]
                    my attemptBuild $rtsPlayerLayerInterface $layerManager $rtsLayer $itemIndex
                } else {
                    $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
                    if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                        [::GameNotificationEventHandler::getInstance] fireEvent [my jget buildOnPathGameNotificationEvent]
                    }
                }
            } else {
                $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
                if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                    [::GameNotificationEventHandler::getInstance] fireEvent [my jget spotTakenGameNotificationEvent]
                }
            }
        } else {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget selectBuildSpotGameNotificationEvent]
            }
        }
    }
    

    method attemptBuild {rtsPlayerLayerInterface layerManager layerInterface itemIndex} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Layer: "] append [[::StringUtil::getInstance] toString1 $layerInterface]]] [self] "attemptBuild"
        set geographicMapCellPositionArea [$layerInterface jget geographicMapCellPositionAreaBase]
        set occupyList [$geographicMapCellPositionArea getOccupyingGeographicMapCellPositionList]
        if {[expr {![my isBuildAttemptValid $rtsPlayerLayerInterface $layerInterface]}]} {
            return false
        }
        set geographicMapCellType {}
        for {set index [jint [expr {[$occupyList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set geographicMapCompositeInterface $layerManager
            set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
            set geographicMapCellType [$geographicMapInterface getCellTypeAt [$occupyList get $index]]
            set raceTrackGeographicMapCellTypeFactory [$geographicMapInterface getGeographicMapCellTypeFactory]
            if {[$raceTrackGeographicMapCellTypeFactory isPath $geographicMapCellType]} {
                $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
                if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                    [::GameNotificationEventHandler::getInstance] fireEvent [my jget roadCollisionGameNotificationEvent]
                }
                return false
            }
        }
        set cost [$layerInterface getCost]
        set capital [$rtsPlayerLayerInterface getCapital]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Trying to Build: "
        $stringBuffer append [$layerInterface getName]
        $stringBuffer append " for: \$"
        $stringBuffer appendint $cost
        $stringBuffer append " with "
        $stringBuffer appendint [$capital getTotalMoney]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "attemptBuild"
        if {[expr {$cost <= [$capital getTotalMoney]}]} {
            $layerInterface construct $rtsPlayerLayerInterface
            [my jget newUnconstructedRTSLayerInterfaceArray] set $itemIndex [::CollidableDestroyableDamageableLayer::getNullInstance]
            $capital removeMoney $cost
            my add $rtsPlayerLayerInterface $layerManager $layerInterface
            return true
        } else {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget noMoneyGameNotificationEvent]
            }
            return false
        }
    }
    

    method isBuildAttemptValid {rtsPlayerLayerInterface layerInterface} {
        my variable dropCellPositionHistory
        set geographicMapCellPositionArea [$layerInterface jget geographicMapCellPositionAreaBase]
        set occupyList [$geographicMapCellPositionArea getOccupyingGeographicMapCellPositionList]
        if {[$dropCellPositionHistory anyCellPositionWithDrop $occupyList]} {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget buildingCollisionGameNotificationEvent]
            }
            return false
        }
        if {[expr {[my jget isUnitProducer] && [$dropCellPositionHistory anyCellPositionWithDrop [$geographicMapCellPositionArea getSurroundingGeographicMapCellPositionList]]}]} {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget structureToCloseCollisionGameNotificationEvent]
            }
            return false
        } else {
            if {[my isSurroundingCellsOffMap $layerInterface]} {
                $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
                if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                    [::GameNotificationEventHandler::getInstance] fireEvent [my jget mapEdgeGameNotificationEvent]
                }
                return false
            }
        }
        return true
    }
    
    method add {args} {
        if {[llength $args] == 3} {
            lassign $args rtsPlayerLayerInterface layerManager layerInterface
        set geographicMapCellPositionArea [$layerInterface jget geographicMapCellPositionAreaBase]
        set occupyList [$geographicMapCellPositionArea getOccupyingGeographicMapCellPositionList]
        [my jget dropCellPositionHistory] addAll $occupyList $layerInterface
        set rtsPlayerGameInput [$rtsPlayerLayerInterface getPlayerGameInput]
        $rtsPlayerGameInput setSelectedRTSLayer $layerInterface [my getSelectedGeographicCellPosition]
        $layerManager append $layerInterface
        $rtsPlayerLayerInterface add [::BuildingSound::getInstance]
        if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
            [::GameNotificationEventHandler::getInstance] fireEvent [my jget buildingGameNotificationEvent]
        }
            return
        }
        return [next {*}$args]
    }
    

    method isSurroundingCellsOffMap {layerInterface} {
        set geographicMapCellPositionArea [$layerInterface jget geographicMapCellPositionAreaBase]
        set occupyList [$geographicMapCellPositionArea getOccupyingGeographicMapCellPositionList]
        set surroundList [$geographicMapCellPositionArea getSurroundingGeographicMapCellPositionList]
        set occupySize [$occupyList size]
        set surroundSize [$surroundList size]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "occupySize: "
        $stringBuffer appendint $occupySize
        $stringBuffer append " surroundSize: "
        $stringBuffer appendint $surroundSize
        $stringBuffer append " surroundList: "
        $stringBuffer append [[::StringUtil::getInstance] toString1 $surroundList]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "isSurroundingCellsOffMap"
        set isSurroundOffMap false
        if {[expr {[expr {$occupySize == 1}] && [expr {$surroundSize != 8}]}]} {
            set isSurroundOffMap true
        } elseif {[expr {[expr {$occupySize == 4}] && [expr {$surroundSize != 12}]}]} {
            set isSurroundOffMap true
        }
        if {[expr {[expr {$occupySize == 0}] || $isSurroundOffMap}]} {
            return true
        } else {
            return false
        }
    }
}
jregisterclass {org.allbinary.game.input.form.BuildingRTSFormInput} ::BuildingRTSFormInput

namespace eval ::BuildingRTSFormInput {
}


