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
# package org.allbinary.thread

if {[info object isa class ::ThreadPool]} {
    oo::define ::ThreadPool superclass ::JObject
} else {
oo::class create ::ThreadPool {
    superclass ::JObject
}
}

oo::define ::ThreadPool {
    method initDefaults_ThreadPool {} {
        my variable logUtil commonStrings NULL_RUNNABLE threadPoolStrings threadObjectUtil isAlive taskQueue numThreads runningTask currentPriorityRunnable
        set logUtil {}
        set commonStrings {}
        set NULL_RUNNABLE {}
        set threadPoolStrings {}
        set threadObjectUtil {}
        set isAlive false
        set taskQueue {}
        set numThreads 0
        set runningTask false
        set currentPriorityRunnable {}
    }
    method initFields_ThreadPool {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset NULL_RUNNABLE [::NullRunnable::getInstance]
        my jset threadPoolStrings [::ThreadPoolStrings::getInstance]
        my jset threadObjectUtil [::ThreadObjectUtil::getInstance]
        
        my jset taskQueue [::BasicArrayListD new]
        
        
        my jset currentPriorityRunnable [[my jget threadObjectUtil] jget NULL_PRIORITY_RUNNABLE]
        return
    }
    
    constructor {poolName numThreads priority} {
        my initDefaults_ThreadPool
        next
        my initFields_ThreadPool
    }
    

    method runAPriorityTask {} {
        my variable currentPriorityRunnable
        if {[expr {![$currentPriorityRunnable isDone]}]} {
            $currentPriorityRunnable run
        } else {
            set runnable [my getTask]
            if {[expr {$runnable eq [my jget NULL_RUNNABLE]}]} {
                return
            }
            my jset currentPriorityRunnable $runnable
            if {[expr {![expr {$currentPriorityRunnable eq [[my jget threadObjectUtil] jget NULL_PRIORITY_RUNNABLE]}]}]} {
                $currentPriorityRunnable reset
                $currentPriorityRunnable run
            }
        }
    }
    

    method runATask {} {
        set runnable [my getTask]
        if {[expr {$runnable ne {}}]} {
            $runnable run
        }
    }
    

    method init {} {
        my variable isAlive
        if {[expr {!$isAlive}]} {
            my jset isAlive true
            my jset taskQueue [::BasicArrayListD new]
        }
    }
    

    method runTaskWithPriority {task} {
        my variable threadObjectUtil taskQueue
        if {[expr {![my jget isAlive]}]} {
            my init
        }
        if {[expr {$task ne {}}]} {
            set size [$taskQueue size]
            set runnable {}
            set lowerPriorityRunnable [$threadObjectUtil jget NULL_PRIORITY_RUNNABLE]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set runnable [$taskQueue get $index]
                if {[expr {[$runnable getPriority] > [$task getPriority]}]} {
                    set lowerPriorityRunnable $runnable
                    break
                }
            }
            if {[expr {$lowerPriorityRunnable eq [$threadObjectUtil jget NULL_PRIORITY_RUNNABLE]}]} {
                $taskQueue add $task
            } else {
                set index [$taskQueue indexOf $lowerPriorityRunnable]
                $taskQueue addAt $index $task
            }
        }
    }
    

    method runTask {task} {
        if {[expr {![my jget isAlive]}]} {
            my init
        }
        if {[expr {$task ne {}}]} {
            [my jget taskQueue] add $task
        }
    }
    

    method getTask {} {
        my variable taskQueue
        if {[$taskQueue isEmpty]} {
            return [my jget NULL_RUNNABLE]
        }
        return [$taskQueue removeAt 0]
    }
    

    method clear {} {
        [my jget taskQueue] clear
    }
    

    method close {} {
        my variable isAlive
        if {$isAlive} {
            my jset isAlive false
            [my jget taskQueue] clear
            my jset currentPriorityRunnable [[my jget threadObjectUtil] jget NULL_PRIORITY_RUNNABLE]
        }
    }
    

    method join {} {
        my jset isAlive false
        [my jget taskQueue] clear
        my jset currentPriorityRunnable [[my jget threadObjectUtil] jget NULL_PRIORITY_RUNNABLE]
    }
    

    method isBusy {} {
        if {[expr {![my jget isAlive]}]} {
            return false
        }
        if {[expr {[[my jget taskQueue] size] > 0}]} {
            return true
        }
        if {[my jget runningTask]} {
            return true
        }
        return false
    }
    

    method threadStarted {} {
    }
    

    method threadStopped {} {
        if {[expr {[my jget numThreads] == 1}]} {
            my jset isAlive false
            [my jget taskQueue] clear
            my jset currentPriorityRunnable [[my jget threadObjectUtil] jget NULL_PRIORITY_RUNNABLE]
        }
    }
    

    method startTask {task} {
    }
    

    method completedTask {task} {
    }
}
jregisterclass {org.allbinary.thread.ThreadPool} ::ThreadPool

namespace eval ::ThreadPool {
    variable NORMAL_PRIORITYValue {}
    variable NORMAL_PRIORITYSet 0
    proc staticGet_NORMAL_PRIORITY {} {
        variable NORMAL_PRIORITYValue
        variable NORMAL_PRIORITYSet
        if {!$NORMAL_PRIORITYSet} {
            set NORMAL_PRIORITYSet 1
            set NORMAL_PRIORITYValue 5
        }
        return $NORMAL_PRIORITYValue
    }
    proc staticSet_NORMAL_PRIORITY {value} {
        variable NORMAL_PRIORITYValue
        variable NORMAL_PRIORITYSet
        set NORMAL_PRIORITYSet 1
        set NORMAL_PRIORITYValue $value
    }
}


