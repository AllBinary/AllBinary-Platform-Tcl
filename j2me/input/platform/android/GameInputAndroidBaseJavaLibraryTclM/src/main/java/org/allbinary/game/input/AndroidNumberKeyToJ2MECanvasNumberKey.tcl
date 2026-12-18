# Generated Code Do Not Modify
# package org.allbinary.game.input

if {[info object isa class ::AndroidNumberKeyToJ2MECanvasNumberKey]} {
    oo::define ::AndroidNumberKeyToJ2MECanvasNumberKey superclass ::JObject
} else {
oo::class create ::AndroidNumberKeyToJ2MECanvasNumberKey {
    superclass ::JObject
}
}

oo::define ::AndroidNumberKeyToJ2MECanvasNumberKey {
    method initDefaults_AndroidNumberKeyToJ2MECanvasNumberKey {} {
    }
    method initFields_AndroidNumberKeyToJ2MECanvasNumberKey {} {
        return
    }
    
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey} ::AndroidNumberKeyToJ2MECanvasNumberKey

namespace eval ::AndroidNumberKeyToJ2MECanvasNumberKey {
    variable androidtoJavaMicroEditionKeyMapValue {}
    variable androidtoJavaMicroEditionKeyMapSet 0
    proc staticGet_androidtoJavaMicroEditionKeyMap {} {
        variable androidtoJavaMicroEditionKeyMapValue
        variable androidtoJavaMicroEditionKeyMapSet
        if {!$androidtoJavaMicroEditionKeyMapSet} {
            set androidtoJavaMicroEditionKeyMapSet 1
            set androidtoJavaMicroEditionKeyMapValue [jarray 17 0 {INT}]
        }
        return $androidtoJavaMicroEditionKeyMapValue
    }
    proc staticSet_androidtoJavaMicroEditionKeyMap {value} {
        variable androidtoJavaMicroEditionKeyMapValue
        variable androidtoJavaMicroEditionKeyMapSet
        set androidtoJavaMicroEditionKeyMapSet 1
        set androidtoJavaMicroEditionKeyMapValue $value
    }
    proc init {} {
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_0] [::Canvas::staticGet_KEY_NUM0]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_1] [::Canvas::staticGet_KEY_NUM1]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_2] [::Canvas::staticGet_KEY_NUM2]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_3] [::Canvas::staticGet_KEY_NUM3]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_4] [::Canvas::staticGet_KEY_NUM4]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_5] [::Canvas::staticGet_KEY_NUM5]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_6] [::Canvas::staticGet_KEY_NUM6]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_7] [::Canvas::staticGet_KEY_NUM7]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_8] [::Canvas::staticGet_KEY_NUM8]
        [::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] set [::KeyEvent::staticGet_KEYCODE_9] [::Canvas::staticGet_KEY_NUM9]
    }
    proc getKey {key} {
        if {[expr {$key < [[::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] length]}]} {
            set value [[::AndroidNumberKeyToJ2MECanvasNumberKey::staticGet_androidtoJavaMicroEditionKeyMap] get $key]
            if {[expr {$value != 0}]} {
                return $value
            }
        }
        return $key
    }
}


