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
# package org.allbinary.data.tree.dom

if {[info object isa class ::URIResolverStrings]} {
    oo::define ::URIResolverStrings superclass ::JObject
} else {
oo::class create ::URIResolverStrings {
    superclass ::JObject
}
}

oo::define ::URIResolverStrings {
    method initDefaults_URIResolverStrings {} {
        my variable IMPORT_URL ATTEMPT BASE NEW_PATH NOTE URL_GLOBAL REQUIRED_EXTENSION RESOLVE
        set IMPORT_URL {}
        set ATTEMPT {}
        set BASE {}
        set NEW_PATH {}
        set NOTE {}
        set URL_GLOBAL {}
        set REQUIRED_EXTENSION {}
        set RESOLVE {}
    }
    method initFields_URIResolverStrings {} {
        my jset IMPORT_URL "/\{import url\}"
        my jset ATTEMPT "attempt to use xsl:import: href="
        my jset BASE "\nBase= "
        my jset NEW_PATH "\nNew path= "
        my jset NOTE "\nNote: "
        my jset URL_GLOBAL " is a urlglobal"
        my jset REQUIRED_EXTENSION "\nRequired Extension: "
        my jset RESOLVE "resolve"
        return
    }

    constructor {} {
        my initDefaults_URIResolverStrings
        next
        my initFields_URIResolverStrings
    }
    
}
jregisterclass {org.allbinary.data.tree.dom.URIResolverStrings} ::URIResolverStrings

namespace eval ::URIResolverStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::URIResolverStrings new]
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
        return [::URIResolverStrings::staticGet_instance]
    }
}


