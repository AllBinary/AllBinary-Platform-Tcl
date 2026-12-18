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
# package org.allbinary.logic.system.security.licensing.client
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::XmlRpcAbeClient}

if {[info object isa class ::XmlRpcAbeLicenseRetrievalClient]} {
    oo::define ::XmlRpcAbeLicenseRetrievalClient superclass ::XmlRpcAbeClient
} else {
oo::class create ::XmlRpcAbeLicenseRetrievalClient {
    superclass ::XmlRpcAbeClient
}
}

oo::define ::XmlRpcAbeLicenseRetrievalClient {
    method initDefaults_XmlRpcAbeLicenseRetrievalClient {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_XmlRpcAbeLicenseRetrievalClient {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {clientInfo} {
        my initDefaults_XmlRpcAbeLicenseRetrievalClient
        next $clientInfo "LicServ.getLicense"
        my initFields_XmlRpcAbeLicenseRetrievalClient
    }
    
    method get {args} {
        if {[llength $args] == 2} {
            lassign $args anyType cryptInterface
        my variable logUtil
        try {
            set server [[my getClientInfo] getLicenseServer [my getServer]]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [my jget TRYING]
            $stringBuffer appendint [my getServer]
            $stringBuffer append [my jget SEP]
            $stringBuffer append $server
            $logUtil putF [string cat [[::CommonLabels::getInstance] jget START_LABEL] [jstr $stringBuffer]] [self] [[my jget commonStrings] jget GET]
            set param [::BasicArrayListD new]
            set xmlRpcClient [::XmlRpcClient new $server]
            my setClient $xmlRpcClient
            $xmlRpcClient setBasicAuthentication [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING]
            set hashtable [[my getClientInfo] toHashtable]
            $logUtil putF [string cat [jstr [my jget CLIENT_INFO]] [jstr $hashtable]] [self] [[my jget commonStrings] jget GET]
            $param add $hashtable
            set result [$xmlRpcClient executeWithCrypt [my getRemoteMethod] $param $cryptInterface]
            $logUtil putF [string cat [jstr [my jget RESULT]] [jstr $result]] [self] [[my jget commonStrings] jget GET]
            set resultHashtable $result
            if {[expr {![::AbeClientLicense::hasRequiredKeys $resultHashtable]}]} {
                $logUtil putF [my jget INVALID] [self] [[my jget commonStrings] jget GET]
                return [my tryAnother $anyType]
            }
            set abeLicenseInterface [::AbeClientLicense new $resultHashtable]
            $logUtil putF [string cat [[my jget commonStrings] jget END] [jstr $stringBuffer]] [self] [[my jget commonStrings] jget GET]
            ::XmlRpcAbeClient::staticSet_isOnline true
            return $abeLicenseInterface
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [my jget EXCEPTION_IN_CLIENT] [self] [[my jget commonStrings] jget GET] $e
            $logUtil putF [string cat [jstr [my jget TRYING_OTHER_SERVERS]] [[::ExceptionUtil::getInstance] getStackTrace $e]] [self] [[my jget commonStrings] jget GET]
            if {[expr {![[$e getMessage] startsWith [my jget HOST_NOT_RESOLVED]]}]} {
                return [my tryAnother $anyType]
            } else {
                ::XmlRpcAbeClient::staticSet_isOnline false
                ::error [jexception Exception [my jget HOST_NOT_RESOLVED_MSG]]
            }
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient} ::XmlRpcAbeLicenseRetrievalClient

namespace eval ::XmlRpcAbeLicenseRetrievalClient {
}


