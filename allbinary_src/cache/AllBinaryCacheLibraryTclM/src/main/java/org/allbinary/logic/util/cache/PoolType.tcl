# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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

if {[info object isa class ::PoolType]} {
    oo::define ::PoolType superclass ::JObject
} else {
oo::class create ::PoolType {
    superclass ::JObject
}
}

oo::define ::PoolType {
    method initDefaults_PoolType {} {
        my jset cacheType {}
    }
    method initFields_PoolType {} {
        
        return
    }
    
    constructor {cacheType} {
        my initDefaults_PoolType
        next
        my initFields_PoolType
        my jset cacheType $cacheType
    }
    

    method getCacheType {} {
        return [my jget cacheType]
    }
    

    method toString {} {
        set POOL_TYPE "PoolType: "
        return [string cat $POOL_TYPE [jstr [my getCacheType]]]
    }
}
jregisterclass {org.allbinary.logic.util.cache.PoolType} ::PoolType

namespace eval ::PoolType {
}


