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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CurrentlyPressedTouchButtonSingleton}

if {[info object isa class ::CurrentlyPressedTouchButtonSingletonDebug]} {
    oo::define ::CurrentlyPressedTouchButtonSingletonDebug superclass ::CurrentlyPressedTouchButtonSingleton
} else {
oo::class create ::CurrentlyPressedTouchButtonSingletonDebug {
    superclass ::CurrentlyPressedTouchButtonSingleton
}
}

oo::define ::CurrentlyPressedTouchButtonSingletonDebug {
    method initDefaults_CurrentlyPressedTouchButtonSingletonDebug {} {
        my variable string listString appendText PRESSED_AND_FIRED PRESSED_AND_NOT_FIRED ASSOCIATED_RELEASED_AND_FIRED RELEASED_AND_FIRED RELEASED_AND_FIRED_2 RELEASED_AND_NOT_FIRED
        set string {}
        set listString {}
        set appendText {}
        set PRESSED_AND_FIRED {}
        set PRESSED_AND_NOT_FIRED {}
        set ASSOCIATED_RELEASED_AND_FIRED {}
        set RELEASED_AND_FIRED {}
        set RELEASED_AND_FIRED_2 {}
        set RELEASED_AND_NOT_FIRED {}
    }
    method initFields_CurrentlyPressedTouchButtonSingletonDebug {} {
        my jset string [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset listString [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset appendText [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset PRESSED_AND_FIRED "pressed & fired"
        my jset PRESSED_AND_NOT_FIRED "pressed in button but not fired"
        my jset ASSOCIATED_RELEASED_AND_FIRED "assoc. rel & fired"
        my jset RELEASED_AND_FIRED "rel & fired 1"
        my jset RELEASED_AND_FIRED_2 "rel & fired 2"
        my jset RELEASED_AND_NOT_FIRED "rel & not fired"
        return
    }

    constructor {} {
        my initDefaults_CurrentlyPressedTouchButtonSingletonDebug
        next
        my initFields_CurrentlyPressedTouchButtonSingletonDebug
    }
    
    

    method appendTouchButtonInput {append touchButtonInput} {
        my variable appendText
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jstr $touchButtonInput]
        $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
        $stringBuffer append $append
        my jset appendText [jstr $stringBuffer]
        my jset string [jstr [[[::StringMaker new] append [my jget listString]] append $appendText]]
    }
    

    method append {append} {
        my variable appendText
        my jset appendText [jstr [[[::StringMaker new] append $appendText] append $append]]
        my jset string [jstr [[[::StringMaker new] append [my jget listString]] append $appendText]]
    }
    

    method clearLog {x y} {
        my variable appendText
        my jset appendText [jstr [[[::StringMaker new] append [::GPoint::toStringStatic $x $y 0]] append [[::CommonSeps::getInstance] jget SPACE]]]
        my jset string [jstr [[[::StringMaker new] append [my jget listString]] append $appendText]]
    }
    

    method releaseAndNotFired {} {
        my append [my jget RELEASED_AND_NOT_FIRED]
    }
    

    method releaseAndFired {touchButtonInput} {
        my appendTouchButtonInput [my jget RELEASED_AND_FIRED] $touchButtonInput
    }
    

    method releaseAndFired2 {touchButtonInput} {
        my appendTouchButtonInput [my jget RELEASED_AND_FIRED_2] $touchButtonInput
    }
    

    method releaseAndFiredAssociated {touchButtonInput} {
        my appendTouchButtonInput [my jget ASSOCIATED_RELEASED_AND_FIRED] $touchButtonInput
    }
    

    method pressedAndFired {touchButtonInput} {
        my appendTouchButtonInput [my jget PRESSED_AND_FIRED] $touchButtonInput
    }
    

    method pressedAndNotFired {touchButtonInput} {
        my appendTouchButtonInput [my jget PRESSED_AND_NOT_FIRED] $touchButtonInput
    }
    

    method removeAt {index} {
        my variable listString
        set touchButtonInput [my [jsupermethod [self class] removeAt] $index]
        my jset listString [jstr [my jget list]]
        my jset string [jstr [[[::StringMaker new] append $listString] append [my jget appendText]]]
        return $touchButtonInput
    }
    

    method remove {touchButtonInput} {
        my variable listString
        set isRemoved [my [jsupermethod [self class] remove] $touchButtonInput]
        my jset listString [jstr [my jget list]]
        my jset string [jstr [[[::StringMaker new] append $listString] append [my jget appendText]]]
        return $isRemoved
    }
    

    method add {touchButtonInput} {
        my variable listString
        my [jsupermethod [self class] add] $touchButtonInput
        my jset listString [jstr [my jget list]]
        my jset string [jstr [[[::StringMaker new] append $listString] append [my jget appendText]]]
    }
    

    method toString {} {
        return [my jget string]
    }
}
jregisterclass {org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug} ::CurrentlyPressedTouchButtonSingletonDebug

namespace eval ::CurrentlyPressedTouchButtonSingletonDebug {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::CurrentlyPressedTouchButtonSingletonDebug new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::CurrentlyPressedTouchButtonSingletonDebug::staticGet_instanceC]
    }
}


