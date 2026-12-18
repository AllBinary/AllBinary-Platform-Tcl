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
# package org.allbinary.game.ag.ai
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicAI}

if {[info object isa class ::DiveAndDirectionalTrackingAI]} {
    oo::define ::DiveAndDirectionalTrackingAI superclass ::BasicAI
} else {
oo::class create ::DiveAndDirectionalTrackingAI {
    superclass ::BasicAI
}
}

oo::define ::DiveAndDirectionalTrackingAI {
    method initDefaults_DiveAndDirectionalTrackingAI {} {
        my variable mathUtil directionFactory gameTickTimeDelayHelper timeDelayHelper list directionalInterface velocityInterface directionToKeyMap initialDropped diveP directionOfTarget MIN_DISTANCE lastTrackingLayerInterface artificialIntelligenceInterface aiVistor lastDirection
        set mathUtil {}
        set directionFactory {}
        set gameTickTimeDelayHelper {}
        set timeDelayHelper {}
        set list {}
        set directionalInterface {}
        set velocityInterface {}
        set directionToKeyMap {}
        set initialDropped false
        set diveP false
        set directionOfTarget {}
        set MIN_DISTANCE 0
        set lastTrackingLayerInterface {}
        set artificialIntelligenceInterface {}
        set aiVistor {}
        set lastDirection {}
    }
    method initFields_DiveAndDirectionalTrackingAI {} {
        my jset mathUtil [::MathUtil::getInstance]
        my jset directionFactory [::DirectionFactory::getInstance]
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        my jset timeDelayHelper [::TimeDelayHelper new 500]
        my jset list [::BasicArrayListD new]
        
        
        my jset directionToKeyMap [jarrayfrom [list [::Canvas::staticGet_LEFT] [::Canvas::staticGet_DOWN] [::Canvas::staticGet_UP] [::Canvas::staticGet_RIGHT]] {INT}]
        
        
        my jset directionOfTarget [::Direction::getInstance 0]
        my jset MIN_DISTANCE 40
        my jset lastTrackingLayerInterface [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]
        
        
        my jset lastDirection [[::DirectionFactory::getInstance] jget NO_DIRECTION]
        return
    }
    
    constructor {ownerLayerInterface artificialIntelligenceInterface gameInput visitor} {
        my initDefaults_DiveAndDirectionalTrackingAI
        next $ownerLayerInterface $gameInput
        my initFields_DiveAndDirectionalTrackingAI
        my jset aiVistor $visitor
        my jset artificialIntelligenceInterface $artificialIntelligenceInterface
        set directionalCompositeInterface [my getOwnerLayerInterface]
        my jset directionalInterface [$directionalCompositeInterface getDirectionalInterface]
        set velocityInterfaceCompositeInterface [my getOwnerLayerInterface]
        my jset velocityInterface [$velocityInterfaceCompositeInterface getVelocityProperties]
        [::DestroyedEventHandler::getInstance] addListenerInterface [self]
        my init
    }
    

    method processAI {allBinaryLayerManager} {
        if {[my isBeyondTarget]} {
            my init
            [my jget velocityInterface] zero
        }
        if {[expr {![my jget diveP]}]} {
            my target $allBinaryLayerManager
        } else {
            my dive
            my attack
        }
        [my jget list] clear
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        my jset diveP false
        my jset directionOfTarget [[::DirectionFactory::getInstance] jget NOT_BORDERED_WITH]
        [::TrackingEventHandler::getInstance] addListenerInterface [self]
            return
        }
        return [next {*}$args]
    }
    

    method target {allBinaryLayerManager} {
        my variable mathUtil list initialDropped directionOfTarget MIN_DISTANCE lastTrackingLayerInterface
        if {[expr {[$list size] == 0}]} {
            return
        }
        set lastTrackingEvent [$list removeAt 0]
        my jset lastTrackingLayerInterface [$lastTrackingEvent getLayerInterface]
        set layerInterface $lastTrackingLayerInterface
        set ownerLayerInterface [my getOwnerLayerInterface]
        set groupArray [$layerInterface getGroupInterface]
        set ownerGroupArray [$ownerLayerInterface getGroupInterface]
        if {[expr {$groupArray eq $ownerGroupArray}]} {
            return
        }
        set x [$lastTrackingLayerInterface getXP]
        set y [$lastTrackingLayerInterface getYP]
        set yDistance [jint [expr {[jint [expr {[$ownerLayerInterface getYP] - $y}]] - [$ownerLayerInterface getHeight]}]]
        set xDistance [jint [expr {[jint [expr {[$ownerLayerInterface getXP] - $x}]] - [$ownerLayerInterface getWidth]}]]
        set directionFactory [::DirectionFactory::getInstance]
        if {[expr {[$mathUtil abs $yDistance] > [$mathUtil abs $xDistance]}]} {
            if {[expr {$yDistance > $MIN_DISTANCE}]} {
                my jset directionOfTarget [$directionFactory jget UP]
            } elseif {[expr {$yDistance < [expr {-$MIN_DISTANCE}]}]} {
                my jset directionOfTarget [$directionFactory jget DOWN]
            }
        } else {
            if {[expr {$xDistance > $MIN_DISTANCE}]} {
                my jset directionOfTarget [$directionFactory jget LEFT]
            } elseif {[expr {$xDistance < [expr {-$MIN_DISTANCE}]}]} {
                my jset directionOfTarget [$directionFactory jget RIGHT]
            }
        }
        if {[expr {[expr {!$initialDropped}] && [expr {$directionOfTarget ne [$directionFactory jget NOT_BORDERED_WITH]}]}]} {
            my drop
        }
        if {$initialDropped} {
            if {[expr {[expr {$directionOfTarget eq [$directionFactory jget UP]}] || [expr {$directionOfTarget eq [$directionFactory jget DOWN]}]}]} {
                my verticalTargeting $x
            } elseif {[expr {[expr {$directionOfTarget eq [$directionFactory jget LEFT]}] || [expr {$directionOfTarget eq [$directionFactory jget RIGHT]}]}]} {
                my horizontalTargeting $y
            } else {
                [my jget artificialIntelligenceInterface] processAI $allBinaryLayerManager
            }
        }
    }
    

    method verticalTargeting {x} {
        set ownerLayerInterface [my getOwnerLayerInterface]
        if {[expr {[$ownerLayerInterface getXP] < $x}]} {
            my moveRight
        }
        if {[expr {[$ownerLayerInterface getXP] > $x}]} {
            my moveLeft
        }
        if {[expr {[expr {[$ownerLayerInterface getXP] > [jint [expr {$x - 3}]]}] && [expr {[$ownerLayerInterface getXP] < [jint [expr {$x + 3}]]}]}]} {
            my setDive
        }
    }
    

    method horizontalTargeting {y} {
        set ownerLayerInterface [my getOwnerLayerInterface]
        if {[expr {[$ownerLayerInterface getYP] < $y}]} {
            my moveDown
        }
        if {[expr {[$ownerLayerInterface getYP] > $y}]} {
            my moveUp
        }
        if {[expr {[expr {[$ownerLayerInterface getYP] > [jint [expr {$y - 3}]]}] && [expr {[$ownerLayerInterface getYP] < [jint [expr {$y + 3}]]}]}]} {
            my setDive
        }
    }
    

    method setDive {} {
        my jset diveP true
        [my jget velocityInterface] zero
        [::TrackingEventHandler::getInstance] removeListener [self]
    }
    

    method moveRight {} {
        my setLastDirection [[my jget directionFactory] jget RIGHT]
        [my jget directionalInterface] setFrameByDirection [my jget lastDirection]
        [my jget aiVistor] visit [self]
    }
    

    method moveLeft {} {
        my setLastDirection [[my jget directionFactory] jget LEFT]
        [my jget directionalInterface] setFrameByDirection [my jget lastDirection]
        [my jget aiVistor] visit [self]
    }
    

    method moveDown {} {
        my setLastDirection [[my jget directionFactory] jget DOWN]
        [my jget directionalInterface] setFrameByDirection [my jget lastDirection]
        [my jget aiVistor] visit [self]
    }
    

    method moveUp {} {
        my setLastDirection [[my jget directionFactory] jget UP]
        [my jget directionalInterface] setFrameByDirection [my jget lastDirection]
        [my jget aiVistor] visit [self]
    }
    

    method dive {} {
        [my jget directionalInterface] setFrameByDirection [my jget directionOfTarget]
        [my jget aiVistor] visit [self]
    }
    

    method attack {} {
        my [jsupermethod [self class] processKeyAI] [::Canvas::staticGet_KEY_NUM1]
    }
    

    method drop {} {
        if {[[my jget timeDelayHelper] isTime [[my jget gameTickTimeDelayHelper] jget startTime]]} {
            my jset initialDropped true
            [my jget aiVistor] visit [self]
        }
    }
    

    method isBeyondTarget {} {
        my variable directionFactory directionOfTarget MIN_DISTANCE lastTrackingLayerInterface
        if {[expr {$directionOfTarget eq [$directionFactory jget DOWN]}]} {
            if {[expr {[[my getOwnerLayerInterface] getYP] > [jint [expr {[$lastTrackingLayerInterface getYP] + $MIN_DISTANCE}]]}]} {
                return true
            } else {
                return false
            }
        } elseif {[expr {$directionOfTarget eq [$directionFactory jget UP]}]} {
            if {[expr {[[my getOwnerLayerInterface] getYP] < [jint [expr {[$lastTrackingLayerInterface getYP] + $MIN_DISTANCE}]]}]} {
                return true
            } else {
                return false
            }
        } elseif {[expr {$directionOfTarget eq [$directionFactory jget RIGHT]}]} {
            if {[expr {[[my getOwnerLayerInterface] getXP] > [jint [expr {[$lastTrackingLayerInterface getXP] + $MIN_DISTANCE}]]}]} {
                return true
            } else {
                return false
            }
        } elseif {[expr {$directionOfTarget eq [$directionFactory jget LEFT]}]} {
            if {[expr {[[my getOwnerLayerInterface] getXP] < [jint [expr {[$lastTrackingLayerInterface getXP] + $MIN_DISTANCE}]]}]} {
                return true
            } else {
                return false
            }
        } else {
            return false
        }
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onMovement {trackingEvent} {
        [my jget list] add $trackingEvent
    }
    

    method onDestroyed {destroyedEvent} {
        if {[expr {[my getOwnerLayerInterface] == [$destroyedEvent getLayerInterface]}]} {
            [::TrackingEventHandler::getInstance] removeListener [self]
            [::DestroyedEventHandler::getInstance] removeListener [self]
        }
    }
    

    method setLastDirection {lastDirection} {
        my jset lastDirection $lastDirection
        set value [[my getLastDirection] getValue]
        if {[expr {$value < 4}]} {
            my [jsupermethod [self class] setLastKey] [[my jget directionToKeyMap] get $value]
        }
    }
    

    method setLastKey {lastKey} {
        my variable lastDirection
        my [jsupermethod [self class] setLastKey] $lastKey
        if {[expr {[my getLastKey] == [::Canvas::staticGet_LEFT]}]} {
            my jset lastDirection [[::DirectionFactory::getInstance] jget LEFT]
        } elseif {[expr {[my getLastKey] == [::Canvas::staticGet_DOWN]}]} {
            my jset lastDirection [[::DirectionFactory::getInstance] jget DOWN]
        } elseif {[expr {[my getLastKey] == [::Canvas::staticGet_UP]}]} {
            my jset lastDirection [[::DirectionFactory::getInstance] jget UP]
        } elseif {[expr {[my getLastKey] == [::Canvas::staticGet_RIGHT]}]} {
            my jset lastDirection [[::DirectionFactory::getInstance] jget RIGHT]
        }
    }
    

    method getLastDirection {} {
        return [my jget lastDirection]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my [jsupermethod [self class] toString]]
        $stringBuffer append " LastDirection: "
        $stringBuffer append [[::StringUtil::getInstance] toString1 [my getLastDirection]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI} ::DiveAndDirectionalTrackingAI {::TrackingEventListenerInterface ::DestroyedEventListenerInterface}

namespace eval ::DiveAndDirectionalTrackingAI {
}


