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
# package org.allbinary.logic.util.cache

if {[info object isa class ::BaseCircularPool]} {
    oo::define ::BaseCircularPool superclass ::JObject
} else {
oo::class create ::BaseCircularPool {
    superclass ::JObject
}
}

oo::define ::BaseCircularPool {
    method initDefaults_BaseCircularPool {} {
        my variable circularIndexUtil OBJECT_ARRAY
        set circularIndexUtil {}
        set OBJECT_ARRAY {}
    }
    method initFields_BaseCircularPool {} {
        my jset circularIndexUtil [::CircularIndexUtil::staticGet_NULL_CIRCULAR_INDEX_UTIL]
        my jset OBJECT_ARRAY [[::NullUtil::getInstance] jget NULL_OBJECT_ARRAY]
        return
    }

    constructor {} {
        my initDefaults_BaseCircularPool
        next
        my initFields_BaseCircularPool
    }
    

    method getNextInstance {} {
        my variable circularIndexUtil
        set anyType [[my jget OBJECT_ARRAY] get [$circularIndexUtil getIndex]]
        $circularIndexUtil next
        return $anyType
    }
    

    method init {allBinaryObjectFactoryInterface} {
        my variable circularIndexUtil
        $circularIndexUtil setIndex 0
        set size [$circularIndexUtil getSize]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget OBJECT_ARRAY] set $index [$allBinaryObjectFactoryInterface getInstance]
        }
    }
    

    method getInstance {index} {
        return [[my jget OBJECT_ARRAY] get $index]
    }
}
jregisterclass {org.allbinary.logic.util.cache.BaseCircularPool} ::BaseCircularPool

namespace eval ::BaseCircularPool {
}


