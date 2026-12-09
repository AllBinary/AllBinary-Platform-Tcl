# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

if {[info object isa class ::SelectAdvancedRTSLayerVisitorFactory]} {
    oo::define ::SelectAdvancedRTSLayerVisitorFactory superclass ::JObject
} else {
oo::class create ::SelectAdvancedRTSLayerVisitorFactory {
    superclass ::JObject
}
}

oo::define ::SelectAdvancedRTSLayerVisitorFactory {
    method initDefaults_SelectAdvancedRTSLayerVisitorFactory {} {
    }
    method initFields_SelectAdvancedRTSLayerVisitorFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_SelectAdvancedRTSLayerVisitorFactory
        next
        my initFields_SelectAdvancedRTSLayerVisitorFactory
    }
    

    method create {selectedRTSLayersPlayerGameInput} {
        return [::SelectAdvancedRTSLayerVisitor new $selectedRTSLayersPlayerGameInput]
    }
}
jregisterclass {org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory} ::SelectAdvancedRTSLayerVisitorFactory {::SelectRTSLayerVisitorFactoryInterface}

namespace eval ::SelectAdvancedRTSLayerVisitorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SelectAdvancedRTSLayerVisitorFactory new]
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
        return [::SelectAdvancedRTSLayerVisitorFactory::staticGet_instance]
    }
}


