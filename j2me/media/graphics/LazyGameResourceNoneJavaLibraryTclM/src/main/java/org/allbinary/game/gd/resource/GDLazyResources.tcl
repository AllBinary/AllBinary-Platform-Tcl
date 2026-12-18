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
# package org.allbinary.game.gd.resource

if {[info object isa class ::GDLazyResources]} {
    oo::define ::GDLazyResources superclass ::JObject
} else {
oo::class create ::GDLazyResources {
    superclass ::JObject
}
}

oo::define ::GDLazyResources {
    method initDefaults_GDLazyResources {} {
        my variable imageResourceWidthArray imageResourceHeightArray requiredResourcesBeforeLoadingArray
        set imageResourceWidthArray {}
        set imageResourceHeightArray {}
        set requiredResourcesBeforeLoadingArray {}
    }
    method initFields_GDLazyResources {} {
        my jset imageResourceWidthArray [jarrayfrom [list ] {INT}]
        my jset imageResourceHeightArray [jarrayfrom [list ] {INT}]
        my jset requiredResourcesBeforeLoadingArray [jarrayfrom [list ] {ClassOrInterfaceType}]
        return
    }

    constructor {} {
        my initDefaults_GDLazyResources
        next
        my initFields_GDLazyResources
    }
    
}
jregisterclass {org.allbinary.game.gd.resource.GDLazyResources} ::GDLazyResources

namespace eval ::GDLazyResources {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GDLazyResources new]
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
        return [::GDLazyResources::staticGet_instance]
    }
}


