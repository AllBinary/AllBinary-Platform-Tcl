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
# package org.allbinary.layer

if {[info object isa class ::NamedInterface]} {
    oo::define ::NamedInterface superclass ::JObject
} else {
oo::class create ::NamedInterface {
    superclass ::JObject
}
}

oo::define ::NamedInterface {
    method initDefaults_NamedInterface {} {
    }
    method initFields_NamedInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
}
jregisterclass {org.allbinary.layer.NamedInterface} ::NamedInterface

namespace eval ::NamedInterface {
}


