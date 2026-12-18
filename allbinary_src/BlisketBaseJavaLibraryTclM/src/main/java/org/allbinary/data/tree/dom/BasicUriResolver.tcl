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

if {[info object isa class ::BasicUriResolver]} {
    oo::define ::BasicUriResolver superclass ::JObject
} else {
oo::class create ::BasicUriResolver {
    superclass ::JObject
}
}

oo::define ::BasicUriResolver {
    method initDefaults_BasicUriResolver {} {
        my variable logUtil uriResolverStrings extension
        set logUtil {}
        set uriResolverStrings {}
        set extension {}
    }
    method initFields_BasicUriResolver {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset uriResolverStrings [::URIResolverStrings::getInstance]
        
        return
    }
    
    constructor {extension} {
        my initDefaults_BasicUriResolver
        next
        my initFields_BasicUriResolver
        my jset extension $extension
    }
    

    method getExtension {} {
        return [my jget extension]
    }
    

    method resolve {href base} {
        my variable uriResolverStrings
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getMainPath]
            $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
            $stringBuffer append $href
            set abPath [::AbFilePath new [jstr $stringBuffer]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XMLLOGGING]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [$uriResolverStrings jget ATTEMPT]
                $stringBuffer append $href
                $stringBuffer append [$uriResolverStrings jget BASE]
                $stringBuffer append $base
                $stringBuffer append [$uriResolverStrings jget NEW_PATH]
                $stringBuffer append [jstr $abPath]
                $stringBuffer append [$uriResolverStrings jget NOTE]
                $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
                $stringBuffer append [$uriResolverStrings jget URL_GLOBAL]
                $stringBuffer append [$uriResolverStrings jget REQUIRED_EXTENSION]
                $stringBuffer append [my jget extension]
                [my jget logUtil] putF [jstr $stringBuffer] [self] [$uriResolverStrings jget RESOLVE]
            }
            return [::StreamSource new [[::CryptFileReader new [[::TransformInfoTemplateData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoTemplateData::getInstance] jget ENCRYPTED_EXTENSION]] getInputStream $abPath]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method toString {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getMainPath]
            $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
            $stringBuffer append [[my jget uriResolverStrings] jget IMPORT_URL]
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return "BasicUriResolver - Does not work without webapp path should be changed"
        }
    }
}
jregisterclass {org.allbinary.data.tree.dom.BasicUriResolver} ::BasicUriResolver {::URIResolver}

namespace eval ::BasicUriResolver {
}


