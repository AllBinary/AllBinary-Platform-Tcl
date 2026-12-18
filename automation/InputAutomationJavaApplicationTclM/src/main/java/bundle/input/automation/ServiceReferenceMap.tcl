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
# package bundle.input.automation

if {[info object isa class ::ServiceReferenceMap]} {
    oo::define ::ServiceReferenceMap superclass ::JObject
} else {
oo::class create ::ServiceReferenceMap {
    superclass ::JObject
}
}

oo::define ::ServiceReferenceMap {
    method initDefaults_ServiceReferenceMap {} {
        my variable serviceReference
        set serviceReference {}
    }
    method initFields_ServiceReferenceMap {} {
        
        return
    }
    
    constructor {serviceReference} {
        my initDefaults_ServiceReferenceMap
        next
        my jset serviceReference $serviceReference
    }
    

    method size {} {
        return [expr {-1}]
    }
    

    method isEmpty {} {
        return false
    }
    

    method containsKey {key} {
        return false
    }
    

    method containsValue {value} {
        return false
    }
    

    method get {key} {
        return [[my jget serviceReference] getProperty $key]
    }
    

    method put {key value} {
        return {}
    }
    

    method remove {key} {
        return {}
    }
    

    method putAll {m} {
    }
    

    method clear {} {
    }
    

    method keySet {} {
        set keyStringArray [[my jget serviceReference] getPropertyKeys]
        return {}
    }
    

    method values {} {
        return {}
    }
    

    method entrySet {} {
        return {}
    }
    
}
jregisterclass {bundle.input.automation.ServiceReferenceMap} ::ServiceReferenceMap {::Map}

namespace eval ::ServiceReferenceMap {
    proc toString1 {map} {
        set stringBuffer [::StringMaker new]
        return [jstr $stringBuffer]
    }
}


