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

if {[info object isa class ::GraphicsItemInterfaceFactoryInterface]} {
    oo::define ::GraphicsItemInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::GraphicsItemInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::GraphicsItemInterfaceFactoryInterface {
    method initDefaults_GraphicsItemInterfaceFactoryInterface {} {
    }
    method initFields_GraphicsItemInterfaceFactoryInterface {} {
        return
    }
    

    method getInstance {canvasJPanel} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.GraphicsItemInterfaceFactoryInterface} ::GraphicsItemInterfaceFactoryInterface

namespace eval ::GraphicsItemInterfaceFactoryInterface {
}


