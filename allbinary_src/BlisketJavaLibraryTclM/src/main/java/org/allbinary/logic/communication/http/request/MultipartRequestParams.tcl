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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RequestParams}

if {[info object isa class ::MultipartRequestParams]} {
    oo::define ::MultipartRequestParams superclass ::RequestParams
} else {
oo::class create ::MultipartRequestParams {
    superclass ::RequestParams
}
}

oo::define ::MultipartRequestParams {
    method initDefaults_MultipartRequestParams {} {
        my variable logUtil special
        set logUtil {}
        set special false
    }
    method initFields_MultipartRequestParams {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset special false
        return
    }
    
    constructor {args} {
        my initDefaults_MultipartRequestParams
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HttpServletRequest}]} {
                lassign $jctorArgs request
                lappend jctorCalls [list jctor_MultipartRequestParams_1 {*}$jctorArgs]
                next 
                my initFields_MultipartRequestParams
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {PageContext}]} {
                lassign $jctorArgs pageContext
                lappend jctorCalls [list jctor_MultipartRequestParams_2 {*}$jctorArgs]
                next 
                my initFields_MultipartRequestParams
                break
            }
            ::error "No matching MultipartRequestParams constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_MultipartRequestParams_1 {request} {
        
        my processMultipartRequest $request
    }
    
    method jctor_MultipartRequestParams_2 {pageContext} {
        
        my processMultipartRequest [$pageContext getRequest]
    }
    
    method setSpecial {args} {
        if {[llength $args] == 0} {
        my jset special true
            return
        }
        return [next {*}$args]
    }
    

    method processMultipartRequest {request} {
        my variable logUtil
        try {
            set specialRequest [[::StdUtil::getInstance] createHashMap]
            set multipartRequestList [[::AbFileUploadFactory::getInstance] getFileItemStreamList $request]
            if {[expr {$multipartRequestList ne {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF [string cat "FileItem List Size: " [jstr [$multipartRequestList size]]] [self] "processMultipartRequest()"
                }
                set fileItemArray [$multipartRequestList toArray]
                set size [$fileItemArray length]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set fileItem [$fileItemArray get $index]
                    set name [$fileItem getName]
                    if {[[::StringValidationUtil::getInstance] isEmpty $name]} {
                        $specialRequest put [$fileItem getFieldName] [$fileItem getString]
                    } else {
                        $specialRequest put [$fileItem getFieldName] $fileItem
                    }
                }
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF [string cat "Special Request Data: " [jstr $specialRequest]] [self] "processMultipartRequest()"
                }
                my setSpecial
                my setMap $specialRequest
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                $logUtil putF "Using Normal RequestParams" [self] "processMultipartRequest()"
            }
            my [jsupermethod [self class] setMap] [$request getParameterMap]
        }
    }
    

    method toHashMap {} {
        if {[my jget special]} {
            return [my getMap]
        } else {
            return [my [jsupermethod [self class] toHashMap]]
        }
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.MultipartRequestParams} ::MultipartRequestParams

namespace eval ::MultipartRequestParams {
}


