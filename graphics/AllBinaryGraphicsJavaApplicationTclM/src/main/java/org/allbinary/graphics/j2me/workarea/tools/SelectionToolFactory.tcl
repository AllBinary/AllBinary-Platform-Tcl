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

if {[info object isa class ::SelectionToolFactory]} {
    oo::define ::SelectionToolFactory superclass ::JObject
} else {
oo::class create ::SelectionToolFactory {
    superclass ::JObject
}
}

oo::define ::SelectionToolFactory {
    method initDefaults_SelectionToolFactory {} {
    }
    method initFields_SelectionToolFactory {} {
        return
    }

    constructor {} {
        next
    }
    

    method getInstance {canvasJPanel} {
        return [::SelectionTool new $canvasJPanel]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.SelectionToolFactory} ::SelectionToolFactory {::GraphicsItemInterfaceFactoryInterface}

namespace eval ::SelectionToolFactory {
}


