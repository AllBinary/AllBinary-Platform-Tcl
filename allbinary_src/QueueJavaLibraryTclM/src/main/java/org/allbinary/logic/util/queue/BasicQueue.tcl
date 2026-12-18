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
# package org.allbinary.logic.util.queue

if {[info object isa class ::BasicQueue]} {
    oo::define ::BasicQueue superclass ::JObject
} else {
oo::class create ::BasicQueue {
    superclass ::JObject
}
}

oo::define ::BasicQueue {
    method initDefaults_BasicQueue {} {
        my variable queueVector
        set queueVector {}
    }
    method initFields_BasicQueue {} {
        my jset queueVector [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_BasicQueue
        next
        my initFields_BasicQueue
    }
    

    method offer {anyType} {
        [my jget queueVector] add $anyType
        return true
    }
    

    method remove {anyType} {
        [my jget queueVector] remove $anyType
    }
    

    method removeLast {} {
        my variable queueVector
        set anyType [$queueVector get [jint [expr {[$queueVector size] - 1}]]]
        $queueVector remove $anyType
        return $anyType
    }
}
jregisterclass {org.allbinary.logic.util.queue.BasicQueue} ::BasicQueue

namespace eval ::BasicQueue {
}


