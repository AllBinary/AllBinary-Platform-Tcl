# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.view
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ViewPositionBase}

if {[info object isa class ::ViewPosition]} {
    oo::define ::ViewPosition superclass ::ViewPositionBase
} else {
oo::class create ::ViewPosition {
    superclass ::ViewPositionBase
}
}

oo::define ::ViewPosition {
    method initDefaults_ViewPosition {} {
        my variable allbinaryLayer
        set allbinaryLayer {}
    }
    method initFields_ViewPosition {} {
        my jset allbinaryLayer [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]
        return
    }
    
    
    constructor {x y z} {
        my initDefaults_ViewPosition
        next $x $y $z
        my initFields_ViewPosition
    }
    

    method getX {} {
        return [[my jget allbinaryLayer] getXP]
    }
    

    method getY {} {
        return [[my jget allbinaryLayer] getYP]
    }
    

    method getZ {} {
        return [[my jget allbinaryLayer] getZP]
    }
    

    method getX2 {} {
        return [jint [expr {[my getX] + [[my jget allbinaryLayer] getWidth]}]]
    }
    

    method getY2 {} {
        return [jint [expr {[my getY] + [[my jget allbinaryLayer] getHeight]}]]
    }
    

    method getZ2 {} {
        return [jint [jlong [expr {[my getZ] + [[my jget allbinaryLayer] getDepth]}]]]
    }
    

    method setAllbinaryLayer {allbinaryLayer} {
        my jset allbinaryLayer $allbinaryLayer
    }
}
jregisterclass {org.allbinary.view.ViewPosition} ::ViewPosition

namespace eval ::ViewPosition {
    proc getInstanceD {} {
        return [::ViewPosition new 0 0 0]
    }
}


