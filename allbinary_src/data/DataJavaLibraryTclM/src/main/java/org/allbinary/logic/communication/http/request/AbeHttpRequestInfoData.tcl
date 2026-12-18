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
# package org.allbinary.logic.communication.http.request

if {[info object isa class ::AbeHttpRequestInfoData]} {
    oo::define ::AbeHttpRequestInfoData superclass ::JObject
} else {
oo::class create ::AbeHttpRequestInfoData {
    superclass ::JObject
}
}

oo::define ::AbeHttpRequestInfoData {
    method initDefaults_AbeHttpRequestInfoData {} {
        my variable HTTP_USER_AGENT REMOTE_ADDRESS REMOTE_HOST REMOTE_HOST_BY_ADDRESS REMOTE_PORT REQUEST_FILE_PATH
        set HTTP_USER_AGENT {}
        set REMOTE_ADDRESS {}
        set REMOTE_HOST {}
        set REMOTE_HOST_BY_ADDRESS {}
        set REMOTE_PORT {}
        set REQUEST_FILE_PATH {}
    }
    method initFields_AbeHttpRequestInfoData {} {
        my jset HTTP_USER_AGENT "HTTP_USER_AGENT"
        my jset REMOTE_ADDRESS "REMOTE_ADDRESS"
        my jset REMOTE_HOST "REMOTE_HOST"
        my jset REMOTE_HOST_BY_ADDRESS "REMOTE_HOST_BY_ADDRESS"
        my jset REMOTE_PORT "REMOTE_PORT"
        my jset REQUEST_FILE_PATH "REQUEST_FILE_PATH"
        return
    }
    
    
    constructor {} {
        my initDefaults_AbeHttpRequestInfoData
        next
        my initFields_AbeHttpRequestInfoData
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData} ::AbeHttpRequestInfoData

namespace eval ::AbeHttpRequestInfoData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbeHttpRequestInfoData new]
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
        return [::AbeHttpRequestInfoData::staticGet_instance]
    }
}


