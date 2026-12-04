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
# package org.allbinary.graphics.opengles

if {[info object isa class ::OpenGLESStrings]} {
    oo::define ::OpenGLESStrings superclass ::JObject
} else {
oo::class create ::OpenGLESStrings {
    superclass ::JObject
}
}

oo::define ::OpenGLESStrings {
    method initFields_OpenGLESStrings {} {
        return
    }

    constructor {} {
        next
        my initFields_OpenGLESStrings
    }
    

    method set {gl} {
        error [jexception RuntimeException {}]
    }
    

    method initFont {gl width height} {
        error [jexception RuntimeException {}]
    }
    

    method update {gl width height} {
        error [jexception RuntimeException {}]
    }
    

    method drawChar {gl graphics character x y anchor} {
        error [jexception RuntimeException {}]
    }
    

    method drawChars {gl graphics data offset length x y anchor} {
        error [jexception RuntimeException {}]
    }
    

    method drawString {gl graphics string x y anchor} {
        error [jexception RuntimeException {}]
    }
    

    method drawSubstring {gl graphics string offset len x y anchor} {
        error [jexception RuntimeException {}]
    }
    

    method charWidth {ch} {
        error [jexception RuntimeException {}]
    }
    

    method charsWidth {ch offset length} {
        error [jexception RuntimeException {}]
    }
    

    method stringWidth {string} {
        error [jexception RuntimeException {}]
    }
    

    method stringWidth {string offset len} {
        error [jexception RuntimeException {}]
    }
}

namespace eval ::OpenGLESStrings {
}


