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
# package org.allbinary.logic.communication.log
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::XmlRpcAbeClient}

if {[info object isa class ::XmlRpcRemoteLogClient]} {
    oo::define ::XmlRpcRemoteLogClient superclass ::XmlRpcAbeClient
} else {
oo::class create ::XmlRpcRemoteLogClient {
    superclass ::XmlRpcAbeClient
}
}

oo::define ::XmlRpcRemoteLogClient {
    method initDefaults_XmlRpcRemoteLogClient {} {
        my variable noCrypt
        set noCrypt {}
    }
    method initFields_XmlRpcRemoteLogClient {} {
        my jset noCrypt [::NoCrypt new]
        return
    }
    
    constructor {clientInfo} {
        my initDefaults_XmlRpcRemoteLogClient
        next $clientInfo "SSLLogServ.logUtil"
        my initFields_XmlRpcRemoteLogClient
    }
    

    method get {anyType} {
        try {
            set param [::BasicArrayListD new]
            set serverUrl [[my getClientInfo] getLicenseServer [my getServer]]
            set index [jstringfind $serverUrl "/" last]
            set serverUrl [string cat [jsubstring $serverUrl 0 [jint [expr {$index + 1}]]] "logservssl.php"]
            set xmlRpcClient [::XmlRpcClient new $serverUrl]
            my setClient $xmlRpcClient
            $xmlRpcClient setBasicAuthentication [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING]
            set hashtable $anyType
            $param add $hashtable
            set result [$xmlRpcClient executeWithCrypt [my getRemoteMethod] $param [my jget noCrypt]]
            puts [jstr [string cat [string cat [[::CommonLabels::getInstance] jget RESULT_] [[::CommonSeps::getInstance] jget NEW_LINE]] [jstr $result]]]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            puts [jstr "IOException Trying Other Servers"]
            if {[expr {![[$e getMessage] startsWith [my jget HOST_NOT_RESOLVED]]}]} {
                return [my tryAnother $anyType]
            } else {
                ::error [jexception Exception [my jget HOST_NOT_RESOLVED_MSG]]
            }
        }
    }
}
jregisterclass {org.allbinary.logic.communication.log.XmlRpcRemoteLogClient} ::XmlRpcRemoteLogClient

namespace eval ::XmlRpcRemoteLogClient {
}


