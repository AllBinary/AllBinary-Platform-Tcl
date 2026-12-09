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

if {[info object isa class ::PaintableInterface]} {
    oo::define ::PaintableInterface superclass ::JObject
} else {
oo::class create ::PaintableInterface {
    superclass ::JObject
}
}

oo::define ::PaintableInterface {
    method initDefaults_PaintableInterface {} {
    }
    method initFields_PaintableInterface {} {
        return
    }
    

    method paint {graphics} {
        ::error [jexception AbstractMethodError paint]
    }
    

    method paintThreed {graphics} {
        ::error [jexception AbstractMethodError paintThreed]
    }
}
jregisterclass {org.allbinary.graphics.paint.PaintableInterface} ::PaintableInterface

namespace eval ::PaintableInterface {
}


