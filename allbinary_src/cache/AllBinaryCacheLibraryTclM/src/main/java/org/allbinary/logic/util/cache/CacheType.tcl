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

if {[info object isa class ::CacheType]} {
    oo::define ::CacheType superclass ::JObject
} else {
oo::class create ::CacheType {
    superclass ::JObject
}
}

oo::define ::CacheType {
    method initDefaults_CacheType {} {
        my jset vendor {}
        my jset type {}
    }
    method initFields_CacheType {} {
        
        
        return
    }
    
    constructor {vendor type} {
        my initDefaults_CacheType
        next
        my initFields_CacheType
        my jset vendor $vendor
        my jset type $type
    }
    

    method getVendor {} {
        return [my jget vendor]
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "CacheType: Vendor: "
        $stringBuffer append [my getVendor]
        $stringBuffer append " Type: "
        $stringBuffer append [my getType]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.logic.util.cache.CacheType} ::CacheType

namespace eval ::CacheType {
}


