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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerManager}

if {[info object isa class ::SingleLayerLayerManager]} {
    oo::define ::SingleLayerLayerManager superclass ::LayerManager
} else {
oo::class create ::SingleLayerLayerManager {
    superclass ::LayerManager
}
}

oo::define ::SingleLayerLayerManager {
    method initDefaults_SingleLayerLayerManager {} {
    }
    method initFields_SingleLayerLayerManager {} {
        return
    }
    
    constructor {} {
        my initDefaults_SingleLayerLayerManager
        next [::LayerManagerNoDebug::getInstance]
        my initFields_SingleLayerLayerManager
    }
}
jregisterclass {org.allbinary.layer.SingleLayerLayerManager} ::SingleLayerLayerManager

namespace eval ::SingleLayerLayerManager {
}


