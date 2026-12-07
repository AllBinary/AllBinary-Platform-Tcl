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
    method initDefaults_OpenGLESStrings {} {
    }
    method initFields_OpenGLESStrings {} {
        return
    }

    constructor {} {
        my initDefaults_OpenGLESStrings
        next
        my initFields_OpenGLESStrings
    }
    

    method set {gl} {
        ::error [jexception RuntimeException {}]
    }
    

    method initFont {gl width height} {
        ::error [jexception RuntimeException {}]
    }
    

    method update {gl width height} {
        ::error [jexception RuntimeException {}]
    }
    

    method drawChar {gl graphics character x y anchor} {
        ::error [jexception RuntimeException {}]
    }
    

    method drawChars {gl graphics data offset length x y anchor} {
        ::error [jexception RuntimeException {}]
    }
    

    method drawString {gl graphics string x y anchor} {
        ::error [jexception RuntimeException {}]
    }
    

    method drawSubstring {gl graphics string offset len x y anchor} {
        ::error [jexception RuntimeException {}]
    }
    

    method charWidth {ch} {
        ::error [jexception RuntimeException {}]
    }
    

    method charsWidth {ch offset length} {
        ::error [jexception RuntimeException {}]
    }
    
    method stringWidth {args} {
        if {[llength $args] == 1} {
            lassign $args string
        ::error [jexception RuntimeException {}]
            return
        }
        if {[llength $args] == 3} {
            lassign $args string offset len
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLESStrings} ::OpenGLESStrings

namespace eval ::OpenGLESStrings {
}


