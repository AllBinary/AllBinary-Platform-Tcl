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
# package org.allbinary.logic.communication.http

if {[info object isa class ::HttpData]} {
    oo::define ::HttpData superclass ::JObject
} else {
oo::class create ::HttpData {
    superclass ::JObject
}
}

oo::define ::HttpData {
    method initDefaults_HttpData {} {
        my variable EQUALS PARAM_SEP URL_PARAM_SEP URL_LABEL
        set EQUALS {}
        set PARAM_SEP {}
        set URL_PARAM_SEP {}
        set URL_LABEL {}
    }
    method initFields_HttpData {} {
        
        
        
        my jset URL_LABEL "Url: "
        return
    }
    
    
    constructor {} {
        my initDefaults_HttpData
        next
        my initFields_HttpData
        set commonSeps [::CommonSeps::getInstance]
        my jset EQUALS [$commonSeps jget EQUALS]
        my jset PARAM_SEP [$commonSeps jget AMPERSAND]
        my jset URL_PARAM_SEP [$commonSeps jget QUESTION]
    }
}
jregisterclass {org.allbinary.logic.communication.http.HttpData} ::HttpData

namespace eval ::HttpData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HttpData new]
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
        return [::HttpData::staticGet_instance]
    }
}


