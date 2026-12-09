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
# package org.allbinary.graphics.paint

if {[info object isa class ::InitUpdatePaintableInterface]} {
    oo::define ::InitUpdatePaintableInterface superclass ::JObject
} else {
oo::class create ::InitUpdatePaintableInterface {
    superclass ::JObject
}
}

oo::define ::InitUpdatePaintableInterface {
    method initDefaults_InitUpdatePaintableInterface {} {
    }
    method initFields_InitUpdatePaintableInterface {} {
        return
    }
}
jregisterclass {org.allbinary.graphics.paint.InitUpdatePaintableInterface} ::InitUpdatePaintableInterface {::InitInterface ::UpdateInterface ::PaintableInterface}

namespace eval ::InitUpdatePaintableInterface {
}


