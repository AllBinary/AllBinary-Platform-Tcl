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

if {[info object isa class ::LayerInterfaceFactory]} {
    oo::define ::LayerInterfaceFactory superclass ::JObject
} else {
oo::class create ::LayerInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::LayerInterfaceFactory {
    method initDefaults_LayerInterfaceFactory {} {
        my variable logUtil list HASHTABLE_LABEL
        set logUtil {}
        set list {}
        set HASHTABLE_LABEL {}
    }
    method initFields_LayerInterfaceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset list [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        my jset HASHTABLE_LABEL "Hashtable: "
        return
    }

    constructor {} {
        my initDefaults_LayerInterfaceFactory
        next
        my initFields_LayerInterfaceFactory
    }
    
    

    method init {} {
        my jset list [::BasicArrayListD new]
    }
    

    method getNexInstance {hashtable x y z} {
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [my jget HASHTABLE_LABEL]] append [[::StringUtil::getInstance] toString1 $hashtable]]] [self] [$commonStrings jget GET_INSTANCE]
        set typeInteger [$hashtable get [::Layer::staticGet_ID]]
        set layerInterfaceFactoryInterface [[[my jget list] jget objectArray] get [jint [expr {[junbox $typeInteger intValue] - 1}]]]
        return [$layerInterfaceFactoryInterface getNextInstance $hashtable $x $y $z]
    }
    

    method add {layerInterfaceFactoryInterface} {
        [my jget list] add $layerInterfaceFactoryInterface
    }
}
jregisterclass {org.allbinary.layer.LayerInterfaceFactory} ::LayerInterfaceFactory

namespace eval ::LayerInterfaceFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::LayerInterfaceFactory new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::LayerInterfaceFactory::staticGet_SINGLETON]
    }
}


