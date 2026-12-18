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

if {[info object isa class ::GraphicItemBuilder]} {
    oo::define ::GraphicItemBuilder superclass ::JObject
} else {
oo::class create ::GraphicItemBuilder {
    superclass ::JObject
}
}

oo::define ::GraphicItemBuilder {
    method initDefaults_GraphicItemBuilder {} {
    }
    method initFields_GraphicItemBuilder {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.GraphicItemBuilder} ::GraphicItemBuilder

namespace eval ::GraphicItemBuilder {
    proc getInstance {node} {
        set graphicItemName [$node getNodeName]
        if {[expr {[jcompareto $graphicItemName [[::PointsDomUtil::getInstance] jget LINES]] == 0}]} {
            return [::LinesGraphicItem new $node]
        } else {
            ::error [jexception Exception [string cat "Graphic Item Does Not Exist: " $graphicItemName]]
        }
    }
}


