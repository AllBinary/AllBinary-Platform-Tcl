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

if {[info object isa class ::PaintableFactory]} {
    oo::define ::PaintableFactory superclass ::JObject
} else {
oo::class create ::PaintableFactory {
    superclass ::JObject
}
}

oo::define ::PaintableFactory {
    method initDefaults_PaintableFactory {} {
    }
    method initFields_PaintableFactory {} {
        return
    }

    constructor {} {
        my initDefaults_PaintableFactory
        next
        my initFields_PaintableFactory
    }
    

    method getInstance {} {
        return [::NullPaintable::getInstance]
    }
}
jregisterclass {org.allbinary.graphics.paint.PaintableFactory} ::PaintableFactory

namespace eval ::PaintableFactory {
}


