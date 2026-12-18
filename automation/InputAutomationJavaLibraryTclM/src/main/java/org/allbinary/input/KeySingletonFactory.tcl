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
# package org.allbinary.input

if {[info object isa class ::KeySingletonFactory]} {
    oo::define ::KeySingletonFactory superclass ::JObject
} else {
oo::class create ::KeySingletonFactory {
    superclass ::JObject
}
}

oo::define ::KeySingletonFactory {
    method initDefaults_KeySingletonFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_KeySingletonFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_KeySingletonFactory
        next
        my initFields_KeySingletonFactory
    }
    
    
    
}
jregisterclass {org.allbinary.input.KeySingletonFactory} ::KeySingletonFactory

namespace eval ::KeySingletonFactory {
    variable keyStringHashtableValue {}
    variable keyStringHashtableSet 0
    proc staticGet_keyStringHashtable {} {
        jclinit
        variable keyStringHashtableValue
        variable keyStringHashtableSet
        if {!$keyStringHashtableSet} {
            set keyStringHashtableSet 1
            set keyStringHashtableValue [[::StdUtil::getInstance] createHashtable]
        }
        return $keyStringHashtableValue
    }
    proc staticSet_keyStringHashtable {value} {
        jclinit
        variable keyStringHashtableValue
        variable keyStringHashtableSet
        set keyStringHashtableSet 1
        set keyStringHashtableValue $value
    }
    variable keyArrayValue {}
    variable keyArraySet 0
    proc staticGet_keyArray {} {
        jclinit
        variable keyArrayValue
        variable keyArraySet
        if {!$keyArraySet} {
            set keyArraySet 1
            set keyArrayValue [jarrayfrom [list [::KeyEvent::staticGet_VK_0] [::KeyEvent::staticGet_VK_1] [::KeyEvent::staticGet_VK_2] [::KeyEvent::staticGet_VK_3] [::KeyEvent::staticGet_VK_4] [::KeyEvent::staticGet_VK_5] [::KeyEvent::staticGet_VK_6] [::KeyEvent::staticGet_VK_7] [::KeyEvent::staticGet_VK_8] [::KeyEvent::staticGet_VK_9] [::KeyEvent::staticGet_VK_A] [::KeyEvent::staticGet_VK_B] [::KeyEvent::staticGet_VK_C] [::KeyEvent::staticGet_VK_D] [::KeyEvent::staticGet_VK_E] [::KeyEvent::staticGet_VK_F] [::KeyEvent::staticGet_VK_G] [::KeyEvent::staticGet_VK_H] [::KeyEvent::staticGet_VK_I] [::KeyEvent::staticGet_VK_J] [::KeyEvent::staticGet_VK_K] [::KeyEvent::staticGet_VK_L] [::KeyEvent::staticGet_VK_M] [::KeyEvent::staticGet_VK_N] [::KeyEvent::staticGet_VK_O] [::KeyEvent::staticGet_VK_Q] [::KeyEvent::staticGet_VK_R] [::KeyEvent::staticGet_VK_S] [::KeyEvent::staticGet_VK_T] [::KeyEvent::staticGet_VK_U] [::KeyEvent::staticGet_VK_V] [::KeyEvent::staticGet_VK_W] [::KeyEvent::staticGet_VK_X] [::KeyEvent::staticGet_VK_Y] [::KeyEvent::staticGet_VK_Z] [::KeyEvent::staticGet_VK_NUMPAD0] [::KeyEvent::staticGet_VK_NUMPAD1] [::KeyEvent::staticGet_VK_NUMPAD2] [::KeyEvent::staticGet_VK_NUMPAD3] [::KeyEvent::staticGet_VK_NUMPAD4] [::KeyEvent::staticGet_VK_NUMPAD5] [::KeyEvent::staticGet_VK_NUMPAD6] [::KeyEvent::staticGet_VK_NUMPAD7] [::KeyEvent::staticGet_VK_NUMPAD8] [::KeyEvent::staticGet_VK_NUMPAD9] [::KeyEvent::staticGet_VK_NUM_LOCK] [::KeyEvent::staticGet_VK_F1] [::KeyEvent::staticGet_VK_F2] [::KeyEvent::staticGet_VK_F3] [::KeyEvent::staticGet_VK_F4] [::KeyEvent::staticGet_VK_F5] [::KeyEvent::staticGet_VK_F6] [::KeyEvent::staticGet_VK_F7] [::KeyEvent::staticGet_VK_F8] [::KeyEvent::staticGet_VK_F9] [::KeyEvent::staticGet_VK_F10] [::KeyEvent::staticGet_VK_F11] [::KeyEvent::staticGet_VK_F12] [::KeyEvent::staticGet_VK_F13] [::KeyEvent::staticGet_VK_F14] [::KeyEvent::staticGet_VK_F15] [::KeyEvent::staticGet_VK_F16] [::KeyEvent::staticGet_VK_F17] [::KeyEvent::staticGet_VK_F18] [::KeyEvent::staticGet_VK_F19] [::KeyEvent::staticGet_VK_F20] [::KeyEvent::staticGet_VK_F21] [::KeyEvent::staticGet_VK_F22] [::KeyEvent::staticGet_VK_F23] [::KeyEvent::staticGet_VK_F24] [::KeyEvent::staticGet_VK_ACCEPT] [::KeyEvent::staticGet_VK_ADD] [::KeyEvent::staticGet_VK_AGAIN] [::KeyEvent::staticGet_VK_ALL_CANDIDATES] [::KeyEvent::staticGet_VK_ALPHANUMERIC] [::KeyEvent::staticGet_VK_ALT] [::KeyEvent::staticGet_VK_ALT_GRAPH] [::KeyEvent::staticGet_VK_AMPERSAND] [::KeyEvent::staticGet_VK_ASTERISK] [::KeyEvent::staticGet_VK_AT] [::KeyEvent::staticGet_VK_BACK_QUOTE] [::KeyEvent::staticGet_VK_BACK_SLASH] [::KeyEvent::staticGet_VK_BACK_SPACE] [::KeyEvent::staticGet_VK_BEGIN] [::KeyEvent::staticGet_VK_BRACELEFT] [::KeyEvent::staticGet_VK_BRACERIGHT] [::KeyEvent::staticGet_VK_CANCEL] [::KeyEvent::staticGet_VK_CAPS_LOCK] [::KeyEvent::staticGet_VK_CIRCUMFLEX] [::KeyEvent::staticGet_VK_CLEAR] [::KeyEvent::staticGet_VK_CLOSE_BRACKET] [::KeyEvent::staticGet_VK_CODE_INPUT] [::KeyEvent::staticGet_VK_COLON] [::KeyEvent::staticGet_VK_COMMA] [::KeyEvent::staticGet_VK_COMPOSE] [::KeyEvent::staticGet_VK_CONTEXT_MENU] [::KeyEvent::staticGet_VK_CONTROL] [::KeyEvent::staticGet_VK_CONVERT] [::KeyEvent::staticGet_VK_COPY] [::KeyEvent::staticGet_VK_CUT] [::KeyEvent::staticGet_VK_DEAD_ABOVEDOT] [::KeyEvent::staticGet_VK_DEAD_ABOVERING] [::KeyEvent::staticGet_VK_DEAD_ACUTE] [::KeyEvent::staticGet_VK_DEAD_BREVE] [::KeyEvent::staticGet_VK_DEAD_CARON] [::KeyEvent::staticGet_VK_DEAD_CEDILLA] [::KeyEvent::staticGet_VK_DEAD_CIRCUMFLEX] [::KeyEvent::staticGet_VK_DEAD_DIAERESIS] [::KeyEvent::staticGet_VK_DEAD_DOUBLEACUTE] [::KeyEvent::staticGet_VK_DEAD_GRAVE] [::KeyEvent::staticGet_VK_DEAD_IOTA] [::KeyEvent::staticGet_VK_DEAD_MACRON] [::KeyEvent::staticGet_VK_DEAD_OGONEK] [::KeyEvent::staticGet_VK_DEAD_SEMIVOICED_SOUND] [::KeyEvent::staticGet_VK_DEAD_TILDE] [::KeyEvent::staticGet_VK_DEAD_VOICED_SOUND] [::KeyEvent::staticGet_VK_DECIMAL] [::KeyEvent::staticGet_VK_DELETE] [::KeyEvent::staticGet_VK_DIVIDE] [::KeyEvent::staticGet_VK_DOLLAR] [::KeyEvent::staticGet_VK_DOWN] [::KeyEvent::staticGet_VK_END] [::KeyEvent::staticGet_VK_ENTER] [::KeyEvent::staticGet_VK_EQUALS] [::KeyEvent::staticGet_VK_ESCAPE] [::KeyEvent::staticGet_VK_EURO_SIGN] [::KeyEvent::staticGet_VK_EXCLAMATION_MARK] [::KeyEvent::staticGet_VK_FINAL] [::KeyEvent::staticGet_VK_FIND] [::KeyEvent::staticGet_VK_FULL_WIDTH] [::KeyEvent::staticGet_VK_GREATER] [::KeyEvent::staticGet_VK_HALF_WIDTH] [::KeyEvent::staticGet_VK_HELP] [::KeyEvent::staticGet_VK_HIRAGANA] [::KeyEvent::staticGet_VK_HOME] [::KeyEvent::staticGet_VK_INPUT_METHOD_ON_OFF] [::KeyEvent::staticGet_VK_INSERT] [::KeyEvent::staticGet_VK_INVERTED_EXCLAMATION_MARK] [::KeyEvent::staticGet_VK_JAPANESE_HIRAGANA] [::KeyEvent::staticGet_VK_JAPANESE_KATAKANA] [::KeyEvent::staticGet_VK_JAPANESE_ROMAN] [::KeyEvent::staticGet_VK_KANA] [::KeyEvent::staticGet_VK_KANA_LOCK] [::KeyEvent::staticGet_VK_KANJI] [::KeyEvent::staticGet_VK_KATAKANA] [::KeyEvent::staticGet_VK_KP_DOWN] [::KeyEvent::staticGet_VK_KP_LEFT] [::KeyEvent::staticGet_VK_KP_RIGHT] [::KeyEvent::staticGet_VK_KP_UP] [::KeyEvent::staticGet_VK_LEFT] [::KeyEvent::staticGet_VK_LEFT_PARENTHESIS] [::KeyEvent::staticGet_VK_LESS] [::KeyEvent::staticGet_VK_META] [::KeyEvent::staticGet_VK_MINUS] [::KeyEvent::staticGet_VK_MODECHANGE] [::KeyEvent::staticGet_VK_MULTIPLY] [::KeyEvent::staticGet_VK_NONCONVERT] [::KeyEvent::staticGet_VK_NUMBER_SIGN] [::KeyEvent::staticGet_VK_OPEN_BRACKET] [::KeyEvent::staticGet_VK_PAGE_DOWN] [::KeyEvent::staticGet_VK_PAGE_UP] [::KeyEvent::staticGet_VK_PASTE] [::KeyEvent::staticGet_VK_PAUSE] [::KeyEvent::staticGet_VK_PERIOD] [::KeyEvent::staticGet_VK_PLUS] [::KeyEvent::staticGet_VK_PREVIOUS_CANDIDATE] [::KeyEvent::staticGet_VK_PRINTSCREEN] [::KeyEvent::staticGet_VK_PROPS] [::KeyEvent::staticGet_VK_QUOTE] [::KeyEvent::staticGet_VK_QUOTEDBL] [::KeyEvent::staticGet_VK_RIGHT] [::KeyEvent::staticGet_VK_RIGHT_PARENTHESIS] [::KeyEvent::staticGet_VK_SCROLL_LOCK] [::KeyEvent::staticGet_VK_SEMICOLON] [::KeyEvent::staticGet_VK_SEPARATER] [::KeyEvent::staticGet_VK_SEPARATOR] [::KeyEvent::staticGet_VK_SHIFT] [::KeyEvent::staticGet_VK_SLASH] [::KeyEvent::staticGet_VK_SPACE] [::KeyEvent::staticGet_VK_STOP] [::KeyEvent::staticGet_VK_SUBTRACT] [::KeyEvent::staticGet_VK_TAB] [::KeyEvent::staticGet_VK_UNDEFINED] [::KeyEvent::staticGet_VK_UNDERSCORE] [::KeyEvent::staticGet_VK_UNDO] [::KeyEvent::staticGet_VK_UP] [::KeyEvent::staticGet_VK_WINDOWS]] {ClassOrInterfaceType}]
        }
        return $keyArrayValue
    }
    proc staticSet_keyArray {value} {
        jclinit
        variable keyArrayValue
        variable keyArraySet
        set keyArraySet 1
        set keyArrayValue $value
    }
    variable jclinitDone 0
    proc jclinit {} {
        variable jclinitDone
        if {$jclinitDone} {return}
        set jclinitDone 1
        # Java static initializer
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        set STATIC_BLOCK "Static Block"
        try {
            for {set index 0} {[expr {$index < [[::KeySingletonFactory::staticGet_keyArray] length]}]} {jpostincr index 1} {
                set keyAsString [::KeyEvent::getKeyText [[::KeySingletonFactory::staticGet_keyArray] get $index]]
                [::KeySingletonFactory::staticGet_keyStringHashtable] put $keyAsString [[::KeySingletonFactory::staticGet_keyArray] get $index]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] "KeySingleFactory" $STATIC_BLOCK $e
        }
        return
    }
    proc getHashtable {} {
        return [::KeySingletonFactory::staticGet_keyStringHashtable]
    }
    proc getInstance {index} {
        return [jstr $index]
    }
    proc getArray {} {
        return [::KeySingletonFactory::staticGet_keyArray]
    }
}


