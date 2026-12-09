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

if {[info object isa class ::MenuListener]} {
    oo::define ::MenuListener superclass ::JObject
} else {
oo::class create ::MenuListener {
    superclass ::JObject
}
}

oo::define ::MenuListener {
    method initDefaults_MenuListener {} {
    }
    method initFields_MenuListener {} {
        return
    }
    

    method open {} {
        ::error [jexception AbstractMethodError open]
    }
    

    method close {} {
        ::error [jexception AbstractMethodError close]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.MenuListener} ::MenuListener {::GameKeyEventSourceInterface}

namespace eval ::MenuListener {
}


