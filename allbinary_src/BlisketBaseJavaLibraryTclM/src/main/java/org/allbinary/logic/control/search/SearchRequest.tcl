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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbContext}

if {[info object isa class ::SearchRequest]} {
    oo::define ::SearchRequest superclass ::AbContext
} else {
oo::class create ::SearchRequest {
    superclass ::AbContext
}
}

oo::define ::SearchRequest {
    method initDefaults_SearchRequest {} {
        my variable xslFile pageName contentType searchParams storeFront
        set xslFile {}
        set pageName {}
        set contentType {}
        set searchParams {}
        set storeFront {}
    }
    method initFields_SearchRequest {} {
        
        
        
        
        
        return
    }
    
    constructor {storeFront searchParams xslFile contentType propertiesHashMap pageContext} {
        my initDefaults_SearchRequest
        next $propertiesHashMap $pageContext
        my jset storeFront $storeFront
        my jset searchParams $searchParams
        my jset xslFile $xslFile
        my jset pageName [my jget pageName]
        my jset contentType $contentType
    }
    

    method setStoreFront {storeFront} {
        my jset storeFront $storeFront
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
    

    method getStoreFront {} {
        return [my jget storeFront]
    }
    

    method getParams {} {
        return [my jget searchParams]
    }
    

    method getXslFile {} {
        return [my jget xslFile]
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
jregisterclass {org.allbinary.logic.control.search.SearchRequest} ::SearchRequest

namespace eval ::SearchRequest {
}


