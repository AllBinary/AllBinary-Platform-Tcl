# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.input.motion.button
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseTouchInput}

if {[info object isa class ::TouchButtonsListBuilder]} {
    oo::define ::TouchButtonsListBuilder superclass ::BaseTouchInput
} else {
oo::class create ::TouchButtonsListBuilder {
    superclass ::BaseTouchInput
}
}

oo::define ::TouchButtonsListBuilder {
    method initDefaults_TouchButtonsListBuilder {} {
        my variable baseTouchInputList
        set baseTouchInputList {}
    }
    method initFields_TouchButtonsListBuilder {} {
        my jset baseTouchInputList [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_TouchButtonsListBuilder
        next
        my initFields_TouchButtonsListBuilder
    }
    

    method addList {list} {
        my variable baseTouchInputList
        set size [$baseTouchInputList size]
        set baseTouchInput {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set baseTouchInput [$baseTouchInputList get $index]
            $list addAllList [$baseTouchInput getList]
        }
    }
    

    method add {baseTouchInput} {
        [my jget baseTouchInputList] add $baseTouchInput
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonsListBuilder} ::TouchButtonsListBuilder

namespace eval ::TouchButtonsListBuilder {
}


