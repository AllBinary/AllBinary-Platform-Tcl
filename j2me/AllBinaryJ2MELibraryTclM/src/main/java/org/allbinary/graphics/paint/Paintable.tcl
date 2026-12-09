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

if {[info object isa class ::Paintable]} {
    oo::define ::Paintable superclass ::JObject
} else {
oo::class create ::Paintable {
    superclass ::JObject
}
}

oo::define ::Paintable {
    method initDefaults_Paintable {} {
    }
    method initFields_Paintable {} {
        return
    }

    constructor {} {
        my initDefaults_Paintable
        next
        my initFields_Paintable
    }
    

    method setBasicColorP {basicColor} {
    }
    

    method paint {graphics} {
    }
    

    method paintThreed {graphics} {
    }
}
jregisterclass {org.allbinary.graphics.paint.Paintable} ::Paintable {::PaintableInterface}

namespace eval ::Paintable {
}


