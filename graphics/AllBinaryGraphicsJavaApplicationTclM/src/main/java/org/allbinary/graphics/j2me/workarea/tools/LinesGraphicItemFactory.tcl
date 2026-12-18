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

if {[info object isa class ::LinesGraphicItemFactory]} {
    oo::define ::LinesGraphicItemFactory superclass ::JObject
} else {
oo::class create ::LinesGraphicItemFactory {
    superclass ::JObject
}
}

oo::define ::LinesGraphicItemFactory {
    method initDefaults_LinesGraphicItemFactory {} {
    }
    method initFields_LinesGraphicItemFactory {} {
        return
    }

    constructor {} {
        next
    }
    

    method getInstance {canvasJPanel} {
        return [::LinesGraphicItem new]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItemFactory} ::LinesGraphicItemFactory {::GraphicsItemInterfaceFactoryInterface}

namespace eval ::LinesGraphicItemFactory {
}


