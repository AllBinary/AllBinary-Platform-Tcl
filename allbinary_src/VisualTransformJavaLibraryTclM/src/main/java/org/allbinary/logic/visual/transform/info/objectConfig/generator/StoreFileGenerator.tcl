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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoObjectConfigGenerator}

if {[info object isa class ::StoreFileGenerator]} {
    oo::define ::StoreFileGenerator superclass ::TransformInfoObjectConfigGenerator
} else {
oo::class create ::StoreFileGenerator {
    superclass ::TransformInfoObjectConfigGenerator
}
}

oo::define ::StoreFileGenerator {
    method initDefaults_StoreFileGenerator {} {
        my variable logUtil commonStrings output fileAbPath file
        set logUtil {}
        set commonStrings {}
        set output {}
        set fileAbPath {}
        set file {}
    }
    method initFields_StoreFileGenerator {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_StoreFileGenerator
        next
        my initFields_StoreFileGenerator
        set httpTransformInfoInterface $transformInfoInterface
        set weblisketSession [::WeblisketSession new [$httpTransformInfoInterface getPropertiesHashMap] [$httpTransformInfoInterface getPageContext]]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getWebappPath]
        $stringBuffer append [$weblisketSession getStoreName]
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        set abPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        set fileName [[$httpTransformInfoInterface getPropertiesHashMap] get [[::InputOutputTypeData::getInstance] jget FILE]]
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[$stringValidationUtil isEmpty $fileName]} {
            set transformInfoHttpStoreInterface $transformInfoInterface
            set fileName [[$transformInfoInterface getName] substring [jint [expr {[[$transformInfoHttpStoreInterface getStoreName] length] + 1}]]]
            set outputMappingHashMap [[::StdUtil::getInstance] createHashMap]
            $outputMappingHashMap put [[::TransformInfosData::getInstance] jget PREVIEW] "Preview"
            $outputMappingHashMap put [[::TransformInfosData::getInstance] jget SMALL_PREVIEW] "SmallPreview"
            $outputMappingHashMap put [[::CommonSeps::getInstance] jget SPACE] [[::StringUtil::getInstance] jget EMPTY_STRING]
            set replace [::Replace new $outputMappingHashMap]
            set fileName [$replace all $fileName]
        }
        if {[$stringValidationUtil isEmpty $fileName]} {
            ::error [jexception Exception "TransformInfoObjectConfigGenerator FileName Not Specified"]
        }
        set tempOutput [[$httpTransformInfoInterface getPropertiesHashMap] get [[::InputOutputTypeData::getInstance] jget NAME]]
        if {[$stringValidationUtil isEmpty $tempOutput]} {
            set tempOutput [[::InputOutputTypeData::getInstance] jget DEFAULT]
        }
        my jset output $tempOutput
        if {[$stringValidationUtil isEmpty [my jget output]]} {
            ::error [jexception Exception "TransformInfoObjectConfigGenerator Output=extension Not Specified"]
        }
        set stringBuffer [::StringMaker new]
        $stringBuffer append $fileName
        $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
        $stringBuffer append [my jget output]
        set abPath [::AbPath new [jstr $abPath] [jstr $stringBuffer]]
        my jset fileAbPath $abPath
        my jset file [::AbFile::createAbFileFromAbPath [my jget fileAbPath]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "File: " [jstr [my jget fileAbPath]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method process {input} {
        my variable logUtil commonStrings file
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF "Processing" [self] [$commonStrings jget PROCESS]
        }
        if {[expr {![$file exists]}]} {
            $file createNewFile
        }
        if {[$file exists]} {
            set inputStream [::ByteArrayInputStream new [jgetbytes $input]]
            [::FileUtil::getInstance] write $inputStream $file
        } else {
            ::error [jexception Exception [string cat "Could Not Create: " [jstr [my jget fileAbPath]]]]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF "Processed" [self] [$commonStrings jget PROCESS]
        }
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator} ::StoreFileGenerator

namespace eval ::StoreFileGenerator {
}


