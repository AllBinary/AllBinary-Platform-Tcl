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
# package org.allbinary.input.motion.button

if {[info object isa class ::CurrentlyPressedTouchButtonSingleton]} {
    oo::define ::CurrentlyPressedTouchButtonSingleton superclass ::JObject
} else {
oo::class create ::CurrentlyPressedTouchButtonSingleton {
    superclass ::JObject
}
}

oo::define ::CurrentlyPressedTouchButtonSingleton {
    method initDefaults_CurrentlyPressedTouchButtonSingleton {} {
        my variable list
        set list {}
    }
    method initFields_CurrentlyPressedTouchButtonSingleton {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_CurrentlyPressedTouchButtonSingleton
        next
        my initFields_CurrentlyPressedTouchButtonSingleton
    }
    

    method size {} {
        return [[my jget list] size]
    }
    

    method removeAt {index} {
        return [[my jget list] removeAt $index]
    }
    

    method remove {touchButtonInput} {
        return [[my jget list] remove $touchButtonInput]
    }
    

    method get {index} {
        return [[[my jget list] jget objectArray] get $index]
    }
    

    method contains {touchButtonInput} {
        return [[my jget list] contains $touchButtonInput]
    }
    

    method add {touchButtonInput} {
        [my jget list] add $touchButtonInput
    }
}
jregisterclass {org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton} ::CurrentlyPressedTouchButtonSingleton

namespace eval ::CurrentlyPressedTouchButtonSingleton {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CurrentlyPressedTouchButtonSingleton new]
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
        return [::CurrentlyPressedTouchButtonSingleton::staticGet_instance]
    }
}


