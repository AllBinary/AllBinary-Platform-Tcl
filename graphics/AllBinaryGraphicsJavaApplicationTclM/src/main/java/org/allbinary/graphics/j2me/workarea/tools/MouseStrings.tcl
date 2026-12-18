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
# package org.allbinary.graphics.j2me.workarea.tools

if {[info object isa class ::MouseStrings]} {
    oo::define ::MouseStrings superclass ::JObject
} else {
oo::class create ::MouseStrings {
    superclass ::JObject
}
}

oo::define ::MouseStrings {
    method initDefaults_MouseStrings {} {
        my variable MOUSE_PRESSED MOUSE_RELEASED MOUSE_CLICKED MOUSE_DRAGGED MOUSE_MOVED MOUSE_PRESSED_LABEL MOUSE_RELEASED_LABEL MOUSE_CLICKED_LABEL MOUSE_DRAGGED_LABEL MOUSE_MOVED_LABEL
        set MOUSE_PRESSED {}
        set MOUSE_RELEASED {}
        set MOUSE_CLICKED {}
        set MOUSE_DRAGGED {}
        set MOUSE_MOVED {}
        set MOUSE_PRESSED_LABEL {}
        set MOUSE_RELEASED_LABEL {}
        set MOUSE_CLICKED_LABEL {}
        set MOUSE_DRAGGED_LABEL {}
        set MOUSE_MOVED_LABEL {}
    }
    method initFields_MouseStrings {} {
        my jset MOUSE_PRESSED "mousePressed"
        my jset MOUSE_RELEASED "mouseReleased"
        my jset MOUSE_CLICKED "mouseClicked"
        my jset MOUSE_DRAGGED "mouseDragged"
        my jset MOUSE_MOVED "mouseMoved"
        my jset MOUSE_PRESSED_LABEL [string cat "MousePressed" [[::CommonSeps::getInstance] jget COLON_SEP]]
        my jset MOUSE_RELEASED_LABEL [string cat "MouseReleased" [[::CommonSeps::getInstance] jget COLON_SEP]]
        my jset MOUSE_CLICKED_LABEL [string cat "MouseClicked" [[::CommonSeps::getInstance] jget COLON_SEP]]
        my jset MOUSE_DRAGGED_LABEL [string cat "MouseDragged" [[::CommonSeps::getInstance] jget COLON_SEP]]
        my jset MOUSE_MOVED_LABEL [string cat "MouseMoved" [[::CommonSeps::getInstance] jget COLON_SEP]]
        return
    }

    constructor {} {
        my initDefaults_MouseStrings
        next
        my initFields_MouseStrings
    }
    
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.MouseStrings} ::MouseStrings

namespace eval ::MouseStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MouseStrings new]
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
        return [::MouseStrings::staticGet_instance]
    }
}


