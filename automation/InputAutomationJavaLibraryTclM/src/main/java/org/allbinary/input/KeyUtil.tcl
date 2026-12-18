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

if {[info object isa class ::KeyUtil]} {
    oo::define ::KeyUtil superclass ::JObject
} else {
oo::class create ::KeyUtil {
    superclass ::JObject
}
}

oo::define ::KeyUtil {
    method initDefaults_KeyUtil {} {
    }
    method initFields_KeyUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.KeyUtil} ::KeyUtil

namespace eval ::KeyUtil {
    proc isNormallyDisplayed {keyCode} {
        set switchSelector $keyCode
        if {$switchSelector == [::KeyEvent::staticGet_VK_SPACE] || $switchSelector == [::KeyEvent::staticGet_VK_COMMA] || $switchSelector == [::KeyEvent::staticGet_VK_MINUS] || $switchSelector == [::KeyEvent::staticGet_VK_PERIOD] || $switchSelector == [::KeyEvent::staticGet_VK_SLASH] || $switchSelector == [::KeyEvent::staticGet_VK_0] || $switchSelector == [::KeyEvent::staticGet_VK_1] || $switchSelector == [::KeyEvent::staticGet_VK_2] || $switchSelector == [::KeyEvent::staticGet_VK_3] || $switchSelector == [::KeyEvent::staticGet_VK_4] || $switchSelector == [::KeyEvent::staticGet_VK_5] || $switchSelector == [::KeyEvent::staticGet_VK_6] || $switchSelector == [::KeyEvent::staticGet_VK_7] || $switchSelector == [::KeyEvent::staticGet_VK_8] || $switchSelector == [::KeyEvent::staticGet_VK_9] || $switchSelector == [::KeyEvent::staticGet_VK_SEMICOLON] || $switchSelector == [::KeyEvent::staticGet_VK_EQUALS] || $switchSelector == [::KeyEvent::staticGet_VK_A] || $switchSelector == [::KeyEvent::staticGet_VK_B] || $switchSelector == [::KeyEvent::staticGet_VK_C] || $switchSelector == [::KeyEvent::staticGet_VK_D] || $switchSelector == [::KeyEvent::staticGet_VK_E] || $switchSelector == [::KeyEvent::staticGet_VK_F] || $switchSelector == [::KeyEvent::staticGet_VK_G] || $switchSelector == [::KeyEvent::staticGet_VK_H] || $switchSelector == [::KeyEvent::staticGet_VK_I] || $switchSelector == [::KeyEvent::staticGet_VK_J] || $switchSelector == [::KeyEvent::staticGet_VK_K] || $switchSelector == [::KeyEvent::staticGet_VK_L] || $switchSelector == [::KeyEvent::staticGet_VK_M] || $switchSelector == [::KeyEvent::staticGet_VK_N] || $switchSelector == [::KeyEvent::staticGet_VK_O] || $switchSelector == [::KeyEvent::staticGet_VK_P] || $switchSelector == [::KeyEvent::staticGet_VK_Q] || $switchSelector == [::KeyEvent::staticGet_VK_R] || $switchSelector == [::KeyEvent::staticGet_VK_S] || $switchSelector == [::KeyEvent::staticGet_VK_T] || $switchSelector == [::KeyEvent::staticGet_VK_U] || $switchSelector == [::KeyEvent::staticGet_VK_V] || $switchSelector == [::KeyEvent::staticGet_VK_W] || $switchSelector == [::KeyEvent::staticGet_VK_X] || $switchSelector == [::KeyEvent::staticGet_VK_Y] || $switchSelector == [::KeyEvent::staticGet_VK_Z] || $switchSelector == [::KeyEvent::staticGet_VK_OPEN_BRACKET] || $switchSelector == [::KeyEvent::staticGet_VK_BACK_SLASH] || $switchSelector == [::KeyEvent::staticGet_VK_CLOSE_BRACKET] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD0] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD1] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD2] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD3] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD4] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD5] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD6] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD7] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD8] || $switchSelector == [::KeyEvent::staticGet_VK_NUMPAD9] || $switchSelector == [::KeyEvent::staticGet_VK_MULTIPLY] || $switchSelector == [::KeyEvent::staticGet_VK_ADD] || $switchSelector == [::KeyEvent::staticGet_VK_SEPARATER] || $switchSelector == [::KeyEvent::staticGet_VK_SUBTRACT] || $switchSelector == [::KeyEvent::staticGet_VK_DECIMAL] || $switchSelector == [::KeyEvent::staticGet_VK_DIVIDE]} {
                return true
        } else {
                return false
        }
    }
}


