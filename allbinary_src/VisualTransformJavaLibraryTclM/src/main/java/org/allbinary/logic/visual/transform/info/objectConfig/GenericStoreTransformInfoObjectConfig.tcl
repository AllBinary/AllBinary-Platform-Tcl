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
# package org.allbinary.logic.visual.transform.info.objectConfig
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoObjectConfig}

if {[info object isa class ::GenericStoreTransformInfoObjectConfig]} {
    oo::define ::GenericStoreTransformInfoObjectConfig superclass ::TransformInfoObjectConfig
} else {
oo::class create ::GenericStoreTransformInfoObjectConfig {
    superclass ::TransformInfoObjectConfig
}
}

oo::define ::GenericStoreTransformInfoObjectConfig {
    method initDefaults_GenericStoreTransformInfoObjectConfig {} {
        my variable logUtil abeClientInformation
        set logUtil {}
        set abeClientInformation {}
    }
    method initFields_GenericStoreTransformInfoObjectConfig {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_GenericStoreTransformInfoObjectConfig
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs abeClientInformation transformInfoInterface
                lappend jctorCalls [list jctor_GenericStoreTransformInfoObjectConfig_1 {*}$jctorArgs]
                next $transformInfoInterface
                my initFields_GenericStoreTransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs abeClientInformation transformInfoInterface document
                lappend jctorCalls [list jctor_GenericStoreTransformInfoObjectConfig_2 {*}$jctorArgs]
                next $transformInfoInterface $document
                my initFields_GenericStoreTransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 4} {
                lassign $jctorArgs abeClientInformation transformInfoInterface name type
                lappend jctorCalls [list jctor_GenericStoreTransformInfoObjectConfig_3 {*}$jctorArgs]
                next $transformInfoInterface $name $type
                my initFields_GenericStoreTransformInfoObjectConfig
                break
            }
            ::error "No matching GenericStoreTransformInfoObjectConfig constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GenericStoreTransformInfoObjectConfig_1 {abeClientInformation transformInfoInterface} {
        
        my jset abeClientInformation $abeClientInformation
    }
    
    method jctor_GenericStoreTransformInfoObjectConfig_2 {abeClientInformation transformInfoInterface document} {
        
        my jset abeClientInformation $abeClientInformation
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method jctor_GenericStoreTransformInfoObjectConfig_3 {abeClientInformation transformInfoInterface name type} {
        
        my jset abeClientInformation $abeClientInformation
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method generate {args} {
        if {[llength $args] == 1} {
            lassign $args objectConfigDocument
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "TransformInfo: "
            if {[expr {[my getTransformInfoInterface] ne {}}]} {
                $stringBuffer append [[my getTransformInfoInterface] getName]
            } else {
                $stringBuffer append "No Owner!?#@"
            }
            [my jget logUtil] putF [jstr $stringBuffer] [self] "generate()"
        }
        set transformInfoHttpStoreInterface [my getTransformInfoInterface]
        set objectConfigDocumentString [::XmlDocumentHelper::toString1 $objectConfigDocument]
        set replaceHashMap [my createReplaceHashMap $transformInfoHttpStoreInterface $objectConfigDocumentString]
        return [my generate $objectConfigDocumentString $replaceHashMap]
            return
        }
        if {[llength $args] == 2} {
            lassign $args objectConfigDocumentString hashMap
        set replace [::Replace new $hashMap]
        set newObjectConfigDocument [::DomDocumentHelper::create [$replace all $objectConfigDocumentString]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Final ObjectConfig: " [::XmlDocumentHelper::toString1 $newObjectConfigDocument]] [self] "generate()"
        }
        return $newObjectConfigDocument
            return
        }
        return [next {*}$args]
    }
    

    method createReplaceHashMap {transformInfoHttpStoreInterface objectConfigDocumentString} {
        set storeName [$transformInfoHttpStoreInterface getStoreName]
        set hashMap [my createHashMap $transformInfoHttpStoreInterface $objectConfigDocumentString]
        set transformInfoObjectConfigData [::TransformInfoObjectConfigData::getInstance]
        $hashMap put [string cat [$transformInfoObjectConfigData jget VARKEY] [[::StoreFrontData::getInstance] jget NAME]] $storeName
        set pageName [[::TransformTemplateCustomizerUtil::getInstance] getPageNameHack [[my getTransformInfoInterface] getName] $storeName]
        $hashMap put [string cat [$transformInfoObjectConfigData jget VARKEY] [[::TransformInfoData::getInstance] jget PARTIAL]] $pageName
        return $hashMap
    }
    
    method createHashMap {args} {
        if {[llength $args] == 2} {
            lassign $args transformInfoHttpStoreInterface objectConfigDocumentString
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set storeName [$transformInfoHttpStoreInterface getStoreName]
        set propertiesHashMap [$transformInfoHttpStoreInterface getPropertiesHashMap]
        set templateNameOverride [[::StringUtil::getInstance] getNonNull [$propertiesHashMap get [[::TransformInfoData::getInstance] jget PARTIAL]]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "TemplateNameOverride: " $templateNameOverride] [self] "generate()"
        }
        set templateNameStringBuffer [::StringMaker new]
        $templateNameStringBuffer append $storeName
        $templateNameStringBuffer append $templateNameOverride
        $templateNameStringBuffer append [[::CommonSeps::getInstance] jget SPACE]
        $templateNameStringBuffer append [::RootTransformInfoData::staticGet_NAME]
        set templateNameKey [string cat [[::TransformInfoObjectConfigData::getInstance] jget VARKEY] [[::TransformInfoData::getInstance] jget OWNER]]
        if {[expr {[jstringfind $objectConfigDocumentString $templateNameKey first] != [expr {-1}]}]} {
            set templateInterface [[::TransformTemplateFactory::getInstance] getInstance [my jget abeClientInformation] [jstr $templateNameStringBuffer] [$transformInfoHttpStoreInterface getPropertiesHashMap] [$transformInfoHttpStoreInterface getPageContext]]
            set selectedTemplate [$templateInterface getName]
            $hashMap put $templateNameKey $selectedTemplate
        }
        return $hashMap
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig} ::GenericStoreTransformInfoObjectConfig

namespace eval ::GenericStoreTransformInfoObjectConfig {
}


