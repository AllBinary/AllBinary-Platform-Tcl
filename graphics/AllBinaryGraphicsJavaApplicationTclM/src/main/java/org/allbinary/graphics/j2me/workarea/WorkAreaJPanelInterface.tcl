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
# package org.allbinary.graphics.j2me.workarea

if {[info object isa class ::WorkAreaJPanelInterface]} {
    oo::define ::WorkAreaJPanelInterface superclass ::JObject
} else {
oo::class create ::WorkAreaJPanelInterface {
    superclass ::JObject
}
}

oo::define ::WorkAreaJPanelInterface {
    method initDefaults_WorkAreaJPanelInterface {} {
    }
    method initFields_WorkAreaJPanelInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    
    method deselect {args} {
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError deselect]
            return
        }
        return [next {*}$args]
    }
    
    method select {args} {
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError select]
            return
        }
        return [next {*}$args]
    }
    

    method changeZoom {factor} {
        ::error [jexception AbstractMethodError changeZoom]
    }
    

    method explodeAll {} {
        ::error [jexception AbstractMethodError explodeAll]
    }
    

    method autoRotate {increments totalAngle} {
        ::error [jexception AbstractMethodError autoRotate]
    }
    

    method autoExplode {numberOfFrames explodeType} {
        ::error [jexception AbstractMethodError autoExplode]
    }
    

    method autoMirror {} {
        ::error [jexception AbstractMethodError autoMirror]
    }
    

    method play {} {
        ::error [jexception AbstractMethodError play]
    }
    

    method stop {} {
        ::error [jexception AbstractMethodError stop]
    }
    

    method isPlaying {} {
        ::error [jexception AbstractMethodError isPlaying]
    }
    

    method toDocument {} {
        ::error [jexception AbstractMethodError toDocument]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface} ::WorkAreaJPanelInterface {::KeyListener}

namespace eval ::WorkAreaJPanelInterface {
}


