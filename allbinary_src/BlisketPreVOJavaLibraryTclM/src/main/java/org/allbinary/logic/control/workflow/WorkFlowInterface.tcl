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
if {[info object isa class ::WorkFlowInterface]} {
    oo::define ::WorkFlowInterface superclass ::JObject
} else {
oo::class create ::WorkFlowInterface {
    superclass ::JObject
}
}

oo::define ::WorkFlowInterface {
    method initDefaults_WorkFlowInterface {} {
    }
    method initFields_WorkFlowInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method process {} {
        ::error [jexception AbstractMethodError process]
    }
}
jregisterclass {org.allbinary.logic.control.workflow.WorkFlowInterface} ::WorkFlowInterface

namespace eval ::WorkFlowInterface {
}


