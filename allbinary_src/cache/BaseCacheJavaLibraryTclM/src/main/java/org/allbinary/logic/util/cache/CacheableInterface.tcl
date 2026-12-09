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

if {[info object isa class ::CacheableInterface]} {
    oo::define ::CacheableInterface superclass ::JObject
} else {
oo::class create ::CacheableInterface {
    superclass ::JObject
}
}

oo::define ::CacheableInterface {
    method initDefaults_CacheableInterface {} {
    }
    method initFields_CacheableInterface {} {
        return
    }
    

    method getKey {} {
        ::error [jexception AbstractMethodError getKey]
    }
}
jregisterclass {org.allbinary.logic.util.cache.CacheableInterface} ::CacheableInterface

namespace eval ::CacheableInterface {
}


