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
# package org.allbinary.input

#TouchJ2MENone
if {[info object isa class ::TouchJ2ME]} {
    oo::define ::TouchJ2ME superclass ::JObject
} else {
oo::class create ::TouchJ2ME {
    superclass ::JObject
}
}

oo::define ::TouchJ2ME {
    method initDefaults_TouchJ2ME {} {
    }
    method initFields_TouchJ2ME {} {
        return
    }
    
    constructor {} {
        my initDefaults_TouchJ2ME
        next
        my initFields_TouchJ2ME
    }
    

    method pointerDragged {x y} {
    }
    

    method pointerPressed {x y} {
    }
    

    method pointerReleased {x y} {
    }
}
jregisterclass {org.allbinary.input.TouchJ2ME} ::TouchJ2ME

namespace eval ::TouchJ2ME {
}


