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
# package org.allbinary.logic.util.cache

if {[info object isa class ::AllBinaryObjectFactoryInterface]} {
    oo::define ::AllBinaryObjectFactoryInterface superclass ::JObject
} else {
oo::class create ::AllBinaryObjectFactoryInterface {
    superclass ::JObject
}
}

oo::define ::AllBinaryObjectFactoryInterface {
    method initDefaults_AllBinaryObjectFactoryInterface {} {
    }
    method initFields_AllBinaryObjectFactoryInterface {} {
        return
    }
    

    method getInstance {} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.logic.util.cache.AllBinaryObjectFactoryInterface} ::AllBinaryObjectFactoryInterface

namespace eval ::AllBinaryObjectFactoryInterface {
}


