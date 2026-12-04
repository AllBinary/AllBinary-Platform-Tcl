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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::UnitWaypointBehavior ::SteeringVisitor}

if {[info object isa class ::UnitWaypointBehavior2]} {
    oo::define ::UnitWaypointBehavior2 superclass ::UnitWaypointBehavior
} else {
oo::class create ::UnitWaypointBehavior2 {
    superclass ::UnitWaypointBehavior
}
}

oo::define ::UnitWaypointBehavior2 {
    method initFields_UnitWaypointBehavior2 {} {
        my jset logUtil {}
        my jset unitWaypointStrings {}
        my jset basicColorFactory {}
        my jset layerDistanceUtil {}
        my jset pathFindingThreadPool {}
        my jset progressTimeDelayHelper {}
        my jset wanderPathsList {}
        my jset waypointPathRunnable {}
        my jset sensorRange 0
        my jset closeRange 0
        my jset nextUnvisitedPathGeographicMapCellPosition {}
        my jset afterNextUnvisitedPathGeographicMapCellPosition {}
        my jset waitingOnTargetPath false
        my jset waitingOnWaypointPath false
        my jset targetWithoutCachedPathLayerInterface {}
        my jset buildingSteeringVisitor {}
        my jset logUtil [::LogUtil::getInstance]
        my jset unitWaypointStrings [::UnitWaypointStrings::getInstance]
        my jset basicColorFactory [::BasicColorFactory::getInstance]
        my jset layerDistanceUtil [::LayerDistanceUtil::getInstance]
        my jset pathFindingThreadPool [::PathFindingThreadPool::getInstance]
        
        
        
        my jset sensorRange 0
        my jset closeRange 0
        my jset nextUnvisitedPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset afterNextUnvisitedPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset waitingOnTargetPath false
        my jset waitingOnWaypointPath false
        my jset targetWithoutCachedPathLayerInterface [::CollidableDestroyableDamageableLayer::getNullInstance]
        my jset buildingSteeringVisitor [::UnitWaypointBehavior2_BuildingSteeringVisitor new]
        return
    }
    

    constructor {ownerAdvancedRTSGameLayer fakeWaypoint} {
        next $ownerAdvancedRTSGameLayer $fakeWaypoint
        my initFields_UnitWaypointBehavior2
        my jset progressTimeDelayHelper [::TimeDelayHelper new 5000]
        my jset wanderPathsList [::BasicArrayListD new]
        set features [::Features::getInstance]
        my jset waypointPathRunnable [expr {[::J2MEUtil::isHTML] ? [::MultipassWaypointPathRunnable new] : [::WaypointPathRunnable new]}]
    }
    

    method initRange {weaponRange} {
        next $weaponRange
        my jset closeRange $weaponRange
        my jset sensorRange [jint [expr {$weaponRange * 4}]]
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] initRange [my jget associatedAdvancedRTSGameLayer] [my jget closeRange] [my jget sensorRange]
    }
    

    method getNextUnvisitedPathGeographicMapCellPosition {} {
        return [my jget nextUnvisitedPathGeographicMapCellPosition]
    }
    

    method isRunning {} {
        if {[[my jget waypointPathRunnable] isRunning]} {
            return true
        } else {
            return false
        }
    }
    

    method processTick {allBinaryLayerManager} {
        if {[[my jget waypointPathRunnable] isRunning]} {
            if {[expr {[my jget waypointPathsListP] ne [::UnitWaypointBehavior2::staticGet_runningWaypointPathList]}]} {
                [my jget waypointPathRunnable] setRunning false
                if {[my jget waitingOnTargetPath]} {
                    my setTargetPath
                } elseif {[my jget waitingOnWaypointPath]} {
                    my setWaypointPath [[my jget waypointPathRunnable] getTargetLayer]
                } else {
                    error [jexception Exception "Should not happen"]
                }
            } else {
                return
            }
        }
        my processTargetList
        if {[expr {![[my jget waypointPathRunnable] isRunning]}]} {
            my processWaypoint
        } else {
            return
        }
        if {[expr {![[my jget waypointPathRunnable] isRunning]}]} {
            my processTargeting
        } else {
            return
        }
        if {[expr {![[my jget waypointPathRunnable] isRunning]}]} {
            my teleportIfNoProgress
        } else {
            return
        }
    }
    

    method onEnemyMovement {layerInterface} {
        set anotherTargetDistance [[my jget layerDistanceUtil] getDistance [my jget associatedAdvancedRTSGameLayer] $layerInterface]
        if {[expr {$layerInterface eq [my jget currentTargetLayerInterfaceP]}]} {
            my setCurrentTargetDistance $anotherTargetDistance
        } else {
            my processPossibleTarget $layerInterface $anotherTargetDistance
        }
    }
    

    method processPossibleTarget {layerInterface anotherTargetDistance} {
        set isShorterThanCurrentTargetDistance [expr {[my getCurrentTargetDistance] > $anotherTargetDistance}]
        set isCurrentTargetDestroyed [expr {[expr {[my jget currentTargetLayerInterfaceP] != [::CollidableDestroyableDamageableLayer::getNullInstance]}] && [[my jget currentTargetLayerInterfaceP] isDestroyed]}]
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processPossibleTarget [my jget associatedAdvancedRTSGameLayer] [self] $layerInterface $anotherTargetDistance $isShorterThanCurrentTargetDistance $isCurrentTargetDestroyed
        if {[expr {[expr {[my isWaypointListEmptyOrOnlyTargets] && [my isInSensorRange $layerInterface $anotherTargetDistance]}] && ([expr {$isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed}])}]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processSetTarget [my jget associatedAdvancedRTSGameLayer] [self] $layerInterface $anotherTargetDistance
            my setTarget $layerInterface $anotherTargetDistance
        } elseif {[expr {[my isCloseRange $layerInterface $anotherTargetDistance] && ([expr {$isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed}])}]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processPossibleTargetCloser [my jget associatedAdvancedRTSGameLayer] [self] $layerInterface $anotherTargetDistance
            my setTarget $layerInterface $anotherTargetDistance
        }
    }
    

    method teleportIfNoProgress {} {
        if {[expr {[my isTrackingWaypoint] || [[[my jget associatedAdvancedRTSGameLayer] getParentLayer] isDestroyed]}]} {
            if {[expr {[[my jget progressTimeDelayHelper] isTimeTNT] && [expr {[my jget nextUnvisitedPathGeographicMapCellPosition] ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]}]} {
                [my jget associatedAdvancedRTSGameLayer] teleportTo [my jget nextUnvisitedPathGeographicMapCellPosition]
            }
            if {[[my getCompleteTimeDelayHelper] isTimeTNT]} {
                set geographicMapCellPosition [[[my jget currentGeographicMapCellHistoryP] getTracked] get [expr {[[my jget currentGeographicMapCellHistoryP] getSize] - 1}]]
                [my jget associatedAdvancedRTSGameLayer] teleportTo $geographicMapCellPosition
            }
        }
    }
    

    method setTarget {layerInterface anotherTargetDistance} {
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] setTarget [my jget associatedAdvancedRTSGameLayer] [self] $layerInterface $anotherTargetDistance
        [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget TARGET] [[::BasicColorFactory::getInstance] jget GREEN]
        [my jget associatedAdvancedRTSGameLayer] setLoad 0
        my setCurrentTargetDistance $anotherTargetDistance
        my setCurrentTargetLayerInterface $layerInterface
        my setTrackingWaypoint false
        [my jget targetList] clear
        if {[expr {[expr {![my isCloseRange $layerInterface $anotherTargetDistance]}] && [my canInsertWaypoint 0 [my jget currentTargetLayerInterfaceP]]}]} {
            set geographicMapCellPosition [[my jget associatedAdvancedRTSGameLayer] getCurrentGeographicMapCellPosition]
            set pathFindingLayerInterface ([my jget currentTargetLayerInterfaceP])
            set waypoint [[$pathFindingLayerInterface getWaypointBehavior] getWaypoint]
            set list [$waypoint getPathsListFromCacheOnly $geographicMapCellPosition]
            my setWaypointPathsList $list
            if {[expr {[my jget waypointPathsListP] eq {}}]} {
                my jset targetWithoutCachedPathLayerInterface [my jget currentTargetLayerInterfaceP]
            } elseif {[expr {[[my jget waypointPathsListP] size] != 0}]} {
                my setTargetPath
            }
        }
    }
    

    method setTargetPath {} {
        if {[expr {[my jget currentTargetLayerInterfaceP] != [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            if {[[my jget currentTargetLayerInterfaceP] isDestroyed]} {
                [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] setTargetPath [my jget associatedAdvancedRTSGameLayer]
                [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget KILL] [[my jget basicColorFactory] jget ORANGE]
                my clearTarget
                return
            }
            if {[expr {[my jget currentTargetLayerInterfaceP] == [[my jget waypointPathRunnable] getTargetLayer]}]} {
                [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] setTargetPathIgnoreNewPath [my jget associatedAdvancedRTSGameLayer] [self]
                my insertWaypoint 0 [my jget currentTargetLayerInterfaceP]
                my setRandomGeographicMapCellHistory [my jget waypointPathsListP]
            }
        }
    }
    

    method setGeographicMapCellHistoryPath {geographicMapCellPositionBasicArrayList} {
        my setCurrentPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset nextUnvisitedPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        next $geographicMapCellPositionBasicArrayList
    }
    

    method processWaypoint {} {
        set size [[my jget targetList] size]
        if {[expr {$size > 0}]} {
            set targetLayer [[my jget targetList] get 0]
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processWaypoint [my jget associatedAdvancedRTSGameLayer] [self] $targetLayer $size
            if {[$targetLayer isDestroyed]} {
                [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget WAYPOINT_DESTROYED_SHORT] [[my jget basicColorFactory] jget YELLOW]
                my removeWaypoint $targetLayer [[my jget unitWaypointStrings] jget WAYPOINT_DESTROYED]
            } else {
                set geographicMapCellPosition [[my jget associatedAdvancedRTSGameLayer] getCurrentGeographicMapCellPosition]
                if {[my isTrackingWaypoint]} {
                    [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processWaypointTracked [my jget associatedAdvancedRTSGameLayer] [self]
                    if {[my visitIfAtMidPoint $geographicMapCellPosition]} {
                        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processWaypointTrackedVisit [my jget associatedAdvancedRTSGameLayer] $geographicMapCellPosition
                    }
                    if {[expr {[[my jget currentGeographicMapCellHistoryP] isAllVisited2] && [expr {[my jget currentTargetLayerInterfaceP] != [::CollidableDestroyableDamageableLayer::getNullInstance]}]}]} {
                        set oldWaypointLayer [my jget currentTargetLayerInterfaceP]
                        [[$oldWaypointLayer getWaypointBehavior] getWaypoint] visit [my jget associatedAdvancedRTSGameLayer]
                        [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget ALL_VISITED_SHORT] [[my jget basicColorFactory] jget GREEN]
                        my removeWaypoint [my jget currentTargetLayerInterfaceP] [[my jget unitWaypointStrings] jget ALL_VISITED]
                    }
                } elseif {[expr {[expr {[my jget currentTargetLayerInterfaceP] eq {}}] || [my jget waypointOverridesAttacking]}]} {
                    set list [[[$targetLayer getWaypointBehavior] getWaypoint] getPathsListFromCacheOnly $geographicMapCellPosition]
                    my setWaypointPathsList $list
                    if {[expr {[my jget waypointPathsListP] eq {}}]} {
                        my jset waitingOnWaypointPath true
                        [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget THINKING] [[my jget basicColorFactory] jget GREEN]
                        my runWaypointPathTask $targetLayer
                        return
                    }
                    my setWaypointPath $targetLayer
                }
            }
        }
    }
    

    method wander {} {
        if {[[my jget currentGeographicMapCellHistoryP] isAllVisited2]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] wander [my jget associatedAdvancedRTSGameLayer]
            [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget WANDERING] [[my jget basicColorFactory] jget RED]
            [my jget wanderPathsList] clear
            [my jget wanderPathsList] add [[my jget associatedAdvancedRTSGameLayer] getSurroundingGeographicMapCellPositionList]
            my setRandomGeographicMapCellHistory [my jget wanderPathsList]
        }
        my visitIfAtMidPoint [my getCurrentPathGeographicMapCellPosition]
        my updateCurrentPathGeographicMapCellPosition
        [my jget associatedAdvancedRTSGameLayer] trackTo [[my jget unitWaypointStrings] jget NEXT_PATH_NODE]
    }
    

    method visitIfAtMidPoint {geographicMapCellPosition} {
        set unitLayer [my jget associatedAdvancedRTSGameLayer]
        if {[expr {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}] && [expr {[my jget nextUnvisitedPathGeographicMapCellPosition] eq $geographicMapCellPosition}]}]} {
            set point [$geographicMapCellPosition getMidPoint]
            set afterNextPoint [[my jget afterNextUnvisitedPathGeographicMapCellPosition] getMidPoint]
            set beyondMidPoint true
            if {[expr {[$geographicMapCellPosition getColumn] == [[my jget afterNextUnvisitedPathGeographicMapCellPosition] getColumn]}]} {
            } elseif {[expr {[$point getX] < [$afterNextPoint getX]}]} {
                if {[expr {[expr {[$unitLayer getXP] + [$unitLayer getHalfWidth]}] < [$point getX]}]} {
                    set beyondMidPoint false
                }
            } else {
                if {[expr {[expr {[$unitLayer getXP] + [$unitLayer getHalfWidth]}] > [$point getX]}]} {
                    set beyondMidPoint false
                }
            }
            if {[expr {[$geographicMapCellPosition getRow] == [[my jget afterNextUnvisitedPathGeographicMapCellPosition] getRow]}]} {
            } elseif {[expr {[$point getY] < [$afterNextPoint getY]}]} {
                if {[expr {[expr {[$unitLayer getYP] + [$unitLayer getHalfHeight]}] < [$point getY]}]} {
                    set beyondMidPoint false
                }
            } else {
                if {[expr {[expr {[$unitLayer getYP] + [$unitLayer getHalfHeight]}] > [$point getY]}]} {
                    set beyondMidPoint false
                }
            }
            if {$beyondMidPoint} {
                return [[my jget currentGeographicMapCellHistoryP] visit $geographicMapCellPosition]
            }
        }
        return false
    }
    

    method processTargetList {} {
        my jset targetWithoutCachedPathLayerInterface [::CollidableDestroyableDamageableLayer::getNullInstance]
        for {set index [jint [expr {[[my getPossibleTargetList] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set layerInterface [[my getPossibleTargetList] get $index]
            if {[$layerInterface isDestroyed]} {
                [my getPossibleTargetList] remove $layerInterface
            } else {
                my onEnemyMovement $layerInterface
            }
        }
        if {[expr {[my jget targetWithoutCachedPathLayerInterface] ne [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            my jset waitingOnTargetPath true
            [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget THINKING_ABOUT_TARGET] [[my jget basicColorFactory] jget GREEN]
            my runWaypointPathTask [my jget currentTargetLayerInterfaceP]
        }
        [my getPossibleTargetList] clear
    }
    

    method processTargeting {} {
        if {[expr {[expr {[my jget currentTargetLayerInterfaceP] != [::CollidableDestroyableDamageableLayer::getNullInstance]}] && ([expr {[my isInSensorRange [my jget currentTargetLayerInterfaceP] [my getCurrentTargetDistance]] || [my isTrackingWaypoint]}])}]} {
            if {[[my jget currentTargetLayerInterfaceP] isDestroyed]} {
                [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] targetDestroyed [my jget associatedAdvancedRTSGameLayer]
                [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget KILL] [[my jget basicColorFactory] jget ORANGE]
                my clearTarget
                return
            }
            set dx 0
            set dy 0
            if {[my isTrackingWaypoint]} {
                my updateCurrentPathGeographicMapCellPosition
                set point [[my jget nextUnvisitedPathGeographicMapCellPosition] getMidPoint]
                set dx [expr {[expr {[[my jget associatedAdvancedRTSGameLayer] getXP] + [[my jget associatedAdvancedRTSGameLayer] getHalfWidth]}] - [$point getX]}]
                set dy [expr {[expr {[[my jget associatedAdvancedRTSGameLayer] getYP] + [[my jget associatedAdvancedRTSGameLayer] getHalfHeight]}] - [$point getY]}]
                [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processTargeting [my jget associatedAdvancedRTSGameLayer] $dx $dy
            } else {
                [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processTargetingNonWayPoint [my jget associatedAdvancedRTSGameLayer] $dx $dy
                set dx [expr {([expr {[[my jget associatedAdvancedRTSGameLayer] getXP] + [[my jget associatedAdvancedRTSGameLayer] getHalfWidth]}]) - ([expr {[[my jget currentTargetLayerInterfaceP] getXP] + [[my jget currentTargetLayerInterfaceP] getHalfWidth]}])}]
                set dy [expr {([expr {[[my jget associatedAdvancedRTSGameLayer] getYP] + [[my jget associatedAdvancedRTSGameLayer] getHalfHeight]}]) - ([expr {[[my jget currentTargetLayerInterfaceP] getYP] + [[my jget currentTargetLayerInterfaceP] getHalfHeight]}])}]
            }
            [my jget associatedAdvancedRTSGameLayer] trackToDXY $dx $dy
        } else {
            if {[[[my jget associatedAdvancedRTSGameLayer] getParentLayer] isDestroyed]} {
                my wander
            } else {
                if {[[my jget associatedAdvancedRTSGameLayer] jget showMoreCaptionStates]} {
                    [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget STOP] [[my jget basicColorFactory] jget YELLOW]
                }
                [my jget associatedAdvancedRTSGameLayer] allStop
            }
        }
    }
    

    method updateCurrentPathGeographicMapCellPosition {} {
        my setLastPathGeographicMapCellPosition [my getCurrentPathGeographicMapCellPosition]
        my setCurrentPathGeographicMapCellPosition [my jget nextUnvisitedPathGeographicMapCellPosition]
        my jset nextUnvisitedPathGeographicMapCellPosition [[my jget currentGeographicMapCellHistoryP] getFirstUnvisited]
        my jset afterNextUnvisitedPathGeographicMapCellPosition [[my jget currentGeographicMapCellHistoryP] getAfterIfNotLast [my jget nextUnvisitedPathGeographicMapCellPosition]]
        if {[expr {[my getCurrentPathGeographicMapCellPosition] ne [my jget nextUnvisitedPathGeographicMapCellPosition]}]} {
            [my jget progressTimeDelayHelper] setStartTimeTNT
        }
    }
    

    method setWaypointPath {waypointLayer} {
        if {[expr {[[my jget waypointPathsListP] size] != 0}]} {
            my setCurrentTargetLayerInterface $waypointLayer
            set MAX [::Integer::staticGet_MAX_VALUE]
            my setCurrentTargetDistance $MAX
            my setRandomGeographicMapCellHistory [my jget waypointPathsListP]
        } else {
            [[$waypointLayer getWaypointBehavior] getWaypoint] visit [my jget associatedAdvancedRTSGameLayer]
            [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget ALREADY_THERE_SHORT] [[my jget basicColorFactory] jget YELLOW]
            my removeWaypoint $waypointLayer [[my jget unitWaypointStrings] jget ALREADY_THERE]
        }
    }
    

    method runWaypointPathTask {waypointLayer} {
        my setWaypointPathsList [::UnitWaypointBehavior2::staticGet_runningWaypointPathList]
        if {[[my jget waypointPathRunnable] isRunning]} {
            error [jexception Exception "Should never be running here"]
        }
        [my jget waypointPathRunnable] setRunning true
        [my jget waypointPathRunnable] setUnitLayer [my jget associatedAdvancedRTSGameLayer]
        [my jget waypointPathRunnable] setTargetLayer $waypointLayer
        [my jget pathFindingThreadPool] runTask [my jget waypointPathRunnable]
    }
    

    method removeWaypoint {waypointLayer reason} {
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] removeWaypoint [my jget associatedAdvancedRTSGameLayer] [self] $waypointLayer $reason
        [my jget targetList] remove $waypointLayer
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] removeWaypointList [my jget associatedAdvancedRTSGameLayer] [self] [my jget targetList]
        if {[expr {[my jget currentTargetLayerInterfaceP] eq $waypointLayer}]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] removeWaypointClear [my jget associatedAdvancedRTSGameLayer]
            my clearTarget
        }
    }
    

    method clearTarget {} {
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] clearTarget [my jget associatedAdvancedRTSGameLayer]
        my setCurrentTargetLayerInterface [::CollidableDestroyableDamageableLayer::getNullInstance]
        my setTrackingWaypoint false
        set MAX [::Integer::staticGet_MAX_VALUE]
        my setCurrentTargetDistance $MAX
        [::TrackingEventHandler::getInstance] fireEvent [[my jget associatedAdvancedRTSGameLayer] getTrackingEvent]
    }
    

    method isWaypointListEmptyOrOnlyTargets {} {
        set list [my jget targetList]
        if {[expr {[$list size] == 0}]} {
            return true
        }
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set layerInterface [$list get $index]
            if {[$layerInterface isWaypointListEmptyOrOnlyTargets]} {
                return false
            }
        }
        return true
    }
    

    method isCloseRange {layerInterface targetDistance} {
        return [expr {$targetDistance < [expr {[my jget closeRange] + [$layerInterface getHalfHeight]}]}]
    }
    

    method isInSensorRange {layerInterface targetDistance} {
        return [expr {$targetDistance < [expr {[my jget sensorRange] + [$layerInterface getHalfHeight]}]}]
    }
    

    method getCurrentTargetingStateString {} {
        set stringBuffer [::StringMaker new]
        if {[expr {[my jget currentTargetLayerInterfaceP] != [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            $stringBuffer append [::UnitWaypointBehavior2::staticGet_TARGET_LAYER]
            $stringBuffer append [[my jget commonSeps] jget SPACE]
            $stringBuffer append [[my jget currentTargetLayerInterfaceP] getName]
            $stringBuffer append " with "
            $stringBuffer append [::UnitWaypointBehavior2::staticGet_TARGET_DISTANCE]
            $stringBuffer append [[my jget commonSeps] jget SPACE]
            $stringBuffer appendint [jint [my getCurrentTargetDistance]]
        }
        return [$stringBuffer toString]
    }
    

    method addWaypointFromUser {advancedRTSGameLayer} {
        if {[$advancedRTSGameLayer isDestroyed]} {
            error [jexception Exception [string cat "Trying to add a dead: " [jstr $advancedRTSGameLayer]]]
        }
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] addWaypointFromUser [my jget associatedAdvancedRTSGameLayer] $advancedRTSGameLayer
        [my jget targetList] clear
        [my jget targetList] add $advancedRTSGameLayer
        my clearTarget
    }
    

    method addBuildingChase {allbinaryLayer cellPosition} {
        if {[expr {![[[my jget buildingSteeringVisitor] getList] contains $allbinaryLayer]}]} {
            [[my jget buildingSteeringVisitor] getList] add $allbinaryLayer
            [[my jget buildingSteeringVisitor] getPositionList] add $cellPosition
        }
        if {[expr {![[my getSteeringVisitorList] contains [my jget buildingSteeringVisitor]]}]} {
            [my getSteeringVisitorList] add [my jget buildingSteeringVisitor]
        }
    }
    

    method buildingChase {allbinaryLayer cellPosition} {
        return [[my jget associatedAdvancedRTSGameLayer] buildingChase $allbinaryLayer $cellPosition]
    }
}

namespace eval ::UnitWaypointBehavior2 {
    variable runningWaypointPathListValue {}
    variable runningWaypointPathListSet 0
    proc staticGet_runningWaypointPathList {} {
        variable runningWaypointPathListValue
        variable runningWaypointPathListSet
        if {!$runningWaypointPathListSet} {
            set runningWaypointPathListSet 1
            set runningWaypointPathListValue [::BasicArrayListD new]
        }
        return $runningWaypointPathListValue
    }
    proc staticSet_runningWaypointPathList {value} {
        variable runningWaypointPathListValue
        variable runningWaypointPathListSet
        set runningWaypointPathListSet 1
        set runningWaypointPathListValue $value
    }
    variable TARGET_DISTANCEValue {}
    variable TARGET_DISTANCESet 0
    proc staticGet_TARGET_DISTANCE {} {
        variable TARGET_DISTANCEValue
        variable TARGET_DISTANCESet
        if {!$TARGET_DISTANCESet} {
            set TARGET_DISTANCESet 1
            set TARGET_DISTANCEValue "Target Distance"
        }
        return $TARGET_DISTANCEValue
    }
    proc staticSet_TARGET_DISTANCE {value} {
        variable TARGET_DISTANCEValue
        variable TARGET_DISTANCESet
        set TARGET_DISTANCESet 1
        set TARGET_DISTANCEValue $value
    }
    variable TARGET_LAYERValue {}
    variable TARGET_LAYERSet 0
    proc staticGet_TARGET_LAYER {} {
        variable TARGET_LAYERValue
        variable TARGET_LAYERSet
        if {!$TARGET_LAYERSet} {
            set TARGET_LAYERSet 1
            set TARGET_LAYERValue "Target Layer"
        }
        return $TARGET_LAYERValue
    }
    proc staticSet_TARGET_LAYER {value} {
        variable TARGET_LAYERValue
        variable TARGET_LAYERSet
        set TARGET_LAYERSet 1
        set TARGET_LAYERValue $value
    }
}

if {[info object isa class ::UnitWaypointBehavior2_BuildingSteeringVisitor]} {
    oo::define ::UnitWaypointBehavior2_BuildingSteeringVisitor superclass ::SteeringVisitor
} else {
oo::class create ::UnitWaypointBehavior2_BuildingSteeringVisitor {
    superclass ::SteeringVisitor
}
}

oo::define ::UnitWaypointBehavior2_BuildingSteeringVisitor {
    method initFields_UnitWaypointBehavior2_BuildingSteeringVisitor {} {
        my jset positionList {}
            my jset positionList [::BasicArrayListD new]
        return
    }

    constructor {} {
        next
        my initFields_UnitWaypointBehavior2_BuildingSteeringVisitor
    }
        

        method visit {anyType} {
            set logUtil [::LogUtil::getInstance]
            try {
                if {[expr {[[my getList] size] > 0}]} {
                    set allbinaryLayer [[my getList] get 0]
                    set cellPosition [[my getPositionList] get 0]
                    set clear [my buildingChase $allbinaryLayer $cellPosition]
                    if {$clear} {
                        [my getList] clear
                        [my jget positionList] clear
                        return [[::NullUtil::getInstance] jget NULL_OBJECT]
                    }
                    return [[::BooleanFactory::getInstance] jget FALSE]
                }
                return [[::NullUtil::getInstance] jget NULL_OBJECT]
            } on error {e} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] "visit" $e
                return [[::NullUtil::getInstance] jget NULL_OBJECT]
            }
        }
        

        method getPositionList {} {
            return [my jget positionList]
        }
}

namespace eval ::UnitWaypointBehavior2_BuildingSteeringVisitor {
}


