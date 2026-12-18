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
# package org.allbinary.logic.control.search

if {[info object isa class ::TableSearchRequest]} {
    oo::define ::TableSearchRequest superclass ::JObject
} else {
oo::class create ::TableSearchRequest {
    superclass ::JObject
}
}

oo::define ::TableSearchRequest {
    method initDefaults_TableSearchRequest {} {
        my variable xslFile pageName contentType keywords searchParams
        set xslFile {}
        set pageName {}
        set contentType {}
        set keywords {}
        set searchParams {}
    }
    method initFields_TableSearchRequest {} {
        
        
        
        
        
        return
    }
    
    constructor {keywords searchParams xslFile contentType} {
        my initDefaults_TableSearchRequest
        next
        my jset keywords $keywords
        my jset searchParams $searchParams
        my jset xslFile $xslFile
        my jset pageName [my jget pageName]
        my jset contentType $contentType
    }
    

    method setKeywords {value} {
        my jset keywords $value
    }
    

    method setParams {searchParams} {
        my jset searchParams $searchParams
    }
    

    method setXslFile {value} {
        my jset xslFile $value
    }
    

    method setFileBaseName {value} {
        my jset pageName $value
    }
    

    method setContentType {value} {
        my jset contentType $value
    }
    

    method getKeywords {} {
        return [my jget keywords]
    }
    

    method getParams {} {
        return [my jget searchParams]
    }
    

    method getXslFile {} {
        set path [string cat [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]] [my jget xslFile]]
        return $path
    }
    

    method getFileBaseName {} {
        return [my jget pageName]
    }
    

    method getContentType {} {
        return [my jget contentType]
    }
    

    method getFileBaseNameNode {document} {
        return [::ModDomHelper::createNameValueNodes $document [::SearchData::staticGet_FILENAME] [my getFileBaseName]]
    }
}
jregisterclass {org.allbinary.logic.control.search.TableSearchRequest} ::TableSearchRequest

namespace eval ::TableSearchRequest {
}


