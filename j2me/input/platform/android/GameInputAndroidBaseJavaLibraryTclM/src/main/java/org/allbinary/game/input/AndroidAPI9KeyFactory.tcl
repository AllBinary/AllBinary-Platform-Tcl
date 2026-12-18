# Generated Code Do Not Modify
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AndroidKeyFactory}

if {[info object isa class ::AndroidAPI9KeyFactory]} {
    oo::define ::AndroidAPI9KeyFactory superclass ::AndroidKeyFactory
} else {
oo::class create ::AndroidAPI9KeyFactory {
    superclass ::AndroidKeyFactory
}
}

oo::define ::AndroidAPI9KeyFactory {
    method initDefaults_AndroidAPI9KeyFactory {} {
    }
    method initFields_AndroidAPI9KeyFactory {} {
        return
    }
    
    
    constructor {} {
        next
        my jset KEYCODE_BUTTON_L1 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_L1] "BUTTON L1"]
        my jset KEYCODE_BUTTON_R1 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_R1] "BUTTON R1"]
        my jset KEYCODE_BUTTON_THUMBR [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_THUMBR] "BUTTON THUMBR"]
        my jset KEYCODE_BUTTON_THUMBL [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_THUMBL] "BUTTON THUMBL"]
        my jset KEYCODE_BUTTON_START [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_START] "BUTTON START"]
        my jset KEYCODE_BUTTON_MODE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_MODE] "BUTTON MODE"]
        my jset KEYCODE_BUTTON_B [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_B] "BUTTON B"]
        my jset KEYCODE_BUTTON_A [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_A] "BUTTON A"]
        my jset KEYCODE_BUTTON_X [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_X] "BUTTON X"]
        my jset KEYCODE_BUTTON_Y [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_Y] "BUTTON Y"]
        my jset KEYCODE_BUTTON_L2 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_L2] "BUTTON L2"]
        my jset KEYCODE_BUTTON_R2 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_R2] "BUTTON R2"]
        my jset KEYCODE_BUTTON_SELECT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_SELECT] "BUTTON SELECT"]
        my jset KEYCODE_BUTTON_C [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_C] "BUTTON C"]
        my jset KEYCODE_BUTTON_Z [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_Z] "BUTTON Z"]
    }
}
jregisterclass {org.allbinary.game.input.AndroidAPI9KeyFactory} ::AndroidAPI9KeyFactory

namespace eval ::AndroidAPI9KeyFactory {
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
        if {[expr {[::AndroidAPI9KeyFactory::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::AndroidAPI9KeyFactory::staticSet_instance [::AndroidAPI9KeyFactory new]
        }
        return [::AndroidAPI9KeyFactory::staticGet_instance]
    }
}


