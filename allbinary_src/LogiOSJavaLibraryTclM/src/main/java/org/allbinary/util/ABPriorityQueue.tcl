# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PriorityQueue}

if {[info object isa class ::ABPriorityQueue]} {
    oo::define ::ABPriorityQueue superclass ::PriorityQueue
} else {
oo::class create ::ABPriorityQueue {
    superclass ::PriorityQueue
}
}

oo::define ::ABPriorityQueue {
    method initDefaults_ABPriorityQueue {} {
    }
    method initFields_ABPriorityQueue {} {
        return
    }

    constructor {} {
        my initDefaults_ABPriorityQueue
        next
        my initFields_ABPriorityQueue
    }
}
jregisterclass {org.allbinary.util.ABPriorityQueue} ::ABPriorityQueue

namespace eval ::ABPriorityQueue {
}


