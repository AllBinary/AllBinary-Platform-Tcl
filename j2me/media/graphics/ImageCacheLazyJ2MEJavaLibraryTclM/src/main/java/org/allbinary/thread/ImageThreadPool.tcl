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
if {[info object isa class ::ImageThreadPool]} {
    oo::define ::ImageThreadPool superclass ::ThreadPool
} else {
oo::class create ::ImageThreadPool {
    superclass ::ThreadPool
}
}

oo::define ::ImageThreadPool {
    method initDefaults_ImageThreadPool {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ImageThreadPool {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {poolName numThreads priority} {
        my initDefaults_ImageThreadPool
        next $poolName $numThreads $priority
        my initFields_ImageThreadPool
    }
    

    method runTask {task} {
        my [jsupermethod [self class] runTask] $task
    }
    

    method startTask {task} {
    }
    

    method completedTask {task} {
    }
}
jregisterclass {org.allbinary.thread.ImageThreadPool} ::ImageThreadPool

namespace eval ::ImageThreadPool {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageThreadPool new "ImageLoader" 1 [::ThreadPool::staticGet_NORMAL_PRIORITY]]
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
        return [::ImageThreadPool::staticGet_instance]
    }
}


