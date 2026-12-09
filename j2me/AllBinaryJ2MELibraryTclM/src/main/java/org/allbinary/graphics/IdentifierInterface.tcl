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
# package org.allbinary.graphics

if {[info object isa class ::IdentifierInterface]} {
    oo::define ::IdentifierInterface superclass ::JObject
} else {
oo::class create ::IdentifierInterface {
    superclass ::JObject
}
}

oo::define ::IdentifierInterface {
    method initDefaults_IdentifierInterface {} {
    }
    method initFields_IdentifierInterface {} {
        return
    }
    

    method getId {} {
        ::error [jexception AbstractMethodError getId]
    }
}
jregisterclass {org.allbinary.graphics.IdentifierInterface} ::IdentifierInterface

namespace eval ::IdentifierInterface {
}


