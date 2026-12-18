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
# package org.allbinary.business.quoterequest

if {[info object isa class ::QuoteRequestData]} {
    oo::define ::QuoteRequestData superclass ::JObject
} else {
oo::class create ::QuoteRequestData {
    superclass ::JObject
}
}

oo::define ::QuoteRequestData {
    method initDefaults_QuoteRequestData {} {
        my variable ID PROJECT_INFO CUSTOMER_COMMENTS BUDGET TIMEFRAME COMMENTS
        set ID {}
        set PROJECT_INFO {}
        set CUSTOMER_COMMENTS {}
        set BUDGET {}
        set TIMEFRAME {}
        set COMMENTS {}
    }
    method initFields_QuoteRequestData {} {
        my jset ID "QUOTEREQUEST_ID"
        my jset PROJECT_INFO "QUOTEREQUEST_PROJECT_INFO"
        my jset CUSTOMER_COMMENTS "QUOTEREQUEST_CUSTOMER_COMMENTS"
        my jset BUDGET "QUOTEREQUEST_BUDGET"
        my jset TIMEFRAME "QUOTEREQUEST_TIMEFRAME"
        my jset COMMENTS "QUOTEREQUEST_COMMENTS"
        return
    }
    
    
    constructor {} {
        my initDefaults_QuoteRequestData
        next
        my initFields_QuoteRequestData
    }
}
jregisterclass {org.allbinary.business.quoterequest.QuoteRequestData} ::QuoteRequestData

namespace eval ::QuoteRequestData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::QuoteRequestData new]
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
        return [::QuoteRequestData::staticGet_instance]
    }
}


