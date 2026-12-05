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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointPathRunnableBase ::ARunnable ::ARunnable ::ARunnable}

if {[info object isa class ::MultipassWaypointPathRunnable]} {
    oo::define ::MultipassWaypointPathRunnable superclass ::WaypointPathRunnableBase
} else {
oo::class create ::MultipassWaypointPathRunnable {
    superclass ::WaypointPathRunnableBase
}
}

oo::define ::MultipassWaypointPathRunnable {
    method initFields_MultipassWaypointPathRunnable {} {
        my jset logUtil {}
        my jset basicArrayListUtil {}
        my jset multipassState {}
        my jset done false
        my jset list {}
        my jset pathFindingInfo {}
        my jset FIRST_RUNNABLE {}
        my jset SECOND_RUNNABLE {}
        my jset END_RUNNABLE {}
        my jset ALREADY_ENDED_RUNNABLE {}
        my jset currentPassRunnable {}
        my jset logUtil [::LogUtil::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        my jset multipassState [::MultipassState new]
        my jset done false
        my jset list [[my jget basicArrayListUtil] getImmutableInstance]
        my jset pathFindingInfo [[::NullUtil::getInstance] jget NULL_OBJECT]
        my jset FIRST_RUNNABLE [::MultipassWaypointPathRunnable_FirstRunnable new [self]]
        my jset SECOND_RUNNABLE [::MultipassWaypointPathRunnable_SecondRunnable new [self]]
        my jset END_RUNNABLE [::MultipassWaypointPathRunnable_EndRunnable new [self]]
        my jset ALREADY_ENDED_RUNNABLE [apply {{jbase args} {set jo [$jbase new {*}$args]; oo::objdefine $jo {
        

        method run {} {
            error [jexception RuntimeException {}]
        }
    }; return $jo}} ::ARunnable]
        my jset currentPassRunnable [my jget FIRST_RUNNABLE]
        return
    }
    

    constructor {} {
        next
        my initFields_MultipassWaypointPathRunnable
    }
    

    method setRunning {isRunning} {
        my jset runningP $isRunning
        if {[my jget runningP]} {
            my reset
            my jset done false
        }
    }
    

    method run {} {
        set logUtil [::LogUtil::getInstance]
        try {
            [my jget currentPassRunnable] run
        } on error {e} {
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            my setRunning false
        }
    }
    

    method reset2 {} {
        [my jget multipassState] jset step 0
        [my jget multipassState] jset iteration 0
        [my jget multipassState] jset iteration2 0
        my jset pathFindingInfo [[::NullUtil::getInstance] jget NULL_OBJECT]
    }
    

    method finish {} {
        my reset2
        my jset currentPassRunnable [my jget ALREADY_ENDED_RUNNABLE]
        my jset done true
    }
    

    method isDone {} {
        return [my jget done]
    }
    

    method reset {} {
        my reset2
        my jset currentPassRunnable [my jget FIRST_RUNNABLE]
        my jset done false
    }
    

    method processFirstRunnable {} {
        try {
            [[my jget pathFindingLayer] getWaypointRunnableLogHelper] start [my jget pathFindingLayer]
            my reset2
            set geographicMapCellPosition [[my jget pathFindingLayer] getCurrentGeographicMapCellPosition]
            if {[expr {$geographicMapCellPosition eq {}}]} {
                error [jexception Exception "Should never be running here"]
            }
            my jset pathFindingInfo [[[[my jget targetPathFindingLayer] getWaypointBehavior] getWaypoint] getPathFindingInfo $geographicMapCellPosition]
            set localPathFindingInfo [my jget pathFindingInfo]
            my jset list [[[[my jget targetPathFindingLayer] getWaypointBehavior] getWaypoint] getPathsList $geographicMapCellPosition $localPathFindingInfo [my jget multipassState]]
            if {[expr {[my jget list] ne [[my jget basicArrayListUtil] getImmutableInstance]}]} {
                [my jget END_RUNNABLE] run
            } else {
                my jset currentPassRunnable [my jget SECOND_RUNNABLE]
            }
        } on error {e} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            my setRunning false
            my finish
        }
    }
    

    method processSecondRunnable {} {
        try {
            set geographicMapCellPosition [[my jget pathFindingLayer] getCurrentGeographicMapCellPosition]
            set localPathFindingInfo [my jget pathFindingInfo]
            my jset list [[[[my jget targetPathFindingLayer] getWaypointBehavior] getWaypoint] getPathsList $geographicMapCellPosition $localPathFindingInfo [my jget multipassState]]
            if {[expr {[my jget list] ne [[my jget basicArrayListUtil] getImmutableInstance]}]} {
                [my jget END_RUNNABLE] run
            }
        } on error {e} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            my setRunning false
            my finish
        }
    }
    

    method processEndRunnable {} {
        try {
            set waypointBehavior [[my jget pathFindingLayer] getWaypointBehavior]
            $waypointBehavior setWaypointPathsList [my jget list]
            [[my jget pathFindingLayer] getWaypointRunnableLogHelper] end [my jget pathFindingLayer]
        } on error {e} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            my setRunning false
        }
        my finish
    }
}

namespace eval ::MultipassWaypointPathRunnable {
}

if {[info object isa class ::MultipassWaypointPathRunnable_FirstRunnable]} {
    oo::define ::MultipassWaypointPathRunnable_FirstRunnable superclass ::ARunnable
} else {
oo::class create ::MultipassWaypointPathRunnable_FirstRunnable {
    superclass ::ARunnable
}
}

oo::define ::MultipassWaypointPathRunnable_FirstRunnable {
    method initFields_MultipassWaypointPathRunnable_FirstRunnable {} {
        my jset multipassWaypointPathRunnable {}
            
        return
    }
        

        constructor {multipassWaypointPathRunnable} {
        next
        my initFields_MultipassWaypointPathRunnable_FirstRunnable
            my jset multipassWaypointPathRunnable $multipassWaypointPathRunnable
        }
        

        method run {} {
            [my jget multipassWaypointPathRunnable] processFirstRunnable
        }
}

namespace eval ::MultipassWaypointPathRunnable_FirstRunnable {
}

#    private boolean first = true;
if {[info object isa class ::MultipassWaypointPathRunnable_SecondRunnable]} {
    oo::define ::MultipassWaypointPathRunnable_SecondRunnable superclass ::ARunnable
} else {
oo::class create ::MultipassWaypointPathRunnable_SecondRunnable {
    superclass ::ARunnable
}
}

oo::define ::MultipassWaypointPathRunnable_SecondRunnable {
    method initFields_MultipassWaypointPathRunnable_SecondRunnable {} {
        my jset multipassWaypointPathRunnable {}
            
        return
    }
        

        constructor {multipassWaypointPathRunnable} {
        next
        my initFields_MultipassWaypointPathRunnable_SecondRunnable
            my jset multipassWaypointPathRunnable $multipassWaypointPathRunnable
        }
        

        method run {} {
            [my jget multipassWaypointPathRunnable] processSecondRunnable
        }
}

namespace eval ::MultipassWaypointPathRunnable_SecondRunnable {
}

if {[info object isa class ::MultipassWaypointPathRunnable_EndRunnable]} {
    oo::define ::MultipassWaypointPathRunnable_EndRunnable superclass ::ARunnable
} else {
oo::class create ::MultipassWaypointPathRunnable_EndRunnable {
    superclass ::ARunnable
}
}

oo::define ::MultipassWaypointPathRunnable_EndRunnable {
    method initFields_MultipassWaypointPathRunnable_EndRunnable {} {
        my jset multipassWaypointPathRunnable {}
            
        return
    }
        

        constructor {multipassWaypointPathRunnable} {
        next
        my initFields_MultipassWaypointPathRunnable_EndRunnable
            my jset multipassWaypointPathRunnable $multipassWaypointPathRunnable
        }
        

        method run {} {
            [my jget multipassWaypointPathRunnable] processEndRunnable
        }
}

namespace eval ::MultipassWaypointPathRunnable_EndRunnable {
}


