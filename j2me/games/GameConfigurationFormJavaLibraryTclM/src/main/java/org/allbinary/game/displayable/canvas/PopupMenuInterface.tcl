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
# package org.allbinary.game.displayable.canvas

if {[info object isa class ::PopupMenuInterface]} {
    oo::define ::PopupMenuInterface superclass ::JObject
} else {
oo::class create ::PopupMenuInterface {
    superclass ::JObject
}
}

oo::define ::PopupMenuInterface {
    method initDefaults_PopupMenuInterface {} {
    }
    method initFields_PopupMenuInterface {} {
        return
    }
    

    method popupMenu {} {
        ::error [jexception AbstractMethodError popupMenu]
    }
    

    method closeMenu {} {
        ::error [jexception AbstractMethodError closeMenu]
    }
    

    method toggleMenu {} {
        ::error [jexception AbstractMethodError toggleMenu]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.PopupMenuInterface} ::PopupMenuInterface

namespace eval ::PopupMenuInterface {
}


