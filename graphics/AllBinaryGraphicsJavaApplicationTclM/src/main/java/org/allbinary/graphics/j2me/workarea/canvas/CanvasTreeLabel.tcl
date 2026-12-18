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
# package org.allbinary.graphics.j2me.workarea.canvas

if {[info object isa class ::CanvasTreeLabel]} {
    oo::define ::CanvasTreeLabel superclass ::JObject
} else {
oo::class create ::CanvasTreeLabel {
    superclass ::JObject
}
}

oo::define ::CanvasTreeLabel {
    method initDefaults_CanvasTreeLabel {} {
        my variable label
        set label {}
    }
    method initFields_CanvasTreeLabel {} {
        
        return
    }
    
    constructor {str} {
        my initDefaults_CanvasTreeLabel
        next
        my jset label $str
    }
    

    method toString {} {
        return [my jget label]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel} ::CanvasTreeLabel

namespace eval ::CanvasTreeLabel {
}


