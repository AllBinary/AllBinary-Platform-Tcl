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
        my variable VK_ENTER VK_BACK_SPACE VK_TAB VK_CANCEL VK_CLEAR VK_SHIFT VK_CONTROL VK_ALT VK_PAUSE VK_CAPS_LOCK VK_ESCAPE VK_SPACE VK_PAGE_UP VK_PAGE_DOWN VK_END VK_HOME VK_LEFT VK_UP VK_RIGHT VK_DOWN VK_COMMA VK_MINUS VK_PERIOD VK_SLASH VK_0 VK_1 VK_2 VK_3 VK_4 VK_5 VK_6 VK_7 VK_8 VK_9 VK_SEMICOLON VK_EQUALS VK_A VK_B VK_C VK_D VK_E VK_F VK_G VK_H VK_I VK_J VK_K VK_L VK_M VK_N VK_O VK_P VK_Q VK_R VK_S VK_T VK_U VK_V VK_W VK_X VK_Y VK_Z VK_OPEN_BRACKET VK_BACK_SLASH VK_CLOSE_BRACKET VK_NUMPAD0 VK_NUMPAD1 VK_NUMPAD2 VK_NUMPAD3 VK_NUMPAD4 VK_NUMPAD5 VK_NUMPAD6 VK_NUMPAD7 VK_NUMPAD8 VK_NUMPAD9 VK_MULTIPLY VK_ADD VK_SEPARATER VK_SEPARATOR VK_SUBTRACT VK_DECIMAL VK_DIVIDE VK_DELETE VK_NUM_LOCK VK_SCROLL_LOCK VK_F1 VK_F2 VK_F3 VK_F4 VK_F5 VK_F6 VK_F7 VK_F8 VK_F9 VK_F10 VK_F11 VK_F12 VK_F13 VK_F14 VK_F15 VK_F16 VK_F17 VK_F18 VK_F19 VK_F20 VK_F21 VK_F22 VK_F23 VK_F24 VK_PRINTSCREEN VK_INSERT VK_HELP VK_META VK_BACK_QUOTE VK_QUOTE VK_KP_UP VK_KP_DOWN VK_KP_LEFT VK_KP_RIGHT VK_DEAD_GRAVE VK_DEAD_ACUTE VK_DEAD_CIRCUMFLEX VK_DEAD_TILDE VK_DEAD_MACRON VK_DEAD_BREVE VK_DEAD_ABOVEDOT VK_DEAD_DIAERESIS VK_DEAD_ABOVERING VK_DEAD_DOUBLEACUTE VK_DEAD_CARON VK_DEAD_CEDILLA VK_DEAD_OGONEK VK_DEAD_IOTA VK_DEAD_VOICED_SOUND VK_DEAD_SEMIVOICED_SOUND VK_AMPERSAND VK_ASTERISK VK_QUOTEDBL VK_LESS VK_GREATER VK_BRACELEFT VK_BRACERIGHT VK_AT VK_COLON VK_CIRCUMFLEX VK_DOLLAR VK_EURO_SIGN VK_EXCLAMATION_MARK VK_INVERTED_EXCLAMATION_MARK VK_LEFT_PARENTHESIS VK_NUMBER_SIGN VK_PLUS VK_RIGHT_PARENTHESIS VK_UNDERSCORE VK_WINDOWS VK_CONTEXT_MENU VK_FINAL VK_CONVERT VK_NONCONVERT VK_ACCEPT VK_MODECHANGE VK_KANA VK_KANJI VK_ALPHANUMERIC VK_KATAKANA VK_HIRAGANA VK_FULL_WIDTH VK_HALF_WIDTH VK_ROMAN_CHARACTERS VK_ALL_CANDIDATES VK_PREVIOUS_CANDIDATE VK_CODE_INPUT VK_JAPANESE_KATAKANA VK_JAPANESE_HIRAGANA VK_JAPANESE_ROMAN VK_KANA_LOCK VK_INPUT_METHOD_ON_OFF VK_CUT VK_COPY VK_PASTE VK_UNDO VK_AGAIN VK_FIND VK_PROPS VK_STOP VK_COMPOSE VK_ALT_GRAPH VK_BEGIN VK_UNDEFINED
        set VK_ENTER 0
        set VK_BACK_SPACE 0
        set VK_TAB 0
        set VK_CANCEL 0
        set VK_CLEAR 0
        set VK_SHIFT 0
        set VK_CONTROL 0
        set VK_ALT 0
        set VK_PAUSE 0
        set VK_CAPS_LOCK 0
        set VK_ESCAPE 0
        set VK_SPACE 0
        set VK_PAGE_UP 0
        set VK_PAGE_DOWN 0
        set VK_END 0
        set VK_HOME 0
        set VK_LEFT 0
        set VK_UP 0
        set VK_RIGHT 0
        set VK_DOWN 0
        set VK_COMMA 0
        set VK_MINUS 0
        set VK_PERIOD 0
        set VK_SLASH 0
        set VK_0 0
        set VK_1 0
        set VK_2 0
        set VK_3 0
        set VK_4 0
        set VK_5 0
        set VK_6 0
        set VK_7 0
        set VK_8 0
        set VK_9 0
        set VK_SEMICOLON 0
        set VK_EQUALS 0
        set VK_A 0
        set VK_B 0
        set VK_C 0
        set VK_D 0
        set VK_E 0
        set VK_F 0
        set VK_G 0
        set VK_H 0
        set VK_I 0
        set VK_J 0
        set VK_K 0
        set VK_L 0
        set VK_M 0
        set VK_N 0
        set VK_O 0
        set VK_P 0
        set VK_Q 0
        set VK_R 0
        set VK_S 0
        set VK_T 0
        set VK_U 0
        set VK_V 0
        set VK_W 0
        set VK_X 0
        set VK_Y 0
        set VK_Z 0
        set VK_OPEN_BRACKET 0
        set VK_BACK_SLASH 0
        set VK_CLOSE_BRACKET 0
        set VK_NUMPAD0 0
        set VK_NUMPAD1 0
        set VK_NUMPAD2 0
        set VK_NUMPAD3 0
        set VK_NUMPAD4 0
        set VK_NUMPAD5 0
        set VK_NUMPAD6 0
        set VK_NUMPAD7 0
        set VK_NUMPAD8 0
        set VK_NUMPAD9 0
        set VK_MULTIPLY 0
        set VK_ADD 0
        set VK_SEPARATER 0
        set VK_SEPARATOR 0
        set VK_SUBTRACT 0
        set VK_DECIMAL 0
        set VK_DIVIDE 0
        set VK_DELETE 0
        set VK_NUM_LOCK 0
        set VK_SCROLL_LOCK 0
        set VK_F1 0
        set VK_F2 0
        set VK_F3 0
        set VK_F4 0
        set VK_F5 0
        set VK_F6 0
        set VK_F7 0
        set VK_F8 0
        set VK_F9 0
        set VK_F10 0
        set VK_F11 0
        set VK_F12 0
        set VK_F13 0
        set VK_F14 0
        set VK_F15 0
        set VK_F16 0
        set VK_F17 0
        set VK_F18 0
        set VK_F19 0
        set VK_F20 0
        set VK_F21 0
        set VK_F22 0
        set VK_F23 0
        set VK_F24 0
        set VK_PRINTSCREEN 0
        set VK_INSERT 0
        set VK_HELP 0
        set VK_META 0
        set VK_BACK_QUOTE 0
        set VK_QUOTE 0
        set VK_KP_UP 0
        set VK_KP_DOWN 0
        set VK_KP_LEFT 0
        set VK_KP_RIGHT 0
        set VK_DEAD_GRAVE 0
        set VK_DEAD_ACUTE 0
        set VK_DEAD_CIRCUMFLEX 0
        set VK_DEAD_TILDE 0
        set VK_DEAD_MACRON 0
        set VK_DEAD_BREVE 0
        set VK_DEAD_ABOVEDOT 0
        set VK_DEAD_DIAERESIS 0
        set VK_DEAD_ABOVERING 0
        set VK_DEAD_DOUBLEACUTE 0
        set VK_DEAD_CARON 0
        set VK_DEAD_CEDILLA 0
        set VK_DEAD_OGONEK 0
        set VK_DEAD_IOTA 0
        set VK_DEAD_VOICED_SOUND 0
        set VK_DEAD_SEMIVOICED_SOUND 0
        set VK_AMPERSAND 0
        set VK_ASTERISK 0
        set VK_QUOTEDBL 0
        set VK_LESS 0
        set VK_GREATER 0
        set VK_BRACELEFT 0
        set VK_BRACERIGHT 0
        set VK_AT 0
        set VK_COLON 0
        set VK_CIRCUMFLEX 0
        set VK_DOLLAR 0
        set VK_EURO_SIGN 0
        set VK_EXCLAMATION_MARK 0
        set VK_INVERTED_EXCLAMATION_MARK 0
        set VK_LEFT_PARENTHESIS 0
        set VK_NUMBER_SIGN 0
        set VK_PLUS 0
        set VK_RIGHT_PARENTHESIS 0
        set VK_UNDERSCORE 0
        set VK_WINDOWS 0
        set VK_CONTEXT_MENU 0
        set VK_FINAL 0
        set VK_CONVERT 0
        set VK_NONCONVERT 0
        set VK_ACCEPT 0
        set VK_MODECHANGE 0
        set VK_KANA 0
        set VK_KANJI 0
        set VK_ALPHANUMERIC 0
        set VK_KATAKANA 0
        set VK_HIRAGANA 0
        set VK_FULL_WIDTH 0
        set VK_HALF_WIDTH 0
        set VK_ROMAN_CHARACTERS 0
        set VK_ALL_CANDIDATES 0
        set VK_PREVIOUS_CANDIDATE 0
        set VK_CODE_INPUT 0
        set VK_JAPANESE_KATAKANA 0
        set VK_JAPANESE_HIRAGANA 0
        set VK_JAPANESE_ROMAN 0
        set VK_KANA_LOCK 0
        set VK_INPUT_METHOD_ON_OFF 0
        set VK_CUT 0
        set VK_COPY 0
        set VK_PASTE 0
        set VK_UNDO 0
        set VK_AGAIN 0
        set VK_FIND 0
        set VK_PROPS 0
        set VK_STOP 0
        set VK_COMPOSE 0
        set VK_ALT_GRAPH 0
        set VK_BEGIN 0
        set VK_UNDEFINED 0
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


