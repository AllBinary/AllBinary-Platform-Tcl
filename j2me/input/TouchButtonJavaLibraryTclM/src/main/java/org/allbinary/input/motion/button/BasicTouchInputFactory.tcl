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

if {[info object isa class ::BasicTouchInputFactory]} {
    oo::define ::BasicTouchInputFactory superclass ::JObject
} else {
oo::class create ::BasicTouchInputFactory {
    superclass ::JObject
}
}

oo::define ::BasicTouchInputFactory {
    method initDefaults_BasicTouchInputFactory {} {
        my variable logUtil SPECIAL_BUTTON_SEVEN_TESTING_ONLY SPECIAL_BUTTON_EIGHT_TESTING_ONLY SPECIAL_BUTTON_SIX SPECIAL_BUTTON_FIVE SPECIAL_BUTTON_FOUR SPECIAL_BUTTON_THREE SPECIAL_BUTTON_TWO SPECIAL_BUTTON_ONE UP LEFT RIGHT DOWN NONE initialized list
        set logUtil {}
        set SPECIAL_BUTTON_SEVEN_TESTING_ONLY {}
        set SPECIAL_BUTTON_EIGHT_TESTING_ONLY {}
        set SPECIAL_BUTTON_SIX {}
        set SPECIAL_BUTTON_FIVE {}
        set SPECIAL_BUTTON_FOUR {}
        set SPECIAL_BUTTON_THREE {}
        set SPECIAL_BUTTON_TWO {}
        set SPECIAL_BUTTON_ONE {}
        set UP {}
        set LEFT {}
        set RIGHT {}
        set DOWN {}
        set NONE {}
        set initialized false
        set list {}
    }
    method initFields_BasicTouchInputFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        my jset initialized false
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicTouchInputFactory
        next
        my initFields_BasicTouchInputFactory
        set MAX [[::InputFactory::getInstance] jget MAX]
        my jset SPECIAL_BUTTON_SEVEN_TESTING_ONLY [::TouchButtonInput new [jint [expr {$MAX - 41}]] "Button 7 - Testing Only May Cross Over Key Values"]
        my jset SPECIAL_BUTTON_EIGHT_TESTING_ONLY [::TouchButtonInput new [jint [expr {$MAX - 42}]] "Button 8 - Testing Only May Cross Over Key Values"]
        my jset SPECIAL_BUTTON_SIX [::TouchButtonInput new [jint [expr {$MAX - 30}]] "Button 6"]
        my jset SPECIAL_BUTTON_FIVE [::TouchButtonInput new [jint [expr {$MAX - 31}]] "Button 5"]
        my jset SPECIAL_BUTTON_FOUR [::TouchButtonInput new [jint [expr {$MAX - 32}]] "Button 4"]
        my jset SPECIAL_BUTTON_THREE [::TouchButtonInput new [jint [expr {$MAX - 33}]] "Button 3"]
        my jset SPECIAL_BUTTON_TWO [::TouchButtonInput new [jint [expr {$MAX - 34}]] "Button 2"]
        my jset SPECIAL_BUTTON_ONE [::TouchButtonInput new [jint [expr {$MAX - 35}]] "Button 1"]
        my jset UP [::TouchButtonInput new [jint [expr {$MAX - 36}]] "Up Button"]
        my jset LEFT [::TouchButtonInput new [jint [expr {$MAX - 37}]] "Left Button"]
        my jset RIGHT [::TouchButtonInput new [jint [expr {$MAX - 38}]] "Right Button"]
        my jset DOWN [::TouchButtonInput new [jint [expr {$MAX - 39}]] "Down Button"]
        my jset NONE [::TouchButtonInput new [jint [expr {$MAX - 40}]] "No Button"]
    }
    

    method init {inputToGameKeyMapping} {
        my variable SPECIAL_BUTTON_SIX initialized list
        if {[expr {!$initialized}]} {
            my jset initialized true
            $list add [my jget UP]
            $list add [my jget LEFT]
            $list add [my jget RIGHT]
            $list add [my jget DOWN]
            $list add [my jget SPECIAL_BUTTON_TWO]
            $list add [my jget SPECIAL_BUTTON_FOUR]
            $list add [my jget SPECIAL_BUTTON_THREE]
            $list add [my jget SPECIAL_BUTTON_ONE]
            $list add [my jget SPECIAL_BUTTON_FIVE]
            $list add $SPECIAL_BUTTON_SIX
            $list add $SPECIAL_BUTTON_SIX
            $list add [my jget SPECIAL_BUTTON_SEVEN_TESTING_ONLY]
            $list add [my jget SPECIAL_BUTTON_EIGHT_TESTING_ONLY]
            my updateAllFromList $list $inputToGameKeyMapping
        }
    }
    

    method updateAll {inputToGameKeyMapping} {
        my updateAllFromList [my jget list] $inputToGameKeyMapping
    }
    

    method updateAllFromList {list inputToGameKeyMapping} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [[::CommonLabels::getInstance] jget START_LABEL]] appendint [$list size]]] [self] "updateAll"
        set touchButtonInput {}
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set touchButtonInput [[$list jget objectArray] get $index]
            $touchButtonInput update $inputToGameKeyMapping
        }
    }
    

    method getList {} {
        return [my jget list]
    }
}
jregisterclass {org.allbinary.input.motion.button.BasicTouchInputFactory} ::BasicTouchInputFactory

namespace eval ::BasicTouchInputFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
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
        if {[expr {[::BasicTouchInputFactory::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::BasicTouchInputFactory::staticSet_instance [::BasicTouchInputFactory new]
        }
        return [::BasicTouchInputFactory::staticGet_instance]
    }
}


