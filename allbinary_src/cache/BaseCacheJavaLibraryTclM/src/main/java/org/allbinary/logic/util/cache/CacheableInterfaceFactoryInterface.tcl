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

if {[info object isa class ::CacheableInterfaceFactoryInterface]} {
    oo::define ::CacheableInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::CacheableInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::CacheableInterfaceFactoryInterface {
    method initDefaults_CacheableInterfaceFactoryInterface {} {
    }
    method initFields_CacheableInterfaceFactoryInterface {} {
        return
    }
    

    method getInstance {key} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface} ::CacheableInterfaceFactoryInterface

namespace eval ::CacheableInterfaceFactoryInterface {
}


