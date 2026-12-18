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
# package org.allbinary.data.generator

if {[info object isa class ::IdGeneratorInterface]} {
    oo::define ::IdGeneratorInterface superclass ::JObject
} else {
oo::class create ::IdGeneratorInterface {
    superclass ::JObject
}
}

oo::define ::IdGeneratorInterface {
    method initDefaults_IdGeneratorInterface {} {
    }
    method initFields_IdGeneratorInterface {} {
        return
    }
    

    method getNext {} {
        ::error [jexception AbstractMethodError getNext]
    }
}
jregisterclass {org.allbinary.data.generator.IdGeneratorInterface} ::IdGeneratorInterface

namespace eval ::IdGeneratorInterface {
}


