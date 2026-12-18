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
# package org.allbinary.logic.communication.xmlrpc

if {[info object isa class ::XmlRpcAbeClient]} {
    oo::define ::XmlRpcAbeClient superclass ::JObject
} else {
oo::class create ::XmlRpcAbeClient {
    superclass ::JObject
}
}

oo::define ::XmlRpcAbeClient {
    method initDefaults_XmlRpcAbeClient {} {
        my variable logUtil commonStrings remoteMethod clientInfo client server start maxServers isDone START_SERVER TRYING SEP CLIENT_INFO RESULT INVALID EXCEPTION_IN_CLIENT SERVER_REPORTED_ERROR UNKNOWN_ERROR TRYING_OTHER_SERVERS HOST_NOT_RESOLVED_MSG HOST_NOT_RESOLVED myRandomFactory
        set logUtil {}
        set commonStrings {}
        set remoteMethod {}
        set clientInfo {}
        set client {}
        set server 0
        set start 0
        set maxServers 0
        set isDone false
        set START_SERVER {}
        set TRYING {}
        set SEP {}
        set CLIENT_INFO {}
        set RESULT {}
        set INVALID {}
        set EXCEPTION_IN_CLIENT {}
        set SERVER_REPORTED_ERROR {}
        set UNKNOWN_ERROR {}
        set TRYING_OTHER_SERVERS {}
        set HOST_NOT_RESOLVED_MSG {}
        set HOST_NOT_RESOLVED {}
        set myRandomFactory {}
    }
    method initFields_XmlRpcAbeClient {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        my jset client [::NullXmlRpcHandler::staticGet_NULL_XML_RPC_HANDLER]
        
        
        
        
        my jset START_SERVER "Start With Server #"
        my jset TRYING "Trying Server #"
        my jset SEP [[::CommonLabels::getInstance] jget COLON_SEP]
        my jset CLIENT_INFO "Client Info: \n"
        my jset RESULT [string cat [[::CommonLabels::getInstance] jget RESULT_] [[::CommonSeps::getInstance] jget NEW_LINE]]
        my jset INVALID "License data is Invalid Trying Other Servers"
        my jset EXCEPTION_IN_CLIENT "Exception in client"
        my jset SERVER_REPORTED_ERROR "Server reported error"
        my jset UNKNOWN_ERROR "Unknown License Retrieval Failure"
        my jset TRYING_OTHER_SERVERS "IOException Trying Other Servers"
        my jset HOST_NOT_RESOLVED_MSG "Not Trying Again Since Host Unresolved"
        my jset HOST_NOT_RESOLVED "Host is unresolved"
        my jset myRandomFactory [::MyRandomFactory::getInstance]
        return
    }
    
    constructor {clientInfo remoteMethod} {
        my initDefaults_XmlRpcAbeClient
        next
        my initFields_XmlRpcAbeClient
        my jset remoteMethod $remoteMethod
        my jset clientInfo $clientInfo
        if {[expr {[$clientInfo getNumberOfLicenseServers] > 1}]} {
            my jset maxServers [jint [expr {[$clientInfo getNumberOfLicenseServers] - 2}]]
            my jset start [jint [expr {[[my jget myRandomFactory] getAbsoluteNextInt [my jget maxServers]] + 1}]]
        } elseif {[expr {[$clientInfo getNumberOfLicenseServers] == 1}]} {
            my jset maxServers 0
            my jset start 0
        }
        my jset isDone false
        my jset server [my jget start]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget START_SERVER]
        $stringBuffer appendint [my getServer]
        $stringBuffer append [my jget SEP]
        $stringBuffer append [$clientInfo getLicenseServer [my getServer]]
        [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    

    method get {anyType} {
        ::ForcedLogUtil::log [[my jget commonStrings] jget NOT_IMPLEMENTED] [self]
        return [[::NullUtil::getInstance] jget NULL_OBJECT]
    }
    

    method tryAnother {anyType} {
        if {[expr {[my getServer] < [my getMaxServers]}]} {
            my setServer [jint [expr {[my getServer] + 1}]]
        } else {
            my setServer 0
        }
        if {[expr {[expr {[my getServer] != [my getStart]}] && [expr {![my isIsDone]}]}]} {
            return [my get $anyType]
        } else {
            my setIsDone true
        }
        ::error [jexception Exception "Tried All Servers But Still Failed"]
    }
    

    method getClientInfo {} {
        return [my jget clientInfo]
    }
    

    method getClient {} {
        return [my jget client]
    }
    

    method setClient {client} {
        my jset client $client
    }
    

    method getServer {} {
        return [my jget server]
    }
    

    method setServer {server} {
        my jset server $server
    }
    

    method getStart {} {
        return [my jget start]
    }
    

    method setStart {start} {
        my jset start $start
    }
    

    method getMaxServers {} {
        return [my jget maxServers]
    }
    

    method setMaxServers {maxServers} {
        my jset maxServers $maxServers
    }
    

    method isIsDone {} {
        return [my jget isDone]
    }
    

    method setIsDone {isDone} {
        my jset isDone $isDone
    }
    

    method getRemoteMethod {} {
        return [my jget remoteMethod]
    }
}
jregisterclass {org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient} ::XmlRpcAbeClient

namespace eval ::XmlRpcAbeClient {
    variable isOnlineValue {}
    variable isOnlineSet 0
    proc staticGet_isOnline {} {
        variable isOnlineValue
        variable isOnlineSet
        if {!$isOnlineSet} {
            set isOnlineSet 1
            set isOnlineValue true
        }
        return $isOnlineValue
    }
    proc staticSet_isOnline {value} {
        variable isOnlineValue
        variable isOnlineSet
        set isOnlineSet 1
        set isOnlineValue $value
    }
}


