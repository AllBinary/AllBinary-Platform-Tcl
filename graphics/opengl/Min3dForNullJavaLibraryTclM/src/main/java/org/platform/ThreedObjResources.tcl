# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.platform

if {[info object isa class ::ThreedObjResources]} {
    oo::define ::ThreedObjResources superclass ::JObject
} else {
oo::class create ::ThreedObjResources {
    superclass ::JObject
}
}

oo::define ::ThreedObjResources {
    method initDefaults_ThreedObjResources {} {
        my variable hashtable
        set hashtable {}
    }
    method initFields_ThreedObjResources {} {
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        return
    }

    constructor {} {
        my initDefaults_ThreedObjResources
        next
        my initFields_ThreedObjResources
    }
    
    

    method get {resourceName} {
        set resourceName2 [[my jget hashtable] get $resourceName]
        if {[expr {$resourceName2 ne {}}]} {
            return $resourceName2
        }
        return $resourceName
    }
}
jregisterclass {org.platform.ThreedObjResources} ::ThreedObjResources

namespace eval ::ThreedObjResources {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ThreedObjResources new]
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
        return [::ThreedObjResources::staticGet_instance]
    }
}


