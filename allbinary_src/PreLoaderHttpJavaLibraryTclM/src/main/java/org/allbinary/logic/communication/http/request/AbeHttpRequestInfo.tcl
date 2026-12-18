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

if {[info object isa class ::AbeHttpRequestInfo]} {
    oo::define ::AbeHttpRequestInfo superclass ::JObject
} else {
oo::class create ::AbeHttpRequestInfo {
    superclass ::JObject
}
}

oo::define ::AbeHttpRequestInfo {
    method initDefaults_AbeHttpRequestInfo {} {
        my variable NAME abeHttpRequestInfoData commonSeps httpUserAgent remoteAddress remoteHost remoteHostByAddr remotePort requestedFilePath
        set NAME {}
        set abeHttpRequestInfoData {}
        set commonSeps {}
        set httpUserAgent {}
        set remoteAddress {}
        set remoteHost {}
        set remoteHostByAddr {}
        set remotePort {}
        set requestedFilePath {}
    }
    method initFields_AbeHttpRequestInfo {} {
        my jset NAME "AbeHttpRequestInfo"
        my jset abeHttpRequestInfoData [::AbeHttpRequestInfoData::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_AbeHttpRequestInfo
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_AbeHttpRequestInfo_1 {*}$jctorArgs]
                next 
                my initFields_AbeHttpRequestInfo
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HttpServletRequest}]} {
                lassign $jctorArgs httpServletRequest
                lappend jctorCalls [list jctor_AbeHttpRequestInfo_2 {*}$jctorArgs]
                next 
                my initFields_AbeHttpRequestInfo
                break
            }
            ::error "No matching AbeHttpRequestInfo constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_AbeHttpRequestInfo_1 {hashMap} {
        set stringUtil [::StringUtil::getInstance]
        my jset httpUserAgent [$stringUtil getNonNull [$hashMap get [[my jget abeHttpRequestInfoData] jget HTTP_USER_AGENT]]]
        my jset remoteAddress [$stringUtil getNonNull [$hashMap get [[my jget abeHttpRequestInfoData] jget REMOTE_ADDRESS]]]
        my jset remoteHost [$stringUtil getNonNull [$hashMap get [[my jget abeHttpRequestInfoData] jget REMOTE_HOST]]]
        my jset remoteHostByAddr [$stringUtil getNonNull [$hashMap get [[my jget abeHttpRequestInfoData] jget REMOTE_HOST_BY_ADDRESS]]]
        my jset remotePort [$stringUtil getNonNull [$hashMap get [[my jget abeHttpRequestInfoData] jget REMOTE_PORT]]]
        my jset requestedFilePath [$stringUtil getNonNull [$hashMap get [[my jget abeHttpRequestInfoData] jget REQUEST_FILE_PATH]]]
    }
    
    method jctor_AbeHttpRequestInfo_2 {httpServletRequest} {
        set stringUtil [::StringUtil::getInstance]
        my jset httpUserAgent [$stringUtil jget EMPTY_STRING]
        set enumuration [$httpServletRequest getHeaderNames]
        while {[$enumuration hasMoreElements]} {
            set key [$enumuration nextElement]
            set value [$httpServletRequest getHeader $key]
            if {[expr {[jstringfind $key "user" first] >= 0}]} {
                my jset httpUserAgent [string cat [string cat [string cat "key: " $key] " value: "] $value]
            }
        }
        my jset remoteHostByAddr [$stringUtil jget EMPTY_STRING]
        my jset remoteAddress [$httpServletRequest getRemoteAddr]
        my jset remoteHost [$httpServletRequest getRemoteHost]
        my jset requestedFilePath [$httpServletRequest getServletPath]
        my jset remotePort [jstr [$httpServletRequest getRemotePort]]
    }
    

    method toHashMap {} {
        my variable abeHttpRequestInfoData
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [$abeHttpRequestInfoData jget HTTP_USER_AGENT] [my jget httpUserAgent]
        $hashMap put [$abeHttpRequestInfoData jget REMOTE_ADDRESS] [my jget remoteAddress]
        $hashMap put [$abeHttpRequestInfoData jget REMOTE_HOST] [my jget remoteHost]
        $hashMap put [$abeHttpRequestInfoData jget REMOTE_HOST_BY_ADDRESS] [my jget remoteHostByAddr]
        $hashMap put [$abeHttpRequestInfoData jget REMOTE_PORT] [my jget remotePort]
        $hashMap put [$abeHttpRequestInfoData jget REQUEST_FILE_PATH] [my jget requestedFilePath]
        return $hashMap
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        $vector add [my jget httpUserAgent]
        $vector add [my jget remoteAddress]
        $vector add [my jget remoteHost]
        $vector add [my jget remoteHostByAddr]
        $vector add [my jget remotePort]
        $vector add [my jget requestedFilePath]
        return $vector
    }
    

    method toString {} {
        my variable abeHttpRequestInfoData commonSeps
        return [jstr [[[[[[[[[[[[[[[[[[[[[[[[[[::StringMaker new] append [my jget NAME]] append [$commonSeps jget COLON_SEP]] append [$abeHttpRequestInfoData jget HTTP_USER_AGENT]] append [$commonSeps jget COLON_SEP]] append [my jget httpUserAgent]] append [$commonSeps jget SPACE]] append [$abeHttpRequestInfoData jget REMOTE_ADDRESS]] append [$commonSeps jget COLON_SEP]] append [my jget remoteAddress]] append [$commonSeps jget SPACE]] append [$abeHttpRequestInfoData jget REMOTE_HOST]] append [$commonSeps jget COLON_SEP]] append [my jget remoteHost]] append [$commonSeps jget SPACE]] append [$abeHttpRequestInfoData jget REMOTE_HOST_BY_ADDRESS]] append [$commonSeps jget COLON_SEP]] append [my jget remoteHostByAddr]] append [$commonSeps jget SPACE]] append [$abeHttpRequestInfoData jget REMOTE_PORT]] append [$commonSeps jget COLON_SEP]] append [my jget remotePort]] append [$commonSeps jget SPACE]] append [$abeHttpRequestInfoData jget REQUEST_FILE_PATH]] append [$commonSeps jget COLON_SEP]] append [my jget requestedFilePath]]]
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.AbeHttpRequestInfo} ::AbeHttpRequestInfo

namespace eval ::AbeHttpRequestInfo {
}


