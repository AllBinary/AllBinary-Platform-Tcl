# Generated Code Do Not Modify
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AndroidAPI9KeyFactory}

if {[info object isa class ::AndroidAPI12KeyFactory]} {
    oo::define ::AndroidAPI12KeyFactory superclass ::AndroidAPI9KeyFactory
} else {
oo::class create ::AndroidAPI12KeyFactory {
    superclass ::AndroidAPI9KeyFactory
}
}

oo::define ::AndroidAPI12KeyFactory {
    method initDefaults_AndroidAPI12KeyFactory {} {
    }
    method initFields_AndroidAPI12KeyFactory {} {
        return
    }
    
    
    constructor {} {
        next
        my jset KEYCODE_BUTTON_1 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_1] "BUTTON 1"]
        my jset KEYCODE_BUTTON_10 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_10] "BUTTON 10"]
        my jset KEYCODE_BUTTON_11 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_11] "BUTTON 11"]
        my jset KEYCODE_BUTTON_12 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_12] "BUTTON 12"]
        my jset KEYCODE_BUTTON_13 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_13] "BUTTON 13"]
        my jset KEYCODE_BUTTON_14 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_14] "BUTTON 14"]
        my jset KEYCODE_BUTTON_15 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_15] "BUTTON 15"]
        my jset KEYCODE_BUTTON_16 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_16] "BUTTON 16"]
        my jset KEYCODE_BUTTON_2 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_2] "BUTTON 2"]
        my jset KEYCODE_BUTTON_3 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_3] "BUTTON 3"]
        my jset KEYCODE_BUTTON_4 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_4] "BUTTON 4"]
        my jset KEYCODE_BUTTON_5 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_5] "BUTTON 5"]
        my jset KEYCODE_BUTTON_6 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_6] "BUTTON 6"]
        my jset KEYCODE_BUTTON_7 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_7] "BUTTON 7"]
        my jset KEYCODE_BUTTON_8 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_8] "BUTTON 8"]
        my jset KEYCODE_BUTTON_9 [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BUTTON_9] "BUTTON 9"]
    }
}
jregisterclass {org.allbinary.game.input.AndroidAPI12KeyFactory} ::AndroidAPI12KeyFactory

namespace eval ::AndroidAPI12KeyFactory {
    variable instance12Value {}
    variable instance12Set 0
    proc staticGet_instance12 {} {
        variable instance12Value
        variable instance12Set
        if {!$instance12Set} {
            set instance12Set 1
            set instance12Value [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
        return $instance12Value
    }
    proc staticSet_instance12 {value} {
        variable instance12Value
        variable instance12Set
        set instance12Set 1
        set instance12Value $value
    }
    proc getAPI12Instance {} {
        if {[expr {[::AndroidAPI12KeyFactory::staticGet_instance12] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::AndroidAPI12KeyFactory::staticSet_instance12 [::AndroidAPI12KeyFactory new]
        }
        return [::AndroidAPI12KeyFactory::staticGet_instance12]
    }
}


