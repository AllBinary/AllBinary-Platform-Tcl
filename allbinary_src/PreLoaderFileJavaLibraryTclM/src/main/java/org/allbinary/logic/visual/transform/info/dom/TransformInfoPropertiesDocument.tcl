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
# package org.allbinary.logic.visual.transform.info.dom

if {[info object isa class ::TransformInfoPropertiesDocument]} {
    oo::define ::TransformInfoPropertiesDocument superclass ::JObject
} else {
oo::class create ::TransformInfoPropertiesDocument {
    superclass ::JObject
}
}

oo::define ::TransformInfoPropertiesDocument {
    method initDefaults_TransformInfoPropertiesDocument {} {
        my variable logUtil document
        set logUtil {}
        set document {}
    }
    method initFields_TransformInfoPropertiesDocument {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {filePath} {
        my initDefaults_TransformInfoPropertiesDocument
        next
        my initFields_TransformInfoPropertiesDocument
        set xmlFile [::AbFile::createAbFile $filePath]
        my jset document [::DomDocumentFileHelper::createDocument $xmlFile]
    }
    

    method toTransformInfoPropertiesHashMap {} {
        my variable logUtil
        try {
            set transformInfoPropertiesHashMap [[::StdUtil::getInstance] createHashMap]
            set transformInfosNode [[[my jget document] getElementsByTagName [[::TransformInfosData::getInstance] jget NAME]] item 0]
            set transformInfosChildNodeList [$transformInfosNode getChildNodes]
            set transformInfoNodeVector [::DomSearchHelper::getAllNodes [[::TransformInfoData::getInstance] jget NAME] $transformInfosChildNodeList]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Size: " [jstr [$transformInfoNodeVector size]]] [self] "toTransformInfoPropertiesHashMap()"
            }
            set size [$transformInfoNodeVector size]
            set node {}
            set transformInfoProperties {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set node [$transformInfoNodeVector get $index]
                set transformInfoProperties [[::TransformInfoPropertiesFactory::getInstance] getInstance $node]
                $transformInfoPropertiesHashMap put [$transformInfoProperties getName] $transformInfoProperties
            }
            return $transformInfoPropertiesHashMap
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] "toTransformInfoPropertiesHashMap()" $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument} ::TransformInfoPropertiesDocument

namespace eval ::TransformInfoPropertiesDocument {
}


