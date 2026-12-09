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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ThreadPool}

#This is mainly for network communications.
if {[info object isa class ::PathFindingThreadPool]} {
    oo::define ::PathFindingThreadPool superclass ::ThreadPool
} else {
oo::class create ::PathFindingThreadPool {
    superclass ::ThreadPool
}
}

oo::define ::PathFindingThreadPool {
    method initDefaults_PathFindingThreadPool {} {
    }
    method initFields_PathFindingThreadPool {} {
        return
    }
    
    
    constructor {poolName numThreads priority} {
        my initDefaults_PathFindingThreadPool
        next $poolName $numThreads [::ThreadPool::staticGet_NORMAL_PRIORITY]
        my initFields_PathFindingThreadPool
    }
    

    method runTaskWithPriority {task} {
        my [jsupermethod [self class] runTaskWithPriority] $task
    }
    

    method runTask {task} {
        my [jsupermethod [self class] runTask] $task
    }
    

    method startTask {task} {
    }
    

    method completedTask {task} {
    }
}
jregisterclass {org.allbinary.thread.PathFindingThreadPool} ::PathFindingThreadPool

namespace eval ::PathFindingThreadPool {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PathFindingThreadPool new "PathFinding" 1 1]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::PathFindingThreadPool::staticGet_instance]
    }
}


