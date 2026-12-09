# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.logic.system

if {[info object isa class ::PlatformAssetManager]} {
    oo::define ::PlatformAssetManager superclass ::JObject
} else {
oo::class create ::PlatformAssetManager {
    superclass ::JObject
}
}

oo::define ::PlatformAssetManager {
    method initDefaults_PlatformAssetManager {} {
    }
    method initFields_PlatformAssetManager {} {
        return
    }

    constructor {} {
        my initDefaults_PlatformAssetManager
        next
        my initFields_PlatformAssetManager
    }
    
    

    method getResourceAsStream {resource} {
        set resourceUtil [::ResourceUtil::getInstance]
        set inputStream [$resourceUtil getResourceAsStream $resource]
        return $inputStream
    }
}
jregisterclass {org.allbinary.logic.system.PlatformAssetManager} ::PlatformAssetManager

namespace eval ::PlatformAssetManager {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PlatformAssetManager new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::PlatformAssetManager::staticGet_instance]
    }
}


