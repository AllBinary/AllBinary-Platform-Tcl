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
# package org.allbinary.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseCircularPool}

if {[info object isa class ::AllBinaryLayerCircularPool]} {
    oo::define ::AllBinaryLayerCircularPool superclass ::BaseCircularPool
} else {
oo::class create ::AllBinaryLayerCircularPool {
    superclass ::BaseCircularPool
}
}

oo::define ::AllBinaryLayerCircularPool {
    method initDefaults_AllBinaryLayerCircularPool {} {
    }
    method initFields_AllBinaryLayerCircularPool {} {
        return
    }
    
    constructor {} {
        my initDefaults_AllBinaryLayerCircularPool
        next
        my initFields_AllBinaryLayerCircularPool
    }
    

    method initAllBinaryLayerCircularPool {allbinaryLayerFactoryInterface total} {
        my jset circularIndexUtil [::CircularIndexUtil::createInstance $total]
        my jset OBJECT_ARRAY [jarray $total {} {ClassOrInterfaceType}]
        for {set localIndex 0} {[expr {$localIndex < $total}]} {jpostincr localIndex 1} {
            [my jget OBJECT_ARRAY] set $localIndex [$allbinaryLayerFactoryInterface getInstance]
        }
    }
}
jregisterclass {org.allbinary.layer.AllBinaryLayerCircularPool} ::AllBinaryLayerCircularPool

namespace eval ::AllBinaryLayerCircularPool {
}


