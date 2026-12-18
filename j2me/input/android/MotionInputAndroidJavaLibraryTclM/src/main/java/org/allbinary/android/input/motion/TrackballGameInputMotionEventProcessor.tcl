#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MotionEventProcessor}

if {[info object isa class ::TrackballGameInputMotionEventProcessor]} {
    oo::define ::TrackballGameInputMotionEventProcessor superclass ::MotionEventProcessor
} else {
oo::class create ::TrackballGameInputMotionEventProcessor {
    superclass ::MotionEventProcessor
}
}

oo::define ::TrackballGameInputMotionEventProcessor {
    method initDefaults_TrackballGameInputMotionEventProcessor {} {
        my variable logUtil listener commonStrings
        set logUtil {}
        set listener {}
        set commonStrings {}
    }
    method initFields_TrackballGameInputMotionEventProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset listener [::SingleKeyPressGameKeyFromMotionGestureEventListener new]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TrackballGameInputMotionEventProcessor
        next
        my initFields_TrackballGameInputMotionEventProcessor
    }
    

    method process {motionEvent} {
        my variable listener commonStrings
        try {
            set x [$motionEvent getX]
            set y [$motionEvent getY]
            if {[expr {$x < 0.0}]} {
                $listener onCompleteMotionGestureInputEvent [::LeftTrackballInputToGameKeyEventAction::getInstance]
            } elseif {[expr {$x > 0.0}]} {
                $listener onCompleteMotionGestureInputEvent [::RightTrackballInputToGameKeyEventAction::getInstance]
            }
            if {[expr {$y < 0.0}]} {
                $listener onCompleteMotionGestureInputEvent [::UpTrackballInputToGameKeyEventAction::getInstance]
            } elseif {[expr {$y > 0.0}]} {
                $listener onCompleteMotionGestureInputEvent [::DownTrackballInputToGameKeyEventAction::getInstance]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget PROCESS] $e
        }
    }
}
jregisterclass {org.allbinary.android.input.motion.TrackballGameInputMotionEventProcessor} ::TrackballGameInputMotionEventProcessor

namespace eval ::TrackballGameInputMotionEventProcessor {
    variable PROCESSORValue {}
    variable PROCESSORSet 0
    proc staticGet_PROCESSOR {} {
        variable PROCESSORValue
        variable PROCESSORSet
        if {!$PROCESSORSet} {
            set PROCESSORSet 1
            set PROCESSORValue [::TrackballGameInputMotionEventProcessor new]
        }
        return $PROCESSORValue
    }
    proc staticSet_PROCESSOR {value} {
        variable PROCESSORValue
        variable PROCESSORSet
        set PROCESSORSet 1
        set PROCESSORValue $value
    }
    proc getInstance {} {
        return [::TrackballGameInputMotionEventProcessor::staticGet_PROCESSOR]
    }
}


