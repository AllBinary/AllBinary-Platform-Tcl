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

if {[info object isa class ::InitInterface]} {
    oo::define ::InitInterface superclass ::JObject
} else {
oo::class create ::InitInterface {
    superclass ::JObject
}
}

oo::define ::InitInterface {
    method initDefaults_InitInterface {} {
    }
    method initFields_InitInterface {} {
        return
    }
    

    method init {} {
        ::error [jexception AbstractMethodError init]
    }
}
jregisterclass {org.allbinary.init.InitInterface} ::InitInterface

namespace eval ::InitInterface {
}


