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

if {[info object isa class ::WorkFlowData]} {
    oo::define ::WorkFlowData superclass ::JObject
} else {
oo::class create ::WorkFlowData {
    superclass ::JObject
}
}

oo::define ::WorkFlowData {
    method initDefaults_WorkFlowData {} {
        my variable WORKFLOWS WORKFLOW NAME DATA
        set WORKFLOWS {}
        set WORKFLOW {}
        set NAME {}
        set DATA {}
    }
    method initFields_WorkFlowData {} {
        my jset WORKFLOWS "WORKFLOWS"
        my jset WORKFLOW "WORKFLOW"
        my jset NAME "WORKFLOW_NAME"
        my jset DATA "WORKFLOW_DATA"
        return
    }
    
    
    constructor {} {
        my initDefaults_WorkFlowData
        next
        my initFields_WorkFlowData
    }
}
jregisterclass {org.allbinary.logic.control.workflow.WorkFlowData} ::WorkFlowData

namespace eval ::WorkFlowData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WorkFlowData new]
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
        return [::WorkFlowData::staticGet_instance]
    }
}


