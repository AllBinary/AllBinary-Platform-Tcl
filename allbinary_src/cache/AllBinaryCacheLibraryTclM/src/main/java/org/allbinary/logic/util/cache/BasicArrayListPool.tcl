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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbstractArrayListPool}

if {[info object isa class ::BasicArrayListPool]} {
    oo::define ::BasicArrayListPool superclass ::AbstractArrayListPool
} else {
oo::class create ::BasicArrayListPool {
    superclass ::AbstractArrayListPool
}
}

oo::define ::BasicArrayListPool {
    method initDefaults_BasicArrayListPool {} {
    }
    method initFields_BasicArrayListPool {} {
        return
    }
    
    constructor {cacheableInterfaceFactoryInterface} {
        my initDefaults_BasicArrayListPool
        next $cacheableInterfaceFactoryInterface
        my initFields_BasicArrayListPool
    }
    

    method clear {} {
        [my jget buffers] clear
    }
    

    method remove {key} {
        set size [[my jget buffers] size]
        if {[expr {$size > 0}]} {
            return [[my jget buffers] removeAt [jint [expr {$size - 1}]]]
        } else {
            return [[my jget cacheableInterfaceFactoryInterface] getInstance $key]
        }
    }
    

    method addAll {usedList} {
        for {set index [$usedList size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set anyType [[$usedList jget objectArray] get $index]
            my add $anyType
        }
        $usedList clear
    }
    

    method releaseUsedBackToPool {usedList} {
        for {set index [$usedList size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set list [[$usedList jget objectArray] get $index]
            if {[expr {[$list size] == 0}]} {
                $usedList removeAt $index
                my add $list
            }
        }
    }
}
jregisterclass {org.allbinary.logic.util.cache.BasicArrayListPool} ::BasicArrayListPool

namespace eval ::BasicArrayListPool {
}


