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

if {[info object isa class ::AcceptableResponse]} {
    oo::define ::AcceptableResponse superclass ::JObject
} else {
oo::class create ::AcceptableResponse {
    superclass ::JObject
}
}

oo::define ::AcceptableResponse {
    method initDefaults_AcceptableResponse {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_AcceptableResponse {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {candidate tagName index} {
        my initDefaults_AcceptableResponse
        next
        my initFields_AcceptableResponse
        [my jget logUtil] putF $tagName [self] [[my jget commonStrings] jget CONSTRUCTOR]
        set acceptableResponseUtil [::AcceptableResponseUtil::getInstance]
        [$acceptableResponseUtil jget candidateVector] addAt $index $candidate
        [$acceptableResponseUtil jget tagNameVector] addAt $index $tagName
    }
}
jregisterclass {org.allbinary.logic.communication.http.AcceptableResponse} ::AcceptableResponse

namespace eval ::AcceptableResponse {
}


