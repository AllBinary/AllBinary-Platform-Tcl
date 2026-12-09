# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.game.input

if {[info object isa class ::ABKeyEventWrapper]} {
    oo::define ::ABKeyEventWrapper superclass ::JObject
} else {
oo::class create ::ABKeyEventWrapper {
    superclass ::JObject
}
}

oo::define ::ABKeyEventWrapper {
    method initDefaults_ABKeyEventWrapper {} {
        my jset VK_ENTER 0
        my jset VK_BACK_SPACE 0
        my jset VK_TAB 0
        my jset VK_CANCEL 0
        my jset VK_CLEAR 0
        my jset VK_SHIFT 0
        my jset VK_CONTROL 0
        my jset VK_ALT 0
        my jset VK_PAUSE 0
        my jset VK_CAPS_LOCK 0
        my jset VK_ESCAPE 0
        my jset VK_SPACE 0
        my jset VK_PAGE_UP 0
        my jset VK_PAGE_DOWN 0
        my jset VK_END 0
        my jset VK_HOME 0
        my jset VK_LEFT 0
        my jset VK_UP 0
        my jset VK_RIGHT 0
        my jset VK_DOWN 0
        my jset VK_COMMA 0
        my jset VK_MINUS 0
        my jset VK_PERIOD 0
        my jset VK_SLASH 0
        my jset VK_0 0
        my jset VK_1 0
        my jset VK_2 0
        my jset VK_3 0
        my jset VK_4 0
        my jset VK_5 0
        my jset VK_6 0
        my jset VK_7 0
        my jset VK_8 0
        my jset VK_9 0
        my jset VK_SEMICOLON 0
        my jset VK_EQUALS 0
        my jset VK_A 0
        my jset VK_B 0
        my jset VK_C 0
        my jset VK_D 0
        my jset VK_E 0
        my jset VK_F 0
        my jset VK_G 0
        my jset VK_H 0
        my jset VK_I 0
        my jset VK_J 0
        my jset VK_K 0
        my jset VK_L 0
        my jset VK_M 0
        my jset VK_N 0
        my jset VK_O 0
        my jset VK_P 0
        my jset VK_Q 0
        my jset VK_R 0
        my jset VK_S 0
        my jset VK_T 0
        my jset VK_U 0
        my jset VK_V 0
        my jset VK_W 0
        my jset VK_X 0
        my jset VK_Y 0
        my jset VK_Z 0
        my jset VK_OPEN_BRACKET 0
        my jset VK_BACK_SLASH 0
        my jset VK_CLOSE_BRACKET 0
        my jset VK_NUMPAD0 0
        my jset VK_NUMPAD1 0
        my jset VK_NUMPAD2 0
        my jset VK_NUMPAD3 0
        my jset VK_NUMPAD4 0
        my jset VK_NUMPAD5 0
        my jset VK_NUMPAD6 0
        my jset VK_NUMPAD7 0
        my jset VK_NUMPAD8 0
        my jset VK_NUMPAD9 0
        my jset VK_MULTIPLY 0
        my jset VK_ADD 0
        my jset VK_SEPARATER 0
        my jset VK_SEPARATOR 0
        my jset VK_SUBTRACT 0
        my jset VK_DECIMAL 0
        my jset VK_DIVIDE 0
        my jset VK_DELETE 0
        my jset VK_NUM_LOCK 0
        my jset VK_SCROLL_LOCK 0
        my jset VK_F1 0
        my jset VK_F2 0
        my jset VK_F3 0
        my jset VK_F4 0
        my jset VK_F5 0
        my jset VK_F6 0
        my jset VK_F7 0
        my jset VK_F8 0
        my jset VK_F9 0
        my jset VK_F10 0
        my jset VK_F11 0
        my jset VK_F12 0
        my jset VK_F13 0
        my jset VK_F14 0
        my jset VK_F15 0
        my jset VK_F16 0
        my jset VK_F17 0
        my jset VK_F18 0
        my jset VK_F19 0
        my jset VK_F20 0
        my jset VK_F21 0
        my jset VK_F22 0
        my jset VK_F23 0
        my jset VK_F24 0
        my jset VK_PRINTSCREEN 0
        my jset VK_INSERT 0
        my jset VK_HELP 0
        my jset VK_META 0
        my jset VK_BACK_QUOTE 0
        my jset VK_QUOTE 0
        my jset VK_KP_UP 0
        my jset VK_KP_DOWN 0
        my jset VK_KP_LEFT 0
        my jset VK_KP_RIGHT 0
        my jset VK_DEAD_GRAVE 0
        my jset VK_DEAD_ACUTE 0
        my jset VK_DEAD_CIRCUMFLEX 0
        my jset VK_DEAD_TILDE 0
        my jset VK_DEAD_MACRON 0
        my jset VK_DEAD_BREVE 0
        my jset VK_DEAD_ABOVEDOT 0
        my jset VK_DEAD_DIAERESIS 0
        my jset VK_DEAD_ABOVERING 0
        my jset VK_DEAD_DOUBLEACUTE 0
        my jset VK_DEAD_CARON 0
        my jset VK_DEAD_CEDILLA 0
        my jset VK_DEAD_OGONEK 0
        my jset VK_DEAD_IOTA 0
        my jset VK_DEAD_VOICED_SOUND 0
        my jset VK_DEAD_SEMIVOICED_SOUND 0
        my jset VK_AMPERSAND 0
        my jset VK_ASTERISK 0
        my jset VK_QUOTEDBL 0
        my jset VK_LESS 0
        my jset VK_GREATER 0
        my jset VK_BRACELEFT 0
        my jset VK_BRACERIGHT 0
        my jset VK_AT 0
        my jset VK_COLON 0
        my jset VK_CIRCUMFLEX 0
        my jset VK_DOLLAR 0
        my jset VK_EURO_SIGN 0
        my jset VK_EXCLAMATION_MARK 0
        my jset VK_INVERTED_EXCLAMATION_MARK 0
        my jset VK_LEFT_PARENTHESIS 0
        my jset VK_NUMBER_SIGN 0
        my jset VK_PLUS 0
        my jset VK_RIGHT_PARENTHESIS 0
        my jset VK_UNDERSCORE 0
        my jset VK_WINDOWS 0
        my jset VK_CONTEXT_MENU 0
        my jset VK_FINAL 0
        my jset VK_CONVERT 0
        my jset VK_NONCONVERT 0
        my jset VK_ACCEPT 0
        my jset VK_MODECHANGE 0
        my jset VK_KANA 0
        my jset VK_KANJI 0
        my jset VK_ALPHANUMERIC 0
        my jset VK_KATAKANA 0
        my jset VK_HIRAGANA 0
        my jset VK_FULL_WIDTH 0
        my jset VK_HALF_WIDTH 0
        my jset VK_ROMAN_CHARACTERS 0
        my jset VK_ALL_CANDIDATES 0
        my jset VK_PREVIOUS_CANDIDATE 0
        my jset VK_CODE_INPUT 0
        my jset VK_JAPANESE_KATAKANA 0
        my jset VK_JAPANESE_HIRAGANA 0
        my jset VK_JAPANESE_ROMAN 0
        my jset VK_KANA_LOCK 0
        my jset VK_INPUT_METHOD_ON_OFF 0
        my jset VK_CUT 0
        my jset VK_COPY 0
        my jset VK_PASTE 0
        my jset VK_UNDO 0
        my jset VK_AGAIN 0
        my jset VK_FIND 0
        my jset VK_PROPS 0
        my jset VK_STOP 0
        my jset VK_COMPOSE 0
        my jset VK_ALT_GRAPH 0
        my jset VK_BEGIN 0
        my jset VK_UNDEFINED 0
    }
    method initFields_ABKeyEventWrapper {} {
        my jset VK_ENTER [::KeyEvent::staticGet_VK_ENTER]
        my jset VK_BACK_SPACE [::KeyEvent::staticGet_VK_BACK_SPACE]
        my jset VK_TAB [::KeyEvent::staticGet_VK_TAB]
        my jset VK_CANCEL [::KeyEvent::staticGet_VK_CANCEL]
        my jset VK_CLEAR [::KeyEvent::staticGet_VK_CLEAR]
        my jset VK_SHIFT [::KeyEvent::staticGet_VK_SHIFT]
        my jset VK_CONTROL [::KeyEvent::staticGet_VK_CONTROL]
        my jset VK_ALT [::KeyEvent::staticGet_VK_ALT]
        my jset VK_PAUSE [::KeyEvent::staticGet_VK_PAUSE]
        my jset VK_CAPS_LOCK [::KeyEvent::staticGet_VK_CAPS_LOCK]
        my jset VK_ESCAPE [::KeyEvent::staticGet_VK_ESCAPE]
        my jset VK_SPACE [::KeyEvent::staticGet_VK_SPACE]
        my jset VK_PAGE_UP [::KeyEvent::staticGet_VK_PAGE_UP]
        my jset VK_PAGE_DOWN [::KeyEvent::staticGet_VK_PAGE_DOWN]
        my jset VK_END [::KeyEvent::staticGet_VK_END]
        my jset VK_HOME [::KeyEvent::staticGet_VK_HOME]
        my jset VK_LEFT [::KeyEvent::staticGet_VK_LEFT]
        my jset VK_UP [::KeyEvent::staticGet_VK_UP]
        my jset VK_RIGHT [::KeyEvent::staticGet_VK_RIGHT]
        my jset VK_DOWN [::KeyEvent::staticGet_VK_DOWN]
        my jset VK_COMMA [::KeyEvent::staticGet_VK_COMMA]
        my jset VK_MINUS [::KeyEvent::staticGet_VK_MINUS]
        my jset VK_PERIOD [::KeyEvent::staticGet_VK_PERIOD]
        my jset VK_SLASH [::KeyEvent::staticGet_VK_SLASH]
        my jset VK_0 [::KeyEvent::staticGet_VK_0]
        my jset VK_1 [::KeyEvent::staticGet_VK_1]
        my jset VK_2 [::KeyEvent::staticGet_VK_2]
        my jset VK_3 [::KeyEvent::staticGet_VK_3]
        my jset VK_4 [::KeyEvent::staticGet_VK_4]
        my jset VK_5 [::KeyEvent::staticGet_VK_5]
        my jset VK_6 [::KeyEvent::staticGet_VK_6]
        my jset VK_7 [::KeyEvent::staticGet_VK_7]
        my jset VK_8 [::KeyEvent::staticGet_VK_8]
        my jset VK_9 [::KeyEvent::staticGet_VK_9]
        my jset VK_SEMICOLON [::KeyEvent::staticGet_VK_SEMICOLON]
        my jset VK_EQUALS [::KeyEvent::staticGet_VK_EQUALS]
        my jset VK_A [::KeyEvent::staticGet_VK_A]
        my jset VK_B [::KeyEvent::staticGet_VK_B]
        my jset VK_C [::KeyEvent::staticGet_VK_C]
        my jset VK_D [::KeyEvent::staticGet_VK_D]
        my jset VK_E [::KeyEvent::staticGet_VK_E]
        my jset VK_F [::KeyEvent::staticGet_VK_F]
        my jset VK_G [::KeyEvent::staticGet_VK_G]
        my jset VK_H [::KeyEvent::staticGet_VK_H]
        my jset VK_I [::KeyEvent::staticGet_VK_I]
        my jset VK_J [::KeyEvent::staticGet_VK_J]
        my jset VK_K [::KeyEvent::staticGet_VK_K]
        my jset VK_L [::KeyEvent::staticGet_VK_L]
        my jset VK_M [::KeyEvent::staticGet_VK_M]
        my jset VK_N [::KeyEvent::staticGet_VK_N]
        my jset VK_O [::KeyEvent::staticGet_VK_O]
        my jset VK_P [::KeyEvent::staticGet_VK_P]
        my jset VK_Q [::KeyEvent::staticGet_VK_Q]
        my jset VK_R [::KeyEvent::staticGet_VK_R]
        my jset VK_S [::KeyEvent::staticGet_VK_S]
        my jset VK_T [::KeyEvent::staticGet_VK_T]
        my jset VK_U [::KeyEvent::staticGet_VK_U]
        my jset VK_V [::KeyEvent::staticGet_VK_V]
        my jset VK_W [::KeyEvent::staticGet_VK_W]
        my jset VK_X [::KeyEvent::staticGet_VK_X]
        my jset VK_Y [::KeyEvent::staticGet_VK_Y]
        my jset VK_Z [::KeyEvent::staticGet_VK_Z]
        my jset VK_OPEN_BRACKET [::KeyEvent::staticGet_VK_OPEN_BRACKET]
        my jset VK_BACK_SLASH [::KeyEvent::staticGet_VK_BACK_SLASH]
        my jset VK_CLOSE_BRACKET [::KeyEvent::staticGet_VK_CLOSE_BRACKET]
        my jset VK_NUMPAD0 [::KeyEvent::staticGet_VK_NUMPAD0]
        my jset VK_NUMPAD1 [::KeyEvent::staticGet_VK_NUMPAD1]
        my jset VK_NUMPAD2 [::KeyEvent::staticGet_VK_NUMPAD2]
        my jset VK_NUMPAD3 [::KeyEvent::staticGet_VK_NUMPAD3]
        my jset VK_NUMPAD4 [::KeyEvent::staticGet_VK_NUMPAD4]
        my jset VK_NUMPAD5 [::KeyEvent::staticGet_VK_NUMPAD5]
        my jset VK_NUMPAD6 [::KeyEvent::staticGet_VK_NUMPAD6]
        my jset VK_NUMPAD7 [::KeyEvent::staticGet_VK_NUMPAD7]
        my jset VK_NUMPAD8 [::KeyEvent::staticGet_VK_NUMPAD8]
        my jset VK_NUMPAD9 [::KeyEvent::staticGet_VK_NUMPAD9]
        my jset VK_MULTIPLY [::KeyEvent::staticGet_VK_MULTIPLY]
        my jset VK_ADD [::KeyEvent::staticGet_VK_ADD]
        my jset VK_SEPARATER [::KeyEvent::staticGet_VK_SEPARATER]
        my jset VK_SEPARATOR [::KeyEvent::staticGet_VK_SEPARATOR]
        my jset VK_SUBTRACT [::KeyEvent::staticGet_VK_SUBTRACT]
        my jset VK_DECIMAL [::KeyEvent::staticGet_VK_DECIMAL]
        my jset VK_DIVIDE [::KeyEvent::staticGet_VK_DIVIDE]
        my jset VK_DELETE [::KeyEvent::staticGet_VK_DELETE]
        my jset VK_NUM_LOCK [::KeyEvent::staticGet_VK_NUM_LOCK]
        my jset VK_SCROLL_LOCK [::KeyEvent::staticGet_VK_SCROLL_LOCK]
        my jset VK_F1 [::KeyEvent::staticGet_VK_F1]
        my jset VK_F2 [::KeyEvent::staticGet_VK_F2]
        my jset VK_F3 [::KeyEvent::staticGet_VK_F3]
        my jset VK_F4 [::KeyEvent::staticGet_VK_F4]
        my jset VK_F5 [::KeyEvent::staticGet_VK_F5]
        my jset VK_F6 [::KeyEvent::staticGet_VK_F6]
        my jset VK_F7 [::KeyEvent::staticGet_VK_F7]
        my jset VK_F8 [::KeyEvent::staticGet_VK_F8]
        my jset VK_F9 [::KeyEvent::staticGet_VK_F9]
        my jset VK_F10 [::KeyEvent::staticGet_VK_F10]
        my jset VK_F11 [::KeyEvent::staticGet_VK_F11]
        my jset VK_F12 [::KeyEvent::staticGet_VK_F12]
        my jset VK_F13 [::KeyEvent::staticGet_VK_F13]
        my jset VK_F14 [::KeyEvent::staticGet_VK_F14]
        my jset VK_F15 [::KeyEvent::staticGet_VK_F15]
        my jset VK_F16 [::KeyEvent::staticGet_VK_F16]
        my jset VK_F17 [::KeyEvent::staticGet_VK_F17]
        my jset VK_F18 [::KeyEvent::staticGet_VK_F18]
        my jset VK_F19 [::KeyEvent::staticGet_VK_F19]
        my jset VK_F20 [::KeyEvent::staticGet_VK_F20]
        my jset VK_F21 [::KeyEvent::staticGet_VK_F21]
        my jset VK_F22 [::KeyEvent::staticGet_VK_F22]
        my jset VK_F23 [::KeyEvent::staticGet_VK_F23]
        my jset VK_F24 [::KeyEvent::staticGet_VK_F24]
        my jset VK_PRINTSCREEN [::KeyEvent::staticGet_VK_PRINTSCREEN]
        my jset VK_INSERT [::KeyEvent::staticGet_VK_INSERT]
        my jset VK_HELP [::KeyEvent::staticGet_VK_HELP]
        my jset VK_META [::KeyEvent::staticGet_VK_META]
        my jset VK_BACK_QUOTE [::KeyEvent::staticGet_VK_BACK_QUOTE]
        my jset VK_QUOTE [::KeyEvent::staticGet_VK_QUOTE]
        my jset VK_KP_UP [::KeyEvent::staticGet_VK_KP_UP]
        my jset VK_KP_DOWN [::KeyEvent::staticGet_VK_KP_DOWN]
        my jset VK_KP_LEFT [::KeyEvent::staticGet_VK_KP_LEFT]
        my jset VK_KP_RIGHT [::KeyEvent::staticGet_VK_KP_RIGHT]
        my jset VK_DEAD_GRAVE [::KeyEvent::staticGet_VK_DEAD_GRAVE]
        my jset VK_DEAD_ACUTE [::KeyEvent::staticGet_VK_DEAD_ACUTE]
        my jset VK_DEAD_CIRCUMFLEX [::KeyEvent::staticGet_VK_DEAD_CIRCUMFLEX]
        my jset VK_DEAD_TILDE [::KeyEvent::staticGet_VK_DEAD_TILDE]
        my jset VK_DEAD_MACRON [::KeyEvent::staticGet_VK_DEAD_MACRON]
        my jset VK_DEAD_BREVE [::KeyEvent::staticGet_VK_DEAD_BREVE]
        my jset VK_DEAD_ABOVEDOT [::KeyEvent::staticGet_VK_DEAD_ABOVEDOT]
        my jset VK_DEAD_DIAERESIS [::KeyEvent::staticGet_VK_DEAD_DIAERESIS]
        my jset VK_DEAD_ABOVERING [::KeyEvent::staticGet_VK_DEAD_ABOVERING]
        my jset VK_DEAD_DOUBLEACUTE [::KeyEvent::staticGet_VK_DEAD_DOUBLEACUTE]
        my jset VK_DEAD_CARON [::KeyEvent::staticGet_VK_DEAD_CARON]
        my jset VK_DEAD_CEDILLA [::KeyEvent::staticGet_VK_DEAD_CEDILLA]
        my jset VK_DEAD_OGONEK [::KeyEvent::staticGet_VK_DEAD_OGONEK]
        my jset VK_DEAD_IOTA [::KeyEvent::staticGet_VK_DEAD_IOTA]
        my jset VK_DEAD_VOICED_SOUND [::KeyEvent::staticGet_VK_DEAD_VOICED_SOUND]
        my jset VK_DEAD_SEMIVOICED_SOUND [::KeyEvent::staticGet_VK_DEAD_SEMIVOICED_SOUND]
        my jset VK_AMPERSAND [::KeyEvent::staticGet_VK_AMPERSAND]
        my jset VK_ASTERISK [::KeyEvent::staticGet_VK_ASTERISK]
        my jset VK_QUOTEDBL [::KeyEvent::staticGet_VK_QUOTEDBL]
        my jset VK_LESS [::KeyEvent::staticGet_VK_LESS]
        my jset VK_GREATER [::KeyEvent::staticGet_VK_GREATER]
        my jset VK_BRACELEFT [::KeyEvent::staticGet_VK_BRACELEFT]
        my jset VK_BRACERIGHT [::KeyEvent::staticGet_VK_BRACERIGHT]
        my jset VK_AT [::KeyEvent::staticGet_VK_AT]
        my jset VK_COLON [::KeyEvent::staticGet_VK_COLON]
        my jset VK_CIRCUMFLEX [::KeyEvent::staticGet_VK_CIRCUMFLEX]
        my jset VK_DOLLAR [::KeyEvent::staticGet_VK_DOLLAR]
        my jset VK_EURO_SIGN [::KeyEvent::staticGet_VK_EURO_SIGN]
        my jset VK_EXCLAMATION_MARK [::KeyEvent::staticGet_VK_EXCLAMATION_MARK]
        my jset VK_INVERTED_EXCLAMATION_MARK [::KeyEvent::staticGet_VK_INVERTED_EXCLAMATION_MARK]
        my jset VK_LEFT_PARENTHESIS [::KeyEvent::staticGet_VK_LEFT_PARENTHESIS]
        my jset VK_NUMBER_SIGN [::KeyEvent::staticGet_VK_NUMBER_SIGN]
        my jset VK_PLUS [::KeyEvent::staticGet_VK_PLUS]
        my jset VK_RIGHT_PARENTHESIS [::KeyEvent::staticGet_VK_RIGHT_PARENTHESIS]
        my jset VK_UNDERSCORE [::KeyEvent::staticGet_VK_UNDERSCORE]
        my jset VK_WINDOWS [::KeyEvent::staticGet_VK_WINDOWS]
        my jset VK_CONTEXT_MENU [::KeyEvent::staticGet_VK_CONTEXT_MENU]
        my jset VK_FINAL [::KeyEvent::staticGet_VK_FINAL]
        my jset VK_CONVERT [::KeyEvent::staticGet_VK_CONVERT]
        my jset VK_NONCONVERT [::KeyEvent::staticGet_VK_NONCONVERT]
        my jset VK_ACCEPT [::KeyEvent::staticGet_VK_ACCEPT]
        my jset VK_MODECHANGE [::KeyEvent::staticGet_VK_MODECHANGE]
        my jset VK_KANA [::KeyEvent::staticGet_VK_KANA]
        my jset VK_KANJI [::KeyEvent::staticGet_VK_KANJI]
        my jset VK_ALPHANUMERIC [::KeyEvent::staticGet_VK_ALPHANUMERIC]
        my jset VK_KATAKANA [::KeyEvent::staticGet_VK_KATAKANA]
        my jset VK_HIRAGANA [::KeyEvent::staticGet_VK_HIRAGANA]
        my jset VK_FULL_WIDTH [::KeyEvent::staticGet_VK_FULL_WIDTH]
        my jset VK_HALF_WIDTH [::KeyEvent::staticGet_VK_HALF_WIDTH]
        my jset VK_ROMAN_CHARACTERS [::KeyEvent::staticGet_VK_ROMAN_CHARACTERS]
        my jset VK_ALL_CANDIDATES [::KeyEvent::staticGet_VK_ALL_CANDIDATES]
        my jset VK_PREVIOUS_CANDIDATE [::KeyEvent::staticGet_VK_PREVIOUS_CANDIDATE]
        my jset VK_CODE_INPUT [::KeyEvent::staticGet_VK_CODE_INPUT]
        my jset VK_JAPANESE_KATAKANA [::KeyEvent::staticGet_VK_JAPANESE_KATAKANA]
        my jset VK_JAPANESE_HIRAGANA [::KeyEvent::staticGet_VK_JAPANESE_HIRAGANA]
        my jset VK_JAPANESE_ROMAN [::KeyEvent::staticGet_VK_JAPANESE_ROMAN]
        my jset VK_KANA_LOCK [::KeyEvent::staticGet_VK_KANA_LOCK]
        my jset VK_INPUT_METHOD_ON_OFF [::KeyEvent::staticGet_VK_INPUT_METHOD_ON_OFF]
        my jset VK_CUT [::KeyEvent::staticGet_VK_CUT]
        my jset VK_COPY [::KeyEvent::staticGet_VK_COPY]
        my jset VK_PASTE [::KeyEvent::staticGet_VK_PASTE]
        my jset VK_UNDO [::KeyEvent::staticGet_VK_UNDO]
        my jset VK_AGAIN [::KeyEvent::staticGet_VK_AGAIN]
        my jset VK_FIND [::KeyEvent::staticGet_VK_FIND]
        my jset VK_PROPS [::KeyEvent::staticGet_VK_PROPS]
        my jset VK_STOP [::KeyEvent::staticGet_VK_STOP]
        my jset VK_COMPOSE [::KeyEvent::staticGet_VK_COMPOSE]
        my jset VK_ALT_GRAPH [::KeyEvent::staticGet_VK_ALT_GRAPH]
        my jset VK_BEGIN [::KeyEvent::staticGet_VK_BEGIN]
        my jset VK_UNDEFINED [::KeyEvent::staticGet_VK_UNDEFINED]
        return
    }

    constructor {} {
        my initDefaults_ABKeyEventWrapper
        next
        my initFields_ABKeyEventWrapper
    }
    
}
jregisterclass {org.allbinary.game.input.ABKeyEventWrapper} ::ABKeyEventWrapper

namespace eval ::ABKeyEventWrapper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ABKeyEventWrapper new]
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
        return [::ABKeyEventWrapper::staticGet_instance]
    }
}


