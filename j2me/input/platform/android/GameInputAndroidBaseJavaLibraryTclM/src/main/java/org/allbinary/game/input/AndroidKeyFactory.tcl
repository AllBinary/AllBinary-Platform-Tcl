# Generated Code Do Not Modify
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ActivityFractureUtil}

if {[info object isa class ::AndroidKeyFactory]} {
    oo::define ::AndroidKeyFactory superclass ::ActivityFractureUtil
} else {
oo::class create ::AndroidKeyFactory {
    superclass ::ActivityFractureUtil
}
}

oo::define ::AndroidKeyFactory {
    method initDefaults_AndroidKeyFactory {} {
        my variable logUtil UNKNOWN KEYCODE_BUTTON_L1 KEYCODE_BUTTON_R1 KEYCODE_BUTTON_THUMBR KEYCODE_BUTTON_THUMBL KEYCODE_BUTTON_START KEYCODE_BUTTON_MODE KEYCODE_BUTTON_B KEYCODE_BUTTON_A KEYCODE_BUTTON_X KEYCODE_BUTTON_Y KEYCODE_BUTTON_L2 KEYCODE_BUTTON_R2 KEYCODE_BUTTON_SELECT KEYCODE_BUTTON_C KEYCODE_BUTTON_Z KEYCODE_BUTTON_1 KEYCODE_BUTTON_10 KEYCODE_BUTTON_11 KEYCODE_BUTTON_12 KEYCODE_BUTTON_13 KEYCODE_BUTTON_14 KEYCODE_BUTTON_15 KEYCODE_BUTTON_16 KEYCODE_BUTTON_2 KEYCODE_BUTTON_3 KEYCODE_BUTTON_4 KEYCODE_BUTTON_5 KEYCODE_BUTTON_6 KEYCODE_BUTTON_7 KEYCODE_BUTTON_8 KEYCODE_BUTTON_9 SOFT_LEFT SOFT_RIGHT HOME BACK CALL ENDCALL ZERO ONE TWO THREE FOUR FIVE SIX SEVEN EIGHT NINE STAR POUND DPAD_UP DPAD_DOWN DPAD_LEFT DPAD_RIGHT DPAD_CENTER VOLUME_UP VOLUME_DOWN POWER CAMERA CLEAR A B C D E F G H I J K L M N O P Q R S T U V W X Y Z COMMA PERIOD ALT_LEFT ALT_RIGHT SHIFT_LEFT SHIFT_RIGHT TAB SPACE SYM EXPLORER ENVELOPE ENTER DEL GRAVE MINUS EQUALS LEFT_BRACKET RIGHT_BRACKET BACKSLASH SEMICOLON APOSTROPHE SLASH AT NUM HEADSETHOOK FOCUS PLUS MENU NOTIFICATION SEARCH
        set logUtil {}
        set UNKNOWN {}
        set KEYCODE_BUTTON_L1 {}
        set KEYCODE_BUTTON_R1 {}
        set KEYCODE_BUTTON_THUMBR {}
        set KEYCODE_BUTTON_THUMBL {}
        set KEYCODE_BUTTON_START {}
        set KEYCODE_BUTTON_MODE {}
        set KEYCODE_BUTTON_B {}
        set KEYCODE_BUTTON_A {}
        set KEYCODE_BUTTON_X {}
        set KEYCODE_BUTTON_Y {}
        set KEYCODE_BUTTON_L2 {}
        set KEYCODE_BUTTON_R2 {}
        set KEYCODE_BUTTON_SELECT {}
        set KEYCODE_BUTTON_C {}
        set KEYCODE_BUTTON_Z {}
        set KEYCODE_BUTTON_1 {}
        set KEYCODE_BUTTON_10 {}
        set KEYCODE_BUTTON_11 {}
        set KEYCODE_BUTTON_12 {}
        set KEYCODE_BUTTON_13 {}
        set KEYCODE_BUTTON_14 {}
        set KEYCODE_BUTTON_15 {}
        set KEYCODE_BUTTON_16 {}
        set KEYCODE_BUTTON_2 {}
        set KEYCODE_BUTTON_3 {}
        set KEYCODE_BUTTON_4 {}
        set KEYCODE_BUTTON_5 {}
        set KEYCODE_BUTTON_6 {}
        set KEYCODE_BUTTON_7 {}
        set KEYCODE_BUTTON_8 {}
        set KEYCODE_BUTTON_9 {}
        set SOFT_LEFT {}
        set SOFT_RIGHT {}
        set HOME {}
        set BACK {}
        set CALL {}
        set ENDCALL {}
        set ZERO {}
        set ONE {}
        set TWO {}
        set THREE {}
        set FOUR {}
        set FIVE {}
        set SIX {}
        set SEVEN {}
        set EIGHT {}
        set NINE {}
        set STAR {}
        set POUND {}
        set DPAD_UP {}
        set DPAD_DOWN {}
        set DPAD_LEFT {}
        set DPAD_RIGHT {}
        set DPAD_CENTER {}
        set VOLUME_UP {}
        set VOLUME_DOWN {}
        set POWER {}
        set CAMERA {}
        set CLEAR {}
        set A {}
        set B {}
        set C {}
        set D {}
        set E {}
        set F {}
        set G {}
        set H {}
        set I {}
        set J {}
        set K {}
        set L {}
        set M {}
        set N {}
        set O {}
        set P {}
        set Q {}
        set R {}
        set S {}
        set T {}
        set U {}
        set V {}
        set W {}
        set X {}
        set Y {}
        set Z {}
        set COMMA {}
        set PERIOD {}
        set ALT_LEFT {}
        set ALT_RIGHT {}
        set SHIFT_LEFT {}
        set SHIFT_RIGHT {}
        set TAB {}
        set SPACE {}
        set SYM {}
        set EXPLORER {}
        set ENVELOPE {}
        set ENTER {}
        set DEL {}
        set GRAVE {}
        set MINUS {}
        set EQUALS {}
        set LEFT_BRACKET {}
        set RIGHT_BRACKET {}
        set BACKSLASH {}
        set SEMICOLON {}
        set APOSTROPHE {}
        set SLASH {}
        set AT {}
        set NUM {}
        set HEADSETHOOK {}
        set FOCUS {}
        set PLUS {}
        set MENU {}
        set NOTIFICATION {}
        set SEARCH {}
    }
    method initFields_AndroidKeyFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset UNKNOWN [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_UNKNOWN] "UNKNOWN"]
        my jset KEYCODE_BUTTON_L1 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_R1 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_THUMBR [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_THUMBL [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_START [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_MODE [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_B [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_A [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_X [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_Y [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_L2 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_R2 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_SELECT [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_C [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_Z [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_1 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_10 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_11 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_12 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_13 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_14 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_15 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_16 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_2 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_3 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_4 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_5 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_6 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_7 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_8 [my jget UNKNOWN]
        my jset KEYCODE_BUTTON_9 [my jget UNKNOWN]
        my jset SOFT_LEFT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SOFT_LEFT] "SOFT_LEFT"]
        my jset SOFT_RIGHT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SOFT_RIGHT] "SOFT_RIGHT"]
        my jset HOME [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_HOME] "HOME"]
        my jset BACK [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BACK] "BACK"]
        my jset CALL [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_CALL] "CALL"]
        my jset ENDCALL [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_ENDCALL] "ENDCALL"]
        my jset ZERO [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_0] [[::CommonPhoneStrings::getInstance] jget ZERO]]
        my jset ONE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_1] [[::CommonPhoneStrings::getInstance] jget ONE]]
        my jset TWO [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_2] [[::CommonPhoneStrings::getInstance] jget TWO]]
        my jset THREE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_3] [[::CommonPhoneStrings::getInstance] jget THREE]]
        my jset FOUR [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_4] [[::CommonPhoneStrings::getInstance] jget FOUR]]
        my jset FIVE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_5] [[::CommonPhoneStrings::getInstance] jget FIVE]]
        my jset SIX [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_6] [[::CommonPhoneStrings::getInstance] jget SIX]]
        my jset SEVEN [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_7] [[::CommonPhoneStrings::getInstance] jget SEVEN]]
        my jset EIGHT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_8] [[::CommonPhoneStrings::getInstance] jget EIGHT]]
        my jset NINE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_9] [[::CommonPhoneStrings::getInstance] jget NINE]]
        my jset STAR [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_STAR] [[::CommonPhoneStrings::getInstance] jget STAR]]
        my jset POUND [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_POUND] [[::CommonPhoneStrings::getInstance] jget POUND]]
        my jset DPAD_UP [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_DPAD_UP] "UP"]
        my jset DPAD_DOWN [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_DPAD_DOWN] "DOWN"]
        my jset DPAD_LEFT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_DPAD_LEFT] "LEFT"]
        my jset DPAD_RIGHT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_DPAD_RIGHT] "RIGHT"]
        my jset DPAD_CENTER [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_DPAD_CENTER] "CENTER"]
        my jset VOLUME_UP [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_VOLUME_UP] "VOLUME_UP"]
        my jset VOLUME_DOWN [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_VOLUME_DOWN] "VOLUME_DOWN"]
        my jset POWER [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_POWER] "POWER"]
        my jset CAMERA [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_CAMERA] "CAMERA"]
        my jset CLEAR [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_CLEAR] "CLEAR"]
        my jset A [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_A] "A"]
        my jset B [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_B] "B"]
        my jset C [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_C] "C"]
        my jset D [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_D] "D"]
        my jset E [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_E] "E"]
        my jset F [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_F] "F"]
        my jset G [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_G] "G"]
        my jset H [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_H] "H"]
        my jset I [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_I] "I"]
        my jset J [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_J] "J"]
        my jset K [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_K] "K"]
        my jset L [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_L] "L"]
        my jset M [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_M] "M"]
        my jset N [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_N] "N"]
        my jset O [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_O] "O"]
        my jset P [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_P] "P"]
        my jset Q [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_Q] "Q"]
        my jset R [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_R] "R"]
        my jset S [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_S] "S"]
        my jset T [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_T] "T"]
        my jset U [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_U] "U"]
        my jset V [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_V] "V"]
        my jset W [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_W] "W"]
        my jset X [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_X] "X"]
        my jset Y [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_Y] "Y"]
        my jset Z [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_Z] "Z"]
        my jset COMMA [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_COMMA] "COMMA"]
        my jset PERIOD [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_PERIOD] [[::AbPathData::getInstance] jget EXTENSION_SEP]]
        my jset ALT_LEFT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_ALT_LEFT] "ALT_LEFT"]
        my jset ALT_RIGHT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_ALT_RIGHT] "ALT_RIGHT"]
        my jset SHIFT_LEFT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SHIFT_LEFT] "SHIFT_LEFT"]
        my jset SHIFT_RIGHT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SHIFT_RIGHT] "SHIFT_RIGHT"]
        my jset TAB [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_TAB] "TAB"]
        my jset SPACE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SPACE] "SPACE"]
        my jset SYM [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SYM] "SYM"]
        my jset EXPLORER [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_EXPLORER] "EXPLORER"]
        my jset ENVELOPE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_ENVELOPE] "ENVELOPE"]
        my jset ENTER [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_ENTER] "ENTER"]
        my jset DEL [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_DEL] "DEL"]
        my jset GRAVE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_GRAVE] "GRAVE"]
        my jset MINUS [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_MINUS] "MINUS"]
        my jset EQUALS [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_EQUALS] "EQUALS"]
        my jset LEFT_BRACKET [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_LEFT_BRACKET] "LEFT_BRACKET"]
        my jset RIGHT_BRACKET [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_RIGHT_BRACKET] "RIGHT_BRACKET"]
        my jset BACKSLASH [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_BACKSLASH] "BACKSLASH"]
        my jset SEMICOLON [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SEMICOLON] "SEMICOLON"]
        my jset APOSTROPHE [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_APOSTROPHE] "APOSTROPHE"]
        my jset SLASH [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SLASH] "SLASH"]
        my jset AT [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_AT] "AT"]
        my jset NUM [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_NUM] "NUM"]
        my jset HEADSETHOOK [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_HEADSETHOOK] "HEADSETHOOK"]
        my jset FOCUS [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_FOCUS] "FOCUS"]
        my jset PLUS [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_PLUS] "PLUS"]
        my jset MENU [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_MENU] "MENU"]
        my jset NOTIFICATION [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_NOTIFICATION] "NOTIFICATION"]
        my jset SEARCH [::AndroidGameKey new [::KeyEvent::staticGet_KEYCODE_SEARCH] "SEARCH"]
        return
    }

    constructor {} {
        my initDefaults_AndroidKeyFactory
        next
        my initFields_AndroidKeyFactory
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF "Start/End" [self] [$commonStrings jget INIT]
            return
        }
        return [next {*}$args]
    }
    

    method isSubmission {input} {
        if {[expr {$input eq [my jget ENTER]}]} {
            return true
        } elseif {[expr {$input eq [my jget DPAD_CENTER]}]} {
            return true
        }
        return false
    }
    

    method isDelete {input} {
        return false
    }
    

    method isBackSpace {input} {
        if {[expr {$input eq [my jget DEL]}]} {
            return true
        }
        return false
    }
    

    method isLeft {input} {
        if {[expr {$input eq [my jget DPAD_LEFT]}]} {
            return true
        }
        return false
    }
    

    method isRight {input} {
        if {[expr {$input eq [my jget DPAD_RIGHT]}]} {
            return true
        }
        return false
    }
    

    method isUp {input} {
        if {[expr {$input eq [my jget DPAD_UP]}]} {
            return true
        }
        return false
    }
    

    method isDown {input} {
        if {[expr {$input eq [my jget DPAD_DOWN]}]} {
            return true
        }
        return false
    }
    

    method isEnter {input} {
        if {[expr {$input eq [my jget DPAD_CENTER]}]} {
            return true
        } elseif {[expr {$input eq [my jget ENTER]}]} {
            return true
        } elseif {[expr {$input eq [my jget CALL]}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.game.input.AndroidKeyFactory} ::AndroidKeyFactory

namespace eval ::AndroidKeyFactory {
}


