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
# package org.allbinary.game.ag.vector

if {[info object isa class ::MineVectorData]} {
    oo::define ::MineVectorData superclass ::JObject
} else {
oo::class create ::MineVectorData {
    superclass ::JObject
}
}

oo::define ::MineVectorData {
    method initDefaults_MineVectorData {} {
    }
    method initFields_MineVectorData {} {
        return
    }
    
    constructor {} {
        my initDefaults_MineVectorData
        next
        my initFields_MineVectorData
    }
}
jregisterclass {org.allbinary.game.ag.vector.MineVectorData} ::MineVectorData

namespace eval ::MineVectorData {
    variable pointsValue {}
    variable pointsSet 0
    proc staticGet_points {} {
        variable pointsValue
        variable pointsSet
        if {!$pointsSet} {
            set pointsSet 1
            set pointsValue [jarrayfrom [list [jarrayfrom [list [jarrayfrom [list 10 5] {INT}] [jarrayfrom [list 2 6] {INT}] [jarrayfrom [list 1000 1000] {INT}] [jarrayfrom [list 2 2] {INT}] [jarrayfrom [list 10 9] {INT}] [jarrayfrom [list 1000 1000] {INT}] [jarrayfrom [list 10 2] {INT}] [jarrayfrom [list 2 9] {INT}] [jarrayfrom [list 1000 1000] {INT}] [jarrayfrom [list 2 5] {INT}] [jarrayfrom [list 10 6] {INT}] [jarrayfrom [list 1000 1000] {INT}] [jarrayfrom [list 7 9] {INT}] [jarrayfrom [list 5 2] {INT}] [jarrayfrom [list 1000 1000] {INT}] [jarrayfrom [list 7 2] {INT}] [jarrayfrom [list 5 9] {INT}] [jarrayfrom [list 1000 1000] {INT}]] {INT}]] {INT}]
        }
        return $pointsValue
    }
    proc staticSet_points {value} {
        variable pointsValue
        variable pointsSet
        set pointsSet 1
        set pointsValue $value
    }
}


