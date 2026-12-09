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
# package org.allbinary.init

if {[info object isa class ::UpdateInterface]} {
    oo::define ::UpdateInterface superclass ::JObject
} else {
oo::class create ::UpdateInterface {
    superclass ::JObject
}
}

oo::define ::UpdateInterface {
    method initDefaults_UpdateInterface {} {
    }
    method initFields_UpdateInterface {} {
        return
    }
    

    method update {} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.init.UpdateInterface} ::UpdateInterface

namespace eval ::UpdateInterface {
}


