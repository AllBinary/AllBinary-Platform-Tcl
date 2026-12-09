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

if {[info object isa class ::LayerManagerLoggingBase]} {
    oo::define ::LayerManagerLoggingBase superclass ::JObject
} else {
oo::class create ::LayerManagerLoggingBase {
    superclass ::JObject
}
}

oo::define ::LayerManagerLoggingBase {
    method initDefaults_LayerManagerLoggingBase {} {
    }
    method initFields_LayerManagerLoggingBase {} {
        return
    }

    constructor {} {
        my initDefaults_LayerManagerLoggingBase
        next
        my initFields_LayerManagerLoggingBase
    }
    

    method append {layerInterface} {
    }
    

    method appendAt {layerInterface index} {
    }
    

    method remove {layerInterface} {
    }
    

    method removeResult {layerManager layerInterface result} {
    }
    

    method clear {} {
    }
}
jregisterclass {org.allbinary.layer.LayerManagerLoggingBase} ::LayerManagerLoggingBase

namespace eval ::LayerManagerLoggingBase {
}


