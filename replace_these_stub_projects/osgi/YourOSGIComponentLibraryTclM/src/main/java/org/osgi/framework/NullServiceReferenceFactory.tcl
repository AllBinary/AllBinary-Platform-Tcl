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
# package org.osgi.framework

if {[info object isa class ::NullServiceReferenceFactory]} {
    oo::define ::NullServiceReferenceFactory superclass ::JObject
} else {
oo::class create ::NullServiceReferenceFactory {
    superclass ::JObject
}
}

oo::define ::NullServiceReferenceFactory {
    method initDefaults_NullServiceReferenceFactory {} {
        my variable NULL_SERVICE_REFERENCE
        set NULL_SERVICE_REFERENCE {}
    }
    method initFields_NullServiceReferenceFactory {} {
        my jset NULL_SERVICE_REFERENCE [::NullServiceReference new]
        return
    }

    constructor {} {
        my initDefaults_NullServiceReferenceFactory
        next
        my initFields_NullServiceReferenceFactory
    }
    
}
jregisterclass {org.osgi.framework.NullServiceReferenceFactory} ::NullServiceReferenceFactory

namespace eval ::NullServiceReferenceFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NullServiceReferenceFactory new]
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
        return [::NullServiceReferenceFactory::staticGet_instance]
    }
}


