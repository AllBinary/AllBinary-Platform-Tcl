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
# package org.allbinary.logic.system.security.licensing.registration
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::XmlRpcAbeClient}

if {[info object isa class ::XmlRpcRemoteLicenseRegistrationClient]} {
    oo::define ::XmlRpcRemoteLicenseRegistrationClient superclass ::XmlRpcAbeClient
} else {
oo::class create ::XmlRpcRemoteLicenseRegistrationClient {
    superclass ::XmlRpcAbeClient
}
}

oo::define ::XmlRpcRemoteLicenseRegistrationClient {
    method initDefaults_XmlRpcRemoteLicenseRegistrationClient {} {
        my variable logUtil PAGE
        set logUtil {}
        set PAGE {}
    }
    method initFields_XmlRpcRemoteLicenseRegistrationClient {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset PAGE "licenseregistrationserverssl.php"
        return
    }
    
    constructor {clientInfo} {
        my initDefaults_XmlRpcRemoteLicenseRegistrationClient
        next $clientInfo "LicenseRegistrationServer.process"
        my initFields_XmlRpcRemoteLicenseRegistrationClient
        my setServer 0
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
            set serverUrl [[my getClientInfo] getLicenseServer [my getServer]]
            set index [jstringfind $serverUrl "/" last]
            set serverUrl [string cat [jsubstring $serverUrl 0 [jint [expr {$index + 1}]]] [my jget PAGE]]
            set xmlRpcClient [::XmlRpcClient new $serverUrl]
            my setClient $xmlRpcClient
            $xmlRpcClient setBasicAuthentication [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING]
            set hashtable $anyType
            $logUtil putF [string cat [jstr [my jget CLIENT_INFO]] [jstr $hashtable]] [self] [[my jget commonStrings] jget GET]
            $param add $hashtable
            set result [$xmlRpcClient executeWithCrypt [my getRemoteMethod] $param $cryptInterface]
            $logUtil putF [string cat [jstr [my jget RESULT]] [jstr $result]] [self] [[my jget commonStrings] jget GET]
            ::XmlRpcAbeClient::staticSet_isOnline true
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil putF [string cat [jstr [my jget TRYING_OTHER_SERVERS]] [[::ExceptionUtil::getInstance] getStackTrace $e]] [self] [[my jget commonStrings] jget GET]
            if {[expr {![[$e getMessage] startsWith [my jget HOST_NOT_RESOLVED]]}]} {
                return [my tryAnother $anyType]
            } else {
                ::error [jexception Exception [my jget HOST_NOT_RESOLVED_MSG]]
            }
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient} ::XmlRpcRemoteLicenseRegistrationClient

namespace eval ::XmlRpcRemoteLicenseRegistrationClient {
}


