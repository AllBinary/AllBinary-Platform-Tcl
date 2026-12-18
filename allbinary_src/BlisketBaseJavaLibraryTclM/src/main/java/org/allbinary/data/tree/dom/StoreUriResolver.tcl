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

if {[info object isa class ::StoreUriResolver]} {
    oo::define ::StoreUriResolver superclass ::JObject
} else {
oo::class create ::StoreUriResolver {
    superclass ::JObject
}
}

oo::define ::StoreUriResolver {
    method initDefaults_StoreUriResolver {} {
        my variable logUtil uriResolverStrings basicURIResolver parentTransformInfoInterface
        set logUtil {}
        set uriResolverStrings {}
        set basicURIResolver {}
        set parentTransformInfoInterface {}
    }
    method initFields_StoreUriResolver {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset uriResolverStrings [::URIResolverStrings::getInstance]
        
        
        return
    }
    
    constructor {parentTransformInfoInterface basicURIResolver} {
        my initDefaults_StoreUriResolver
        next
        my initFields_StoreUriResolver
        my jset parentTransformInfoInterface $parentTransformInfoInterface
        my jset basicURIResolver $basicURIResolver
    }
    

    method resolve {href base} {
        my variable uriResolverStrings
        try {
            set stringBuffer [::StringMaker new]
            set transformInfoHttpStoreInterface [my jget parentTransformInfoInterface]
            [[[[$stringBuffer append [::URLGLOBALS::getMainPath]] append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]] append [$transformInfoHttpStoreInterface getStoreName]] append [[::AbPathData::getInstance] jget SEPARATOR]] append $href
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
                [my jget logUtil] putF [jstr $stringBuffer] [self] [$uriResolverStrings jget RESOLVE]
            }
            return [::StreamSource new [[::CryptFileReader new [[::TransformInfoTemplateData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoTemplateData::getInstance] jget ENCRYPTED_EXTENSION]] getInputStream $fileAbPath]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method toString {} {
        try {
            return [string cat [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]] "\{Store Name if Any\}/\{import url\}"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return "StoreUriResolver - Does not work without webapp path should be changed"
        }
    }
}
jregisterclass {org.allbinary.data.tree.dom.StoreUriResolver} ::StoreUriResolver {::URIResolver}

namespace eval ::StoreUriResolver {
}


