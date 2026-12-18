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

#Note: if request is destroyed or messed up this will not work. Use fileRequestParams
if {[info object isa class ::RequestParams]} {
    oo::define ::RequestParams superclass ::JObject
} else {
oo::class create ::RequestParams {
    superclass ::JObject
}
}

oo::define ::RequestParams {
    method initDefaults_RequestParams {} {
        my variable logUtil commonStrings map KEY VALUE
        set logUtil {}
        set commonStrings {}
        set map {}
        set KEY {}
        set VALUE {}
    }
    method initFields_RequestParams {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        my jset KEY "Key: "
        my jset VALUE " Value: "
        return
    }
    
    constructor {args} {
        my initDefaults_RequestParams
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_RequestParams_1 {*}$jctorArgs]
                next 
                my initFields_RequestParams
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HttpServletRequest}]} {
                lassign $jctorArgs request
                lappend jctorCalls [list jctor_RequestParams_2 {*}$jctorArgs]
                next 
                my initFields_RequestParams
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {PageContext}]} {
                lassign $jctorArgs pageContext
                lappend jctorCalls [list jctor_RequestParams_3 {*}$jctorArgs]
                next 
                my initFields_RequestParams
                break
            }
            ::error "No matching RequestParams constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_RequestParams_1 {} {
        [my jget logUtil] putF "New RequestParams Size: 0" [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    
    method jctor_RequestParams_2 {request} {
        my jset map [$request getParameterMap]
        [my jget logUtil] putF [string cat "RequestParams Size: " [jstr [[[my getMap] keySet] size]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    
    method jctor_RequestParams_3 {pageContext} {
        my jset map [[$pageContext getRequest] getParameterMap]
        [my jget logUtil] putF [string cat "Request Params Size: " [jstr [[[my getMap] keySet] size]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    

    method setMap {map} {
        my jset map $map
    }
    

    method getMap {} {
        return [my jget map]
    }
    

    method toXmlNode {document} {
        my variable logUtil map
        try {
            set node [$document createElement [::RequestData::staticGet_REQUEST]]
            set stringBuffer [::StringMaker new]
            set keys [$map keySet]
            set keyArray [$keys toArray]
            set size [$keyArray length]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set key [$keyArray get $i]
                set values [$map get $key]
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [my jget KEY]
                $stringBuffer append $key
                $stringBuffer append [my jget VALUE]
                $stringBuffer append [$values get 0]
                $logUtil putF [jstr $stringBuffer] [self] "toXmlNode(document)"
                $node appendChild [::ModDomHelper::createNameValueNodes $document [::RequestData::staticGet_PARAMETER] [jstringfrom $key] [jstringfrom [$values get 0]]]
            }
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "toXmlNode(document)" $e
            return {}
        }
    }
    

    method toHashMap {} {
        my variable map
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set keys [$map keySet]
        set keyArray [$keys toArray]
        set size [$keyArray length]
        set stringBuffer [::StringMaker new]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set key [$keyArray get $i]
            set values [$map get $key]
            $hashMap put [jstringfrom $key] [jstringfrom [$values get 0]]
        }
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append "RequestParams: "
        $stringBuffer append [jstr $map]
        $stringBuffer append "\ntoHashMap: "
        $stringBuffer append [jstr $hashMap]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "toHashMap()"
        return $hashMap
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.RequestParams} ::RequestParams

namespace eval ::RequestParams {
}


