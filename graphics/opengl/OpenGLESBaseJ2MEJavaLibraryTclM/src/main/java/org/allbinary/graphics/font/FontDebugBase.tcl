# Generated Code Do Not Modify
# package org.allbinary.graphics.font

#OpenGLESBaseJ2MEJavaLibrary
if {[info object isa class ::FontDebugBase]} {
    oo::define ::FontDebugBase superclass ::JObject
} else {
oo::class create ::FontDebugBase {
    superclass ::JObject
}
}

oo::define ::FontDebugBase {
    method initDefaults_FontDebugBase {} {
        my variable SET_FONT
        set SET_FONT {}
    }
    method initFields_FontDebugBase {} {
        my jset SET_FONT "setFont"
        return
    }

    constructor {} {
        my initDefaults_FontDebugBase
        next
        my initFields_FontDebugBase
    }
    
    

    method debugMetrics {currentFont convertedTextSize displayMetrics stringBuffer} {
    }
    

    method debugDpi {densityDpi stringBuffer} {
    }
    

    method debugDimension {currentFont convertedTextSize longestDimensionTotalPixels stringBuffer} {
    }
}
jregisterclass {org.allbinary.graphics.font.FontDebugBase} ::FontDebugBase

namespace eval ::FontDebugBase {
    variable instanceBaseValue {}
    variable instanceBaseSet 0
    proc staticGet_instanceBase {} {
        variable instanceBaseValue
        variable instanceBaseSet
        if {!$instanceBaseSet} {
            set instanceBaseSet 1
            set instanceBaseValue [::FontDebugBase new]
        }
        return $instanceBaseValue
    }
    proc staticSet_instanceBase {value} {
        variable instanceBaseValue
        variable instanceBaseSet
        set instanceBaseSet 1
        set instanceBaseValue $value
    }
    proc getInstance {} {
        return [::FontDebugBase::staticGet_instanceBase]
    }
}


