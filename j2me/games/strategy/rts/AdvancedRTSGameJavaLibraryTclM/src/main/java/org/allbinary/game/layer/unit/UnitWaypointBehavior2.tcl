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
    method initDefaults_UnitWaypointBehavior2 {} {
        my variable logUtil unitWaypointStrings basicColorFactory layerDistanceUtil pathFindingThreadPool progressTimeDelayHelper wanderPathsList waypointPathRunnable sensorRange closeRange nextUnvisitedPathGeographicMapCellPosition afterNextUnvisitedPathGeographicMapCellPosition waitingOnTargetPath waitingOnWaypointPath targetWithoutCachedPathLayerInterface buildingSteeringVisitor
        set logUtil {}
        set unitWaypointStrings {}
        set basicColorFactory {}
        set layerDistanceUtil {}
        set pathFindingThreadPool {}
        set progressTimeDelayHelper {}
        set wanderPathsList {}
        set waypointPathRunnable {}
        set sensorRange 0
        set closeRange 0
        set nextUnvisitedPathGeographicMapCellPosition {}
        set afterNextUnvisitedPathGeographicMapCellPosition {}
        set waitingOnTargetPath false
        set waitingOnWaypointPath false
        set targetWithoutCachedPathLayerInterface {}
        set buildingSteeringVisitor {}
    }
    method initFields_UnitWaypointBehavior2 {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset unitWaypointStrings [::UnitWaypointStrings::getInstance]
        my jset basicColorFactory [::BasicColorFactory::getInstance]
        my jset layerDistanceUtil [::LayerDistanceUtil::getInstance]
        my jset pathFindingThreadPool [::PathFindingThreadPool::getInstance]
        
        
        
        my jset sensorRange 0
        my jset closeRange 0
        my jset nextUnvisitedPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset afterNextUnvisitedPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        
        
        my jset targetWithoutCachedPathLayerInterface [::CollidableDestroyableDamageableLayer::getNullInstance]
        my jset buildingSteeringVisitor [::UnitWaypointBehavior2_BuildingSteeringVisitor new [self]]
        return
    }
    
    constructor {ownerAdvancedRTSGameLayer fakeWaypoint} {
        my initDefaults_UnitWaypointBehavior2
        next $ownerAdvancedRTSGameLayer $fakeWaypoint
        my initFields_UnitWaypointBehavior2
        my jset progressTimeDelayHelper [::TimeDelayHelper new 5000]
        my jset wanderPathsList [::BasicArrayListD new]
        set features [::Features::getInstance]
        my jset waypointPathRunnable [expr {[::J2MEUtil::isHTML] ? [::MultipassWaypointPathRunnable new] : [::WaypointPathRunnable new]}]
    }
    
    method initRange {args} {
        if {[llength $args] == 1} {
            lassign $args weaponRange
        my variable sensorRange closeRange
        my [jsupermethod [self class] initRange] $weaponRange
        my jset closeRange $weaponRange
        my jset sensorRange [jint [expr {$weaponRange * 4}]]
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] initRange [my jget associatedAdvancedRTSGameLayer] $closeRange $sensorRange
            return
        }
        return [next {*}$args]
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
        my variable waypointPathRunnable
        if {[$waypointPathRunnable isRunning]} {
            if {[expr {[my jget waypointPathsListP] ne [::UnitWaypointBehavior2::staticGet_runningWaypointPathList]}]} {
                $waypointPathRunnable setRunning false
                if {[my jget waitingOnTargetPath]} {
                    my setTargetPath
                } elseif {[my jget waitingOnWaypointPath]} {
                    my setWaypointPath [$waypointPathRunnable getTargetLayer]
                } else {
                    ::error [jexception Exception "Should not happen"]
                }
            } else {
                return
            }
        }
        my processTargetList
        if {[expr {![$waypointPathRunnable isRunning]}]} {
            my processWaypoint
        } else {
            return
        }
        if {[expr {![$waypointPathRunnable isRunning]}]} {
            my processTargeting
        } else {
            return
        }
        if {[expr {![$waypointPathRunnable isRunning]}]} {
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
    
    method processPossibleTarget {args} {
        if {[llength $args] == 2} {
            lassign $args layerInterface anotherTargetDistance
        set isShorterThanCurrentTargetDistance [expr {[my getCurrentTargetDistance] > $anotherTargetDistance}]
        set isCurrentTargetDestroyed [expr {[expr {[my jget currentTargetLayerInterfaceP] != [::CollidableDestroyableDamageableLayer::getNullInstance]}] && [[my jget currentTargetLayerInterfaceP] isDestroyed]}]
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processPossibleTarget [my jget associatedAdvancedRTSGameLayer] [self] $layerInterface $anotherTargetDistance $isShorterThanCurrentTargetDistance $isCurrentTargetDestroyed
        if {[expr {[expr {[my isWaypointListEmptyOrOnlyTargets] && [my isInSensorRange $layerInterface $anotherTargetDistance]}] && [expr {$isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed}]}]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processSetTarget [my jget associatedAdvancedRTSGameLayer] [self] $layerInterface $anotherTargetDistance
            my setTarget $layerInterface $anotherTargetDistance
        } elseif {[expr {[my isCloseRange $layerInterface $anotherTargetDistance] && [expr {$isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed}]}]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processPossibleTargetCloser [my jget associatedAdvancedRTSGameLayer] [self] $layerInterface $anotherTargetDistance
            my setTarget $layerInterface $anotherTargetDistance
        }
            return
        }
        return [next {*}$args]
    }
    

    method teleportIfNoProgress {} {
        my variable nextUnvisitedPathGeographicMapCellPosition
        if {[expr {[my isTrackingWaypoint] || [[[my jget associatedAdvancedRTSGameLayer] getParentLayer] isDestroyed]}]} {
            if {[expr {[[my jget progressTimeDelayHelper] isTimeTNT] && [expr {$nextUnvisitedPathGeographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]}]} {
                [my jget associatedAdvancedRTSGameLayer] teleportTo $nextUnvisitedPathGeographicMapCellPosition
            }
            if {[[my getCompleteTimeDelayHelper] isTimeTNT]} {
                set geographicMapCellPosition [[[my jget currentGeographicMapCellHistoryP] getTracked] get [jint [expr {[[my jget currentGeographicMapCellHistoryP] getSize] - 1}]]]
                [my jget associatedAdvancedRTSGameLayer] teleportTo $geographicMapCellPosition
            }
        }
    }
    
    method setTarget {args} {
        if {[llength $args] == 2} {
            lassign $args layerInterface anotherTargetDistance
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] setTarget [my jget associatedAdvancedRTSGameLayer] [self] $layerInterface $anotherTargetDistance
        [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget TARGET] [[::BasicColorFactory::getInstance] jget GREEN]
        [my jget associatedAdvancedRTSGameLayer] setLoad 0
        my setCurrentTargetDistance $anotherTargetDistance
        my setCurrentTargetLayerInterface $layerInterface
        my setTrackingWaypoint false
        [my jget targetList] clear
        if {[expr {[expr {![my isCloseRange $layerInterface $anotherTargetDistance]}] && [my canInsertWaypoint 0 [my jget currentTargetLayerInterfaceP]]}]} {
            set geographicMapCellPosition [[my jget associatedAdvancedRTSGameLayer] getCurrentGeographicMapCellPosition]
            set pathFindingLayerInterface [my jget currentTargetLayerInterfaceP]
            set waypoint [[$pathFindingLayerInterface getWaypointBehavior] getWaypoint]
            set list [$waypoint getPathsListFromCacheOnly $geographicMapCellPosition]
            my setWaypointPathsList $list
            if {[expr {[my jget waypointPathsListP] eq {}}]} {
                my jset targetWithoutCachedPathLayerInterface [my jget currentTargetLayerInterfaceP]
            } elseif {[expr {[[my jget waypointPathsListP] size] != 0}]} {
                my setTargetPath
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    method setTargetPath {args} {
        if {[llength $args] == 0} {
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
            return
        }
        return [next {*}$args]
    }
    

    method setGeographicMapCellHistoryPath {geographicMapCellPositionBasicArrayList} {
        my setCurrentPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my jset nextUnvisitedPathGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        my [jsupermethod [self class] setGeographicMapCellHistoryPath] $geographicMapCellPositionBasicArrayList
    }
    
    method processWaypoint {args} {
        if {[llength $args] == 0} {
        my variable unitWaypointStrings basicColorFactory
        set size [[my jget targetList] size]
        if {[expr {$size > 0}]} {
            set targetLayer [[my jget targetList] get 0]
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processWaypoint [my jget associatedAdvancedRTSGameLayer] [self] $targetLayer $size
            if {[$targetLayer isDestroyed]} {
                [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [$unitWaypointStrings jget WAYPOINT_DESTROYED_SHORT] [$basicColorFactory jget YELLOW]
                my removeWaypoint $targetLayer [$unitWaypointStrings jget WAYPOINT_DESTROYED]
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
                        [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [$unitWaypointStrings jget ALL_VISITED_SHORT] [$basicColorFactory jget GREEN]
                        my removeWaypoint [my jget currentTargetLayerInterfaceP] [$unitWaypointStrings jget ALL_VISITED]
                    }
                } elseif {[expr {[expr {[my jget currentTargetLayerInterfaceP] eq {}}] || [my jget waypointOverridesAttacking]}]} {
                    set list [[[$targetLayer getWaypointBehavior] getWaypoint] getPathsListFromCacheOnly $geographicMapCellPosition]
                    my setWaypointPathsList $list
                    if {[expr {[my jget waypointPathsListP] eq {}}]} {
                        my jset waitingOnWaypointPath true
                        [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [$unitWaypointStrings jget THINKING] [$basicColorFactory jget GREEN]
                        my runWaypointPathTask $targetLayer
                        return
                    }
                    my setWaypointPath $targetLayer
                }
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    method wander {args} {
        if {[llength $args] == 0} {
        my variable unitWaypointStrings wanderPathsList
        if {[[my jget currentGeographicMapCellHistoryP] isAllVisited2]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] wander [my jget associatedAdvancedRTSGameLayer]
            [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [$unitWaypointStrings jget WANDERING] [[my jget basicColorFactory] jget RED]
            $wanderPathsList clear
            $wanderPathsList add [[my jget associatedAdvancedRTSGameLayer] getSurroundingGeographicMapCellPositionList]
            my setRandomGeographicMapCellHistory $wanderPathsList
        }
        my visitIfAtMidPoint [my getCurrentPathGeographicMapCellPosition]
        my updateCurrentPathGeographicMapCellPosition
        [my jget associatedAdvancedRTSGameLayer] trackTo [$unitWaypointStrings jget NEXT_PATH_NODE]
            return
        }
        return [next {*}$args]
    }
    

    method visitIfAtMidPoint {geographicMapCellPosition} {
        my variable afterNextUnvisitedPathGeographicMapCellPosition
        set unitLayer [my jget associatedAdvancedRTSGameLayer]
        if {[expr {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}] && [expr {[my jget nextUnvisitedPathGeographicMapCellPosition] eq $geographicMapCellPosition}]}]} {
            set point [$geographicMapCellPosition getMidPoint]
            set afterNextPoint [$afterNextUnvisitedPathGeographicMapCellPosition getMidPoint]
            set beyondMidPoint true
            if {[expr {[$geographicMapCellPosition getColumn] == [$afterNextUnvisitedPathGeographicMapCellPosition getColumn]}]} {
            } elseif {[expr {[$point getX] < [$afterNextPoint getX]}]} {
                if {[expr {[jint [expr {[$unitLayer getXP] + [$unitLayer getHalfWidth]}]] < [$point getX]}]} {
                    set beyondMidPoint false
                }
            } else {
                if {[expr {[jint [expr {[$unitLayer getXP] + [$unitLayer getHalfWidth]}]] > [$point getX]}]} {
                    set beyondMidPoint false
                }
            }
            if {[expr {[$geographicMapCellPosition getRow] == [$afterNextUnvisitedPathGeographicMapCellPosition getRow]}]} {
            } elseif {[expr {[$point getY] < [$afterNextPoint getY]}]} {
                if {[expr {[jint [expr {[$unitLayer getYP] + [$unitLayer getHalfHeight]}]] < [$point getY]}]} {
                    set beyondMidPoint false
                }
            } else {
                if {[expr {[jint [expr {[$unitLayer getYP] + [$unitLayer getHalfHeight]}]] > [$point getY]}]} {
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
        my variable targetWithoutCachedPathLayerInterface
        my jset targetWithoutCachedPathLayerInterface [::CollidableDestroyableDamageableLayer::getNullInstance]
        for {set index [jint [expr {[[my getPossibleTargetList] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set layerInterface [[my getPossibleTargetList] get $index]
            if {[$layerInterface isDestroyed]} {
                [my getPossibleTargetList] remove $layerInterface
            } else {
                my onEnemyMovement $layerInterface
            }
        }
        if {[expr {$targetWithoutCachedPathLayerInterface ne [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            my jset waitingOnTargetPath true
            [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [[my jget unitWaypointStrings] jget THINKING_ABOUT_TARGET] [[my jget basicColorFactory] jget GREEN]
            my runWaypointPathTask [my jget currentTargetLayerInterfaceP]
        }
        [my getPossibleTargetList] clear
    }
    
    method processTargeting {args} {
        if {[llength $args] == 0} {
        my variable unitWaypointStrings basicColorFactory
        if {[expr {[expr {[my jget currentTargetLayerInterfaceP] != [::CollidableDestroyableDamageableLayer::getNullInstance]}] && [expr {[my isInSensorRange [my jget currentTargetLayerInterfaceP] [my getCurrentTargetDistance]] || [my isTrackingWaypoint]}]}]} {
            if {[[my jget currentTargetLayerInterfaceP] isDestroyed]} {
                [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] targetDestroyed [my jget associatedAdvancedRTSGameLayer]
                [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [$unitWaypointStrings jget KILL] [$basicColorFactory jget ORANGE]
                my clearTarget
                return
            }
            set dx 0
            set dy 0
            if {[my isTrackingWaypoint]} {
                my updateCurrentPathGeographicMapCellPosition
                set point [[my jget nextUnvisitedPathGeographicMapCellPosition] getMidPoint]
                set dx [jint [expr {[jint [expr {[[my jget associatedAdvancedRTSGameLayer] getXP] + [[my jget associatedAdvancedRTSGameLayer] getHalfWidth]}]] - [$point getX]}]]
                set dy [jint [expr {[jint [expr {[[my jget associatedAdvancedRTSGameLayer] getYP] + [[my jget associatedAdvancedRTSGameLayer] getHalfHeight]}]] - [$point getY]}]]
                [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processTargeting [my jget associatedAdvancedRTSGameLayer] $dx $dy
            } else {
                [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] processTargetingNonWayPoint [my jget associatedAdvancedRTSGameLayer] $dx $dy
                set dx [jint [expr {[jint [expr {[[my jget associatedAdvancedRTSGameLayer] getXP] + [[my jget associatedAdvancedRTSGameLayer] getHalfWidth]}]] - [jint [expr {[[my jget currentTargetLayerInterfaceP] getXP] + [[my jget currentTargetLayerInterfaceP] getHalfWidth]}]]}]]
                set dy [jint [expr {[jint [expr {[[my jget associatedAdvancedRTSGameLayer] getYP] + [[my jget associatedAdvancedRTSGameLayer] getHalfHeight]}]] - [jint [expr {[[my jget currentTargetLayerInterfaceP] getYP] + [[my jget currentTargetLayerInterfaceP] getHalfHeight]}]]}]]
            }
            [my jget associatedAdvancedRTSGameLayer] trackToDXY $dx $dy
        } else {
            if {[[[my jget associatedAdvancedRTSGameLayer] getParentLayer] isDestroyed]} {
                my wander
            } else {
                if {[[my jget associatedAdvancedRTSGameLayer] jget showMoreCaptionStates]} {
                    [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [$unitWaypointStrings jget STOP] [$basicColorFactory jget YELLOW]
                }
                [my jget associatedAdvancedRTSGameLayer] allStop
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method updateCurrentPathGeographicMapCellPosition {} {
        my variable nextUnvisitedPathGeographicMapCellPosition
        my setLastPathGeographicMapCellPosition [my getCurrentPathGeographicMapCellPosition]
        my setCurrentPathGeographicMapCellPosition $nextUnvisitedPathGeographicMapCellPosition
        my jset nextUnvisitedPathGeographicMapCellPosition [[my jget currentGeographicMapCellHistoryP] getFirstUnvisited]
        my jset afterNextUnvisitedPathGeographicMapCellPosition [[my jget currentGeographicMapCellHistoryP] getAfterIfNotLast $nextUnvisitedPathGeographicMapCellPosition]
        if {[expr {[my getCurrentPathGeographicMapCellPosition] ne $nextUnvisitedPathGeographicMapCellPosition}]} {
            [my jget progressTimeDelayHelper] setStartTimeTNT
        }
    }
    

    method setWaypointPath {waypointLayer} {
        my variable unitWaypointStrings
        if {[expr {[[my jget waypointPathsListP] size] != 0}]} {
            my setCurrentTargetLayerInterface $waypointLayer
            set MAX [::Integer::staticGet_MAX_VALUE]
            my setCurrentTargetDistance $MAX
            my setRandomGeographicMapCellHistory [my jget waypointPathsListP]
        } else {
            [[$waypointLayer getWaypointBehavior] getWaypoint] visit [my jget associatedAdvancedRTSGameLayer]
            [[my jget associatedAdvancedRTSGameLayer] getCaptionAnimationHelper] update [$unitWaypointStrings jget ALREADY_THERE_SHORT] [[my jget basicColorFactory] jget YELLOW]
            my removeWaypoint $waypointLayer [$unitWaypointStrings jget ALREADY_THERE]
        }
    }
    

    method runWaypointPathTask {waypointLayer} {
        my variable waypointPathRunnable
        my setWaypointPathsList [::UnitWaypointBehavior2::staticGet_runningWaypointPathList]
        if {[$waypointPathRunnable isRunning]} {
            ::error [jexception Exception "Should never be running here"]
        }
        $waypointPathRunnable setRunning true
        $waypointPathRunnable setUnitLayer [my jget associatedAdvancedRTSGameLayer]
        $waypointPathRunnable setTargetLayer $waypointLayer
        [my jget pathFindingThreadPool] runTask $waypointPathRunnable
    }
    
    method removeWaypoint {args} {
        if {[llength $args] == 2} {
            lassign $args waypointLayer reason
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] removeWaypoint [my jget associatedAdvancedRTSGameLayer] [self] $waypointLayer $reason
        [my jget targetList] remove $waypointLayer
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] removeWaypointList [my jget associatedAdvancedRTSGameLayer] [self] [my jget targetList]
        if {[expr {[my jget currentTargetLayerInterfaceP] eq $waypointLayer}]} {
            [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] removeWaypointClear [my jget associatedAdvancedRTSGameLayer]
            my clearTarget
        }
            return
        }
        return [next {*}$args]
    }
    
    method clearTarget {args} {
        if {[llength $args] == 0} {
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] clearTarget [my jget associatedAdvancedRTSGameLayer]
        my setCurrentTargetLayerInterface [::CollidableDestroyableDamageableLayer::getNullInstance]
        my setTrackingWaypoint false
        set MAX [::Integer::staticGet_MAX_VALUE]
        my setCurrentTargetDistance $MAX
        [::TrackingEventHandler::getInstance] fireEvent [[my jget associatedAdvancedRTSGameLayer] getTrackingEvent]
            return
        }
        return [next {*}$args]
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
        return [expr {$targetDistance < [jint [expr {[my jget closeRange] + [$layerInterface getHalfHeight]}]]}]
    }
    

    method isInSensorRange {layerInterface targetDistance} {
        return [expr {$targetDistance < [jint [expr {[my jget sensorRange] + [$layerInterface getHalfHeight]}]]}]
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
            $stringBuffer appendint [my getCurrentTargetDistance]
        }
        return [jstr $stringBuffer]
    }
    
    method addWaypointFromUser {args} {
        if {[llength $args] == 1} {
            lassign $args advancedRTSGameLayer
        if {[$advancedRTSGameLayer isDestroyed]} {
            ::error [jexception Exception [string cat "Trying to add a dead: " [jstr $advancedRTSGameLayer]]]
        }
        [[my jget associatedAdvancedRTSGameLayer] jget waypoint2LogHelperP] addWaypointFromUser [my jget associatedAdvancedRTSGameLayer] $advancedRTSGameLayer
        [my jget targetList] clear
        [my jget targetList] add $advancedRTSGameLayer
        my clearTarget
            return
        }
        return [next {*}$args]
    }
    

    method addBuildingChase {allbinaryLayer cellPosition} {
        my variable buildingSteeringVisitor
        if {[expr {![[$buildingSteeringVisitor getList] contains $allbinaryLayer]}]} {
            [$buildingSteeringVisitor getList] add $allbinaryLayer
            [$buildingSteeringVisitor getPositionList] add $cellPosition
        }
        if {[expr {![[my getSteeringVisitorList] contains $buildingSteeringVisitor]}]} {
            [my getSteeringVisitorList] add $buildingSteeringVisitor
        }
    }
    

    method buildingChase {allbinaryLayer cellPosition} {
        return [[my jget associatedAdvancedRTSGameLayer] buildingChase $allbinaryLayer $cellPosition]
    }
}
jregisterclass {org.allbinary.game.layer.unit.UnitWaypointBehavior2} ::UnitWaypointBehavior2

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
    method initDefaults_UnitWaypointBehavior2_BuildingSteeringVisitor {} {
        my variable jouter positionList
        set jouter {}
        set positionList {}
    }
    method initFields_UnitWaypointBehavior2_BuildingSteeringVisitor {} {
            
            my jset positionList [::BasicArrayListD new]
        return
    }
        

        method visit {anyType} {
            set logUtil [::LogUtil::getInstance]
            try {
                if {[expr {[[my getList] size] > 0}]} {
                    set allbinaryLayer [[my getList] get 0]
                    set cellPosition [[my getPositionList] get 0]
                    set clear [[my jget jouter] buildingChase $allbinaryLayer $cellPosition]
                    if {$clear} {
                        [my getList] clear
                        [my jget positionList] clear
                        return [[::NullUtil::getInstance] jget NULL_OBJECT]
                    }
                    return [[::BooleanFactory::getInstance] jget FALSE]
                }
                return [[::NullUtil::getInstance] jget NULL_OBJECT]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] "visit" $e
                return [[::NullUtil::getInstance] jget NULL_OBJECT]
            }
        }
        

        method getPositionList {} {
            return [my jget positionList]
        }
        
    constructor {jouter} {
        my initDefaults_UnitWaypointBehavior2_BuildingSteeringVisitor
        next
        my initFields_UnitWaypointBehavior2_BuildingSteeringVisitor
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.game.layer.unit.UnitWaypointBehavior2_BuildingSteeringVisitor} ::UnitWaypointBehavior2_BuildingSteeringVisitor

namespace eval ::UnitWaypointBehavior2_BuildingSteeringVisitor {
}


