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
# package org.allbinary.graphics.j2me.workarea.canvas.event

if {[info object isa class ::MyCanvasEventListener]} {
    oo::define ::MyCanvasEventListener superclass ::JObject
} else {
oo::class create ::MyCanvasEventListener {
    superclass ::JObject
}
}

oo::define ::MyCanvasEventListener {
    method initDefaults_MyCanvasEventListener {} {
    }
    method initFields_MyCanvasEventListener {} {
        return
    }
    

    method delete {evt} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method duplicate {evt} {
        ::error [jexception AbstractMethodError duplicate]
    }
    

    method select {evt} {
        ::error [jexception AbstractMethodError select]
    }
    

    method rotate {evt} {
        ::error [jexception AbstractMethodError rotate]
    }
    

    method explode {evt} {
        ::error [jexception AbstractMethodError explode]
    }
    

    method autoExplode {evt} {
        ::error [jexception AbstractMethodError autoExplode]
    }
    

    method center {evt} {
        ::error [jexception AbstractMethodError center]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener} ::MyCanvasEventListener

namespace eval ::MyCanvasEventListener {
}


