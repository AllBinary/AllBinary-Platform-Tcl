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
# package org.allbinary.graphics.form

if {[info object isa class ::ItemPaintable]} {
    oo::define ::ItemPaintable superclass ::JObject
} else {
oo::class create ::ItemPaintable {
    superclass ::JObject
}
}

oo::define ::ItemPaintable {
    method initFields_ItemPaintable {} {
        return
    }

    constructor {} {
        next
        my initFields_ItemPaintable
    }
    

    method paint {graphics currentIndex x y} {
    }
}

namespace eval ::ItemPaintable {
}


