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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerProcessor}

if {[info object isa class ::SingleLayerLayerProcessor]} {
    oo::define ::SingleLayerLayerProcessor superclass ::LayerProcessor
} else {
oo::class create ::SingleLayerLayerProcessor {
    superclass ::LayerProcessor
}
}

oo::define ::SingleLayerLayerProcessor {
    method initDefaults_SingleLayerLayerProcessor {} {
    }
    method initFields_SingleLayerLayerProcessor {} {
        return
    }
    
    constructor {} {
        my initDefaults_SingleLayerLayerProcessor
        next [::SingleLayerLayerManager new]
        my initFields_SingleLayerLayerProcessor
    }
    
    method process {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryLayerManager
        set layerManager [my getLayerManager]
        my processAt $allBinaryLayerManager [$layerManager getLayerAt 0] 0
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.layer.SingleLayerLayerProcessor} ::SingleLayerLayerProcessor

namespace eval ::SingleLayerLayerProcessor {
}


