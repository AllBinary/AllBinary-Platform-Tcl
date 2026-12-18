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
# package org.allbinary.media.image.comparison.motion

if {[info object isa class ::TestInputForMotionRectanglesResultsWorker]} {
    oo::define ::TestInputForMotionRectanglesResultsWorker superclass ::JObject
} else {
oo::class create ::TestInputForMotionRectanglesResultsWorker {
    superclass ::JObject
}
}

oo::define ::TestInputForMotionRectanglesResultsWorker {
    method initDefaults_TestInputForMotionRectanglesResultsWorker {} {
        my variable logUtil commonStrings index running motionRectanglesVector
        set logUtil {}
        set commonStrings {}
        set index 0
        set running false
        set motionRectanglesVector {}
    }
    method initFields_TestInputForMotionRectanglesResultsWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_TestInputForMotionRectanglesResultsWorker
        next
        my initFields_TestInputForMotionRectanglesResultsWorker
        my jset motionRectanglesVector [::BasicArrayListD new]
    }
    

    method getMotionRectanglesVector {} {
        return [my jget motionRectanglesVector]
    }
    

    method onMotionRectanglesImageComparisonResultsEvent {motionRectanglesImageComparisonResultsEvent} {
        [my getMotionRectanglesVector] add [$motionRectanglesImageComparisonResultsEvent getMotionRectangles]
        my run
    }
    

    method onEvent {allBinaryEventObject} {
        my onMotionRectanglesImageComparisonResultsEvent $allBinaryEventObject
    }
    

    method isRunning {} {
        return [my jget running]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method run {} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
            my setRunning true
            set timeHelper [::TimeDelayHelper new 1000]
            $timeHelper setStartTimeTNT
            set motionRectangles [[my getMotionRectanglesVector] get 0]
            set motionRectangleVector [$motionRectangles getVector]
            if {[expr {[$motionRectangleVector size] > 0}]} {
                set rectangle [$motionRectangleVector get 0]
                set robotHashtable [[::InputRobotFactory::getInstance] get]
                set inputTypeNameArray [[$robotHashtable keySet] toArray]
                set size [$inputTypeNameArray length]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set inputTypeNameString [$inputTypeNameArray get $index]
                    set inputRobotInterface [$robotHashtable get $inputTypeNameString]
                    $inputRobotInterface mouseMoveToTarget $rectangle
                    if {[expr {[[$inputRobotInterface getName] compareTo [::TempInputRobotNames::staticGet_DX_NAME]] == 0}]} {
                        $inputRobotInterface mousePress [::InputEvent::staticGet_BUTTON1_MASK]
                        ::Thread::sleep 300
                        $inputRobotInterface mouseRelease [::InputEvent::staticGet_BUTTON1_MASK]
                        $inputRobotInterface mousePress [::InputEvent::staticGet_BUTTON2_MASK]
                        ::Thread::sleep 300
                        $inputRobotInterface mouseRelease [::InputEvent::staticGet_BUTTON2_MASK]
                        $inputRobotInterface mousePress [::InputEvent::staticGet_BUTTON3_MASK]
                        ::Thread::sleep 300
                        $inputRobotInterface mouseRelease [::InputEvent::staticGet_BUTTON3_MASK]
                        $inputRobotInterface keyPress [::KeyEvent::staticGet_VK_1]
                        ::Thread::sleep 300
                        $inputRobotInterface keyRelease [::KeyEvent::staticGet_VK_1]
                        $inputRobotInterface keyPress [::KeyEvent::staticGet_VK_2]
                        ::Thread::sleep 300
                        $inputRobotInterface keyRelease [::KeyEvent::staticGet_VK_2]
                        $inputRobotInterface keyPress [::KeyEvent::staticGet_VK_3]
                        ::Thread::sleep 300
                        $inputRobotInterface keyRelease [::KeyEvent::staticGet_VK_3]
                        $inputRobotInterface keyPress [::KeyEvent::staticGet_VK_4]
                        ::Thread::sleep 300
                        $inputRobotInterface keyRelease [::KeyEvent::staticGet_VK_4]
                        $inputRobotInterface keyPress [::KeyEvent::staticGet_VK_F1]
                        ::Thread::sleep 300
                        $inputRobotInterface keyRelease [::KeyEvent::staticGet_VK_F1]
                    }
                }
            }
            my jpostinc index 1
            [my getMotionRectanglesVector] remove $motionRectangles
            $logUtil putF [string cat [[::CommonLabels::getInstance] jget ELAPSED] [jstr [$timeHelper getElapsedTNT]]] [self] [$commonStrings jget RUN]
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker} ::TestInputForMotionRectanglesResultsWorker {::MotionRectanglesResultsListener}

namespace eval ::TestInputForMotionRectanglesResultsWorker {
}


