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
# package org.allbinary.graphics.j2me.workarea.tools.event

if {[info object isa class ::MyGraphicItemEventListener]} {
    oo::define ::MyGraphicItemEventListener superclass ::JObject
} else {
oo::class create ::MyGraphicItemEventListener {
    superclass ::JObject
}
}

oo::define ::MyGraphicItemEventListener {
    method initDefaults_MyGraphicItemEventListener {} {
    }
    method initFields_MyGraphicItemEventListener {} {
        return
    }
    

    method delete {evt} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method duplicate {evt} {
        ::error [jexception AbstractMethodError duplicate]
    }
    

    method rotate {evt} {
        ::error [jexception AbstractMethodError rotate]
    }
    

    method highlight {evt} {
        ::error [jexception AbstractMethodError highlight]
    }
    

    method deselect {evt} {
        ::error [jexception AbstractMethodError deselect]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener} ::MyGraphicItemEventListener

namespace eval ::MyGraphicItemEventListener {
}


