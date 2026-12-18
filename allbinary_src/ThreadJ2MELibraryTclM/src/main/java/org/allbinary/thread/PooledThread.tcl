# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.thread
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Thread}

if {[info object isa class ::PooledThread]} {
    oo::define ::PooledThread superclass ::Thread
} else {
oo::class create ::PooledThread {
    superclass ::Thread
}
}

oo::define ::PooledThread {
    method initDefaults_PooledThread {} {
        my variable logUtil commonStrings threadObjectUtil threadPool INTERRUPT_EXCEPTION
        set logUtil {}
        set commonStrings {}
        set threadObjectUtil {}
        set threadPool {}
        set INTERRUPT_EXCEPTION {}
    }
    method initFields_PooledThread {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset threadObjectUtil [::ThreadObjectUtil::getInstance]
        
        my jset INTERRUPT_EXCEPTION "Exit InterruptedException"
        return
    }
    
    constructor {threadPool} {
        my initDefaults_PooledThread
        next [$threadPool createName]
        my initFields_PooledThread
        [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset threadPool $threadPool
    }
    

    method run {} {
        my variable commonStrings threadObjectUtil threadPool
        $threadPool threadStarted
        while {true} {
            set task2 [$threadObjectUtil jget NULL_PRIORITY_RUNNABLE]
            try {
                set task2 [$threadPool getTask]
                $threadPool jset runningTask true
                $threadPool startTask $task2
            } on error {ex jcatchOptions} {
            set ex [jcaughtThrowable $ex $jcatchOptions]
                set logUtil [::LogUtil::getInstance]
                $logUtil putF [my jget INTERRUPT_EXCEPTION] [self] [$commonStrings jget RUN]
                break
            }
            if {[expr {$task2 eq [$threadObjectUtil jget NULL_PRIORITY_RUNNABLE]}]} {
                break
            }
            try {
                $task2 run
                $threadPool completedTask $task2
                $threadPool jset runningTask false
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set logUtil [::LogUtil::getInstance]
                $logUtil put [jstr [[[::StringMaker new] append [$commonStrings jget EXCEPTION_LABEL]] append [[::StringUtil::getInstance] toString1 $task2]]] [self] [$commonStrings jget RUN] $e
            }
        }
        $threadPool threadStopped
    }
}
jregisterclass {org.allbinary.thread.PooledThread} ::PooledThread

namespace eval ::PooledThread {
}


