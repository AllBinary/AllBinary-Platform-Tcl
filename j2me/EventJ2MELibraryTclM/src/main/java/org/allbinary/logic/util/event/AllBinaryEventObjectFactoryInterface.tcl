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
# package org.allbinary.logic.util.event

if {[info object isa class ::AllBinaryEventObjectFactoryInterface]} {
    oo::define ::AllBinaryEventObjectFactoryInterface superclass ::JObject
} else {
oo::class create ::AllBinaryEventObjectFactoryInterface {
    superclass ::JObject
}
}

oo::define ::AllBinaryEventObjectFactoryInterface {
    method initDefaults_AllBinaryEventObjectFactoryInterface {} {
    }
    method initFields_AllBinaryEventObjectFactoryInterface {} {
        return
    }
    

    method getInstance {} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface} ::AllBinaryEventObjectFactoryInterface

namespace eval ::AllBinaryEventObjectFactoryInterface {
}


