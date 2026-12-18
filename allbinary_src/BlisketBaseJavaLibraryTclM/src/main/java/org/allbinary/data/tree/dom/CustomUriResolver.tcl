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
# package org.allbinary.data.tree.dom

if {[info object isa class ::CustomUriResolver]} {
    oo::define ::CustomUriResolver superclass ::JObject
} else {
oo::class create ::CustomUriResolver {
    superclass ::JObject
}
}

oo::define ::CustomUriResolver {
    method initDefaults_CustomUriResolver {} {
        my variable logUtil uriResolverStrings path basicURIResolver
        set logUtil {}
        set uriResolverStrings {}
        set path {}
        set basicURIResolver {}
    }
    method initFields_CustomUriResolver {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset uriResolverStrings [::URIResolverStrings::getInstance]
        
        
        return
    }
    
    constructor {path basicURIResolver} {
        my initDefaults_CustomUriResolver
        next
        my initFields_CustomUriResolver
        my jset path $path
        my jset basicURIResolver $basicURIResolver
    }
    

    method resolve {href base} {
        my variable uriResolverStrings
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [my jget path]
            $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
            $stringBuffer append $href
            set fileAbPath [::AbFilePath new [jstr $stringBuffer]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XMLLOGGING]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [$uriResolverStrings jget ATTEMPT]
                $stringBuffer append $href
                $stringBuffer append [$uriResolverStrings jget BASE]
                $stringBuffer append $base
                $stringBuffer append [$uriResolverStrings jget NEW_PATH]
                $stringBuffer append [jstr $fileAbPath]
                $stringBuffer append [$uriResolverStrings jget NOTE]
                $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
                $stringBuffer append [$uriResolverStrings jget URL_GLOBAL]
                $stringBuffer append [$uriResolverStrings jget REQUIRED_EXTENSION]
                $stringBuffer append [[my jget basicURIResolver] getExtension]
            }
            return [::StreamSource new [[::CryptFileReader new [[::TransformInfoTemplateData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoTemplateData::getInstance] jget ENCRYPTED_EXTENSION]] getInputStream $fileAbPath]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method toString {} {
        return [my jget path]
    }
}
jregisterclass {org.allbinary.data.tree.dom.CustomUriResolver} ::CustomUriResolver {::URIResolver}

namespace eval ::CustomUriResolver {
}


