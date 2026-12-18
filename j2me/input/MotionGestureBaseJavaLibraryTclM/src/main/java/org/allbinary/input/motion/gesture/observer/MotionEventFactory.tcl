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
# package org.allbinary.input.motion.gesture.observer

if {[info object isa class ::MotionEventFactory]} {
    oo::define ::MotionEventFactory superclass ::JObject
} else {
oo::class create ::MotionEventFactory {
    superclass ::JObject
}
}

oo::define ::MotionEventFactory {
    method initDefaults_MotionEventFactory {} {
        my variable source id
        set source {}
        set id 0
    }
    method initFields_MotionEventFactory {} {
        
        
        return
    }
    
    constructor {source id} {
        my initDefaults_MotionEventFactory
        next
        my jset source $source
        my jset id $id
        ::MotionEventFactory::staticSet_index [[[::TouchMotionGestureFactory::getInstance] jget LAST_MOTION] getId]
    }
    

    method getInstance {} {
        my variable source id
        set inputFactory [::InputFactory::getInstance]
        set input [$inputFactory getInstanceById [jstaticinc ::MotionEventFactory index 1 true]]
        if {[expr {$input eq [$inputFactory jget NO_INPUT]}]} {
            return [::MotionGestureEvent new $source $id [[::TouchMotionGestureFactory::getInstance] jget NO_MOTION]]
        } else {
            return [::MotionGestureEvent new $source $id $input]
        }
    }
}
jregisterclass {org.allbinary.input.motion.gesture.observer.MotionEventFactory} ::MotionEventFactory {::AllBinaryEventObjectFactoryInterface}

namespace eval ::MotionEventFactory {
    variable indexValue {}
    variable indexSet 0
    proc staticGet_index {} {
        variable indexValue
        variable indexSet
        if {!$indexSet} {
            set indexSet 1
            set indexValue 0
        }
        return $indexValue
    }
    proc staticSet_index {value} {
        variable indexValue
        variable indexSet
        set indexSet 1
        set indexValue $value
    }
}


