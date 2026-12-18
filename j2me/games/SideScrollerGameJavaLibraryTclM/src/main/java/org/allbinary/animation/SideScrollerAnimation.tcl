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
# package org.allbinary.animation

if {[info object isa class ::SideScrollerAnimation]} {
    oo::define ::SideScrollerAnimation superclass ::JObject
} else {
oo::class create ::SideScrollerAnimation {
    superclass ::JObject
}
}

oo::define ::SideScrollerAnimation {
    method initDefaults_SideScrollerAnimation {} {
    }
    method initFields_SideScrollerAnimation {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method jump {} {
    }
    

    method walk {} {
    }
    

    method run {} {
    }
    

    method crouch {} {
    }
}
jregisterclass {org.allbinary.animation.SideScrollerAnimation} ::SideScrollerAnimation

namespace eval ::SideScrollerAnimation {
}


