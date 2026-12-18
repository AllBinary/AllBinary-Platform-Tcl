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
# package org.allbinary.game.score.remote
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::XmlRpcAbeClient}

if {[info object isa class ::XmlRpcRemoteHighScoresClient]} {
    oo::define ::XmlRpcRemoteHighScoresClient superclass ::XmlRpcAbeClient
} else {
oo::class create ::XmlRpcRemoteHighScoresClient {
    superclass ::XmlRpcAbeClient
}
}

oo::define ::XmlRpcRemoteHighScoresClient {
    method initDefaults_XmlRpcRemoteHighScoresClient {} {
        my variable logUtil page
        set logUtil {}
        set page {}
    }
    method initFields_XmlRpcRemoteHighScoresClient {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {clientInfo page remoteMethod} {
        my initDefaults_XmlRpcRemoteHighScoresClient
        next $clientInfo $remoteMethod
        my initFields_XmlRpcRemoteHighScoresClient
        my jset page $page
        my setServer 0
    }
    
    method get {args} {
        if {[llength $args] == 2} {
            lassign $args anyType cryptInterface
        my variable logUtil
        try {
            set param [::BasicArrayListD new]
            set serverUrl [[my getClientInfo] getLicenseServer [my getServer]]
            set index [jstringfind $serverUrl [jchar [scan "/" %c]] last]
            set serverUrl [string cat [jsubstring $serverUrl 0 [jint [expr {$index + 1}]]] [my jget page]]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [my jget TRYING]
            $stringBuffer appendint [my getServer]
            $stringBuffer append [my jget SEP]
            $stringBuffer append $serverUrl
            $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget GET]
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
            $logUtil put [string cat [jstr [my jget TRYING_OTHER_SERVERS]] [[::ExceptionUtil::getInstance] getStackTrace $e]] [self] [[my jget commonStrings] jget GET] $e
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
jregisterclass {org.allbinary.game.score.remote.XmlRpcRemoteHighScoresClient} ::XmlRpcRemoteHighScoresClient

namespace eval ::XmlRpcRemoteHighScoresClient {
}


