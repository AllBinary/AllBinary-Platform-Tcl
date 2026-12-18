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
# package org.allbinary.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MyCanvas}

if {[info object isa class ::RunnableCanvas]} {
    oo::define ::RunnableCanvas superclass ::MyCanvas
} else {
oo::class create ::RunnableCanvas {
    superclass ::MyCanvas
}
}

oo::define ::RunnableCanvas {
    method initDefaults_RunnableCanvas {} {
        my variable nullUtil stdUtil systemWrapper tsUtil thread currentThread running loopTimeHelper runnableCanvasRefreshHelper commonLabels threadObjectUtil SET_RUNNING IS_RUNNING THREAD NOT_EQUAL PAUSE_SLEEP START_PAUSE END_PAUSE PROCESS_LOOP_SLEEP pauseWait notified
        set nullUtil {}
        set stdUtil {}
        set systemWrapper {}
        set tsUtil {}
        set thread {}
        set currentThread {}
        set running false
        set loopTimeHelper {}
        set runnableCanvasRefreshHelper {}
        set commonLabels {}
        set threadObjectUtil {}
        set SET_RUNNING {}
        set IS_RUNNING {}
        set THREAD {}
        set NOT_EQUAL {}
        set PAUSE_SLEEP {}
        set START_PAUSE {}
        set END_PAUSE {}
        set PROCESS_LOOP_SLEEP {}
        set pauseWait 0
        set notified false
    }
    method initFields_RunnableCanvas {} {
        my jset nullUtil [::NullUtil::getInstance]
        my jset stdUtil [::StdUtil::getInstance]
        my jset systemWrapper [::ABSystemWrapper::getInstance]
        my jset tsUtil [::TsUtil::getInstance]
        my jset thread [::NullThread::staticGet_NULL_THREAD]
        my jset currentThread [::NullThread::staticGet_NULL_THREAD]
        
        my jset loopTimeHelper [::TimeDelayHelper new [[::NullWaitGameRunnable::getInstance] jget WAIT]]
        my jset runnableCanvasRefreshHelper [::Processor::getInstance]
        my jset commonLabels [::CommonLabels::getInstance]
        my jset threadObjectUtil [::ThreadObjectUtil::getInstance]
        my jset SET_RUNNING "setRunning"
        my jset IS_RUNNING "isRunning"
        my jset THREAD "Thread: "
        my jset NOT_EQUAL " != "
        my jset PAUSE_SLEEP "pause sleep"
        my jset START_PAUSE "start pause - game thread sleep at: "
        my jset END_PAUSE "end pause - game thread sleep at: "
        my jset PROCESS_LOOP_SLEEP "processLoopSleep"
        my jset pauseWait 0
        my jset notified false
        return
    }
    
    constructor {commandListener childNameList hasParam} {
        my initDefaults_RunnableCanvas
        next [[::CommonStrings::getInstance] jget UNKNOWN] $childNameList
        my initFields_RunnableCanvas
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "RunnableCanvas delay: "] appendint [[my jget loopTimeHelper] jget delay]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset runnableCanvasRefreshHelper [::RunnableCanvasRefreshHelper new [self]]
        if {[expr {$commandListener ne {}}]} {
            my initCommands $commandListener
        } elseif {$hasParam} {
            [my jget logUtil] putF "commandListener was null" [self] "initCommands"
        }
    }
    

    method initCommands {cmdListener} {
        [my jget logUtil] putF [[my jget commonStrings] jget NOT_IMPLEMENTED] [self] "initCommands"
    }
    

    method isMainCanvas {} {
        if {[expr {[my getCustomCommandListener] ne {}}]} {
            return true
        } else {
            return false
        }
    }
    

    method setThread {thread} {
        my jset thread $thread
    }
    

    method setRunning {running} {
        my jset running $running
        if {[expr {![my jget running]}]} {
            my jset thread [::NullThread::staticGet_NULL_THREAD]
            set jmonitorN79173 [self]
            ::JThreads::enter $jmonitorN79173
            try {
                [my jget threadObjectUtil] notifyObject [self]
            } finally {::JThreads::leave $jmonitorN79173}
        }
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [my jget IS_RUNNING]] appendboolean [my jget running]]] [self] [my jget SET_RUNNING]
    }
    

    method isRunning {} {
        my variable thread currentThread
        if {[expr {$thread eq $currentThread}]} {
            return [my jget running]
        } else {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [my jget THREAD]
            if {[expr {$thread ne {}}]} {
                $stringBuffer append [jstr $thread]
            }
            $stringBuffer append [my jget NOT_EQUAL]
            if {[expr {$currentThread ne {}}]} {
                $stringBuffer append [[::StringUtil::getInstance] toString1 $currentThread]
            }
            [my jget logUtil] putF [jstr $stringBuffer] [self] [my jget IS_RUNNING]
            return false
        }
    }
    

    method getLoopTimeHelperP {} {
        return [my jget loopTimeHelper]
    }
    

    method setWait {wait} {
        my variable loopTimeHelper
        $loopTimeHelper jset delay $wait
        my jset pauseWait [jlong [expr {$wait * 3}]]
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "setWait - delay: "] appendint [$loopTimeHelper jget delay]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    

    method getWait {} {
        return [[my jget loopTimeHelper] jget delay]
    }
    

    method setCurrentThread {} {
        my jset currentThread [::Thread::currentThread]
    }
    

    method setCurrentThreadFake {} {
        my jset currentThread [my jget thread]
    }
    
    method showNotify {args} {
        if {[llength $args] == 0} {
        try {
            my stopWaiting
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "showNotify" $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method stopWaiting {} {
        my jset notified true
        set jmonitorN80508 [self]
        ::JThreads::enter $jmonitorN80508
        try {
            [my jget threadObjectUtil] notifyObject [self]
        } finally {::JThreads::leave $jmonitorN80508}
        my repaint
    }
    

    method waitOnNotify {wait} {
        my variable threadObjectUtil
        if {[expr {![my jget notified]}]} {
            if {[expr {$wait > 0}]} {
                $threadObjectUtil waitObjectFor [self] $wait
            } else {
                $threadObjectUtil waitObject [self]
            }
        }
    }
    

    method processSleep {} {
        ::Thread::sleep [my jget pauseWait]
    }
    

    method isPausable {} {
        return false
    }
    

    method processGameSleep {sleep} {
        ::Thread::sleep $sleep
    }
    

    method processLoopSleep {} {
        my variable loopTimeHelper PROCESS_LOOP_SLEEP
        [my jget runnableCanvasRefreshHelper] process
        if {[my isPaused]} {
            set stringMaker [::StringMaker new]
            if {[expr {[my isRunning] && [expr {![my isSingleThread]}]}]} {
                $stringMaker delete 0 [$stringMaker length]
                set currentTimeMillis [[my jget systemWrapper] currentTimeMillis]
                [my jget logUtil] putF [jstr [[[[$stringMaker append [my jget START_PAUSE]] appendlong $currentTimeMillis] append [my jget PAUSE_SLEEP]] appendlong [my jget pauseWait]]] [self] $PROCESS_LOOP_SLEEP
                while {[expr {[expr {[my isPaused] && [my isRunning]}] && [expr {![my isSingleThread]}]}]} {
                    my processSleep
                    if {[expr {![my isPausable]}]} {
                        $stringMaker delete 0 [$stringMaker length]
                        [my jget logUtil] putF [jstr [[$stringMaker append [my jget END_PAUSE]] appendlong $currentTimeMillis]] [self] $PROCESS_LOOP_SLEEP
                        return
                    }
                }
            }
        }
        set elapsedTime [$loopTimeHelper getElapsedTNT]
        set wait [$loopTimeHelper jget delay]
        if {[expr {$elapsedTime > $wait}]} {
            set elapsedTime $wait
        } else {
            my processGameSleep [jlong [expr {$wait - $elapsedTime}]]
        }
    }
    

    method isSingleThread {} {
        return false
    }
    

    method run {} {
        my setCurrentThread
    }
    

    method end2 {} {
    }
    

    method getType {} {
        return [expr {-1}]
    }
}
jregisterclass {org.allbinary.canvas.RunnableCanvas} ::RunnableCanvas {::RunnableInterface}

namespace eval ::RunnableCanvas {
}


