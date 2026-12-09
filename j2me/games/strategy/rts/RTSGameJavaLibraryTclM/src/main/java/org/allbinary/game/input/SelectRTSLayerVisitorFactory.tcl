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

if {[info object isa class ::SelectRTSLayerVisitorFactory]} {
    oo::define ::SelectRTSLayerVisitorFactory superclass ::JObject
} else {
oo::class create ::SelectRTSLayerVisitorFactory {
    superclass ::JObject
}
}

oo::define ::SelectRTSLayerVisitorFactory {
    method initDefaults_SelectRTSLayerVisitorFactory {} {
    }
    method initFields_SelectRTSLayerVisitorFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_SelectRTSLayerVisitorFactory
        next
        my initFields_SelectRTSLayerVisitorFactory
    }
    

    method create {selectedRTSLayersPlayerGameInput} {
        return [::SelectRTSLayerVisitor new]
    }
}
jregisterclass {org.allbinary.game.input.SelectRTSLayerVisitorFactory} ::SelectRTSLayerVisitorFactory {::SelectRTSLayerVisitorFactoryInterface}

namespace eval ::SelectRTSLayerVisitorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SelectRTSLayerVisitorFactory new]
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
        return [::SelectRTSLayerVisitorFactory::staticGet_instance]
    }
}


