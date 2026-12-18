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

if {[info object isa class ::BasicLayerProcessor]} {
    oo::define ::BasicLayerProcessor superclass ::JObject
} else {
oo::class create ::BasicLayerProcessor {
    superclass ::JObject
}
}

oo::define ::BasicLayerProcessor {
    method initDefaults_BasicLayerProcessor {} {
        my variable logUtil list
        set logUtil {}
        set list {}
    }
    method initFields_BasicLayerProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset list [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_BasicLayerProcessor
        next
        my initFields_BasicLayerProcessor
    }
    

    method add {layerInterface} {
        my variable list
        if {[expr {![$list contains $layerInterface]}]} {
            $list add $layerInterface
        }
    }
    

    method process {allBinaryLayerManager} {
        ::error [jexception Exception [[::CommonStrings::getInstance] jget NOT_IMPLEMENTED]]
    }
    

    method getList {} {
        return [my jget list]
    }
}
jregisterclass {org.allbinary.layer.BasicLayerProcessor} ::BasicLayerProcessor

namespace eval ::BasicLayerProcessor {
    variable NULL_LAYER_PROCESSORValue {}
    variable NULL_LAYER_PROCESSORSet 0
    proc staticGet_NULL_LAYER_PROCESSOR {} {
        variable NULL_LAYER_PROCESSORValue
        variable NULL_LAYER_PROCESSORSet
        if {!$NULL_LAYER_PROCESSORSet} {
            set NULL_LAYER_PROCESSORSet 1
            set NULL_LAYER_PROCESSORValue [::BasicLayerProcessor new]
        }
        return $NULL_LAYER_PROCESSORValue
    }
    proc staticSet_NULL_LAYER_PROCESSOR {value} {
        variable NULL_LAYER_PROCESSORValue
        variable NULL_LAYER_PROCESSORSet
        set NULL_LAYER_PROCESSORSet 1
        set NULL_LAYER_PROCESSORValue $value
    }
}


