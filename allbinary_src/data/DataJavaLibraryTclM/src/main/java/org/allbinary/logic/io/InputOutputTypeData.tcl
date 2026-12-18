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
# package org.allbinary.logic.io

if {[info object isa class ::InputOutputTypeData]} {
    oo::define ::InputOutputTypeData superclass ::JObject
} else {
oo::class create ::InputOutputTypeData {
    superclass ::JObject
}
}

oo::define ::InputOutputTypeData {
    method initDefaults_InputOutputTypeData {} {
        my variable NAME FILE RESPONSE DB JSP JSP_FRAGMENT PHP ASP PL DEFAULT DEFAULT_FRAGMENT
        set NAME {}
        set FILE {}
        set RESPONSE {}
        set DB {}
        set JSP {}
        set JSP_FRAGMENT {}
        set PHP {}
        set ASP {}
        set PL {}
        set DEFAULT {}
        set DEFAULT_FRAGMENT {}
    }
    method initFields_InputOutputTypeData {} {
        my jset NAME "INPUT_OUTPUT_TYPE_NAME"
        my jset FILE "INPUT_OUTPUT_TYPE_FILE"
        my jset RESPONSE "INPUT_OUTPUT_TYPE_RESPONSE"
        my jset DB "INPUT_OUTPUT_TYPE_DB"
        my jset JSP "jsp"
        my jset JSP_FRAGMENT "jspf"
        my jset PHP "php"
        my jset ASP "asp"
        my jset PL "pl"
        my jset DEFAULT [my jget JSP]
        my jset DEFAULT_FRAGMENT [my jget JSP_FRAGMENT]
        return
    }
    
    
    constructor {} {
        my initDefaults_InputOutputTypeData
        next
        my initFields_InputOutputTypeData
    }
}
jregisterclass {org.allbinary.logic.io.InputOutputTypeData} ::InputOutputTypeData

namespace eval ::InputOutputTypeData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InputOutputTypeData new]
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
        return [::InputOutputTypeData::staticGet_instance]
    }
}


