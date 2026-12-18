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
        my variable logUtil commonStrings NULL_RUNNABLE threadPoolStrings threadObjectUtil poolName priority isAlive taskQueue threadID numThreads runningTask
        set logUtil {}
        set commonStrings {}
        set NULL_RUNNABLE {}
        set threadPoolStrings {}
        set threadObjectUtil {}
        set poolName {}
        set priority 0
        set isAlive false
        set taskQueue {}
        set threadID 0
        set numThreads 0
        set runningTask false
    }
    method initFields_ThreadPool {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset NULL_RUNNABLE [::NullRunnable::getInstance]
        my jset threadPoolStrings [::ThreadPoolStrings::getInstance]
        my jset threadObjectUtil [::ThreadObjectUtil::getInstance]
        
        
        my jset isAlive false
        my jset taskQueue [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        
        
        
        return
    }
    
    constructor {poolName numThreads priority} {
        my initDefaults_ThreadPool
        next
        my initFields_ThreadPool
        my jset poolName $poolName
        my jset priority $priority
        my jset numThreads $numThreads
    }
    

    method init {} {
        my variable isAlive
        if {[expr {!$isAlive}]} {
            my jset isAlive true
            my jset taskQueue [::BasicArrayListD new]
            set pooledThread {}
            for {set i 0} {[expr {$i < [my jget numThreads]}]} {jpostincr i 1} {
                set pooledThread [::PooledThread new [self]]
                $pooledThread setPriority [my jget priority]
                $pooledThread start
            }
        }
    }
    

    method runAPriorityTask {} {
        ::error [jexception RuntimeException {}]
    }
    

    method runTaskWithPriority {task} {
        my variable threadObjectUtil taskQueue
        set jmonitorN70967 [self]
        ::JThreads::enter $jmonitorN70967
        try {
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
                my notify
            }
        } finally {::JThreads::leave $jmonitorN70967}
    }
    

    method runTask {task} {
        set jmonitorN71654 [self]
        ::JThreads::enter $jmonitorN71654
        try {
            if {[expr {![my jget isAlive]}]} {
                my init
            }
            if {[expr {$task ne {}}]} {
                [my jget taskQueue] add $task
                my notify
            }
        } finally {::JThreads::leave $jmonitorN71654}
    }
    

    method getTask {} {
        my variable taskQueue
        set jmonitorN71842 [self]
        ::JThreads::enter $jmonitorN71842
        try {
            while {[expr {[$taskQueue size] == 0}]} {
                if {[expr {![my jget isAlive]}]} {
                    return [my jget NULL_RUNNABLE]
                }
                my wait
            }
            set runnable [$taskQueue removeAt 0]
            return $runnable
        } finally {::JThreads::leave $jmonitorN71842}
    }
    

    method clear {} {
        set jmonitorN72077 [self]
        ::JThreads::enter $jmonitorN72077
        try {
            if {[my jget isAlive]} {
                [my jget taskQueue] clear
            }
        } finally {::JThreads::leave $jmonitorN72077}
    }
    

    method close {} {
        my variable isAlive
        set jmonitorN72165 [self]
        ::JThreads::enter $jmonitorN72165
        try {
            if {$isAlive} {
                my jset isAlive false
                [my jget taskQueue] clear
            }
        } finally {::JThreads::leave $jmonitorN72165}
    }
    

    method join {} {
        set jmonitorN72277 [self]
        ::JThreads::enter $jmonitorN72277
        try {
            my jset isAlive false
            [my jget taskQueue] clear
            my notifyAll
        } finally {::JThreads::leave $jmonitorN72277}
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
        }
    }
    

    method startTask {task} {
    }
    

    method completedTask {task} {
    }
    

    method createName {} {
        return [jstr [[[[::StringMaker new] append [my jget poolName]] append [::ThreadPool::staticGet_ROOT_NAME]] appendint [my jpostinc threadID 1]]]
    }
}
jregisterclass {org.allbinary.thread.ThreadPool} ::ThreadPool

namespace eval ::ThreadPool {
    variable ROOT_NAMEValue {}
    variable ROOT_NAMESet 0
    proc staticGet_ROOT_NAME {} {
        variable ROOT_NAMEValue
        variable ROOT_NAMESet
        if {!$ROOT_NAMESet} {
            set ROOT_NAMESet 1
            set ROOT_NAMEValue "-PooledThread-"
        }
        return $ROOT_NAMEValue
    }
    proc staticSet_ROOT_NAME {value} {
        variable ROOT_NAMEValue
        variable ROOT_NAMESet
        set ROOT_NAMESet 1
        set ROOT_NAMEValue $value
    }
    variable NORMAL_PRIORITYValue {}
    variable NORMAL_PRIORITYSet 0
    proc staticGet_NORMAL_PRIORITY {} {
        variable NORMAL_PRIORITYValue
        variable NORMAL_PRIORITYSet
        if {!$NORMAL_PRIORITYSet} {
            set NORMAL_PRIORITYSet 1
            set NORMAL_PRIORITYValue [::Thread::staticGet_NORM_PRIORITY]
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


