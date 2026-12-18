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
# package org.allbinary.logic.control.workflow

#extends ValidationComponentInterface, ValidationInterface, ComponentInterface, DomNodeInterface, DataMappingInterface
if {[info object isa class ::StoreWorkFlowInterface]} {
    oo::define ::StoreWorkFlowInterface superclass ::JObject
} else {
oo::class create ::StoreWorkFlowInterface {
    superclass ::JObject
}
}

oo::define ::StoreWorkFlowInterface {
    method initDefaults_StoreWorkFlowInterface {} {
    }
    method initFields_StoreWorkFlowInterface {} {
        return
    }
    

    method getStoreName {} {
        ::error [jexception AbstractMethodError getStoreName]
    }
}
jregisterclass {org.allbinary.logic.control.workflow.StoreWorkFlowInterface} ::StoreWorkFlowInterface {::WorkFlowInterface}

namespace eval ::StoreWorkFlowInterface {
}


