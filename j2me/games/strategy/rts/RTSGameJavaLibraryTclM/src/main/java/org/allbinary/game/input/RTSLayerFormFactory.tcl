# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input

if {[info object isa class ::RTSLayerFormFactory]} {
    oo::define ::RTSLayerFormFactory superclass ::JObject
} else {
oo::class create ::RTSLayerFormFactory {
    superclass ::JObject
}
}

oo::define ::RTSLayerFormFactory {
    method initDefaults_RTSLayerFormFactory {} {
    }
    method initFields_RTSLayerFormFactory {} {
        return
    }

    constructor {} {
        my initDefaults_RTSLayerFormFactory
        next
        my initFields_RTSLayerFormFactory
    }
    

    method getInstance {rtsLayer} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.game.input.RTSLayerFormFactory} ::RTSLayerFormFactory {::RTSLayerFormFactoryInterface}

namespace eval ::RTSLayerFormFactory {
}


