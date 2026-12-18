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
# package views.business.context.modules.storefront.customizer.template.objectConfig
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoObjectConfig}

if {[info object isa class ::NoTemplateTransformInfoObjectConfig]} {
    oo::define ::NoTemplateTransformInfoObjectConfig superclass ::TransformInfoObjectConfig
} else {
oo::class create ::NoTemplateTransformInfoObjectConfig {
    superclass ::TransformInfoObjectConfig
}
}

oo::define ::NoTemplateTransformInfoObjectConfig {
    method initDefaults_NoTemplateTransformInfoObjectConfig {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_NoTemplateTransformInfoObjectConfig {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_NoTemplateTransformInfoObjectConfig
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_NoTemplateTransformInfoObjectConfig_1 {*}$jctorArgs]
                next $transformInfoInterface
                my initFields_NoTemplateTransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs transformInfoInterface document
                lappend jctorCalls [list jctor_NoTemplateTransformInfoObjectConfig_2 {*}$jctorArgs]
                next $transformInfoInterface $document
                my initFields_NoTemplateTransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs transformInfoInterface name type
                lappend jctorCalls [list jctor_NoTemplateTransformInfoObjectConfig_3 {*}$jctorArgs]
                next $transformInfoInterface $name $type
                my initFields_NoTemplateTransformInfoObjectConfig
                break
            }
            ::error "No matching NoTemplateTransformInfoObjectConfig constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_NoTemplateTransformInfoObjectConfig_1 {transformInfoInterface} {
        
    }
    
    method jctor_NoTemplateTransformInfoObjectConfig_2 {transformInfoInterface document} {
        
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method jctor_NoTemplateTransformInfoObjectConfig_3 {transformInfoInterface name type} {
        
        my setDocument [my generate [my toXmlDoc]]
    }
    

    method generate {objectConfigDocument} {
        my variable logUtil
        set docString [::XmlDocumentHelper::toString1 $objectConfigDocument]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Initial ObjectConfig: " $docString] [self] "generate()"
        }
        set storeName [[my getTransformInfoInterface] getStoreName]
        set viewName [[my getTransformInfoInterface] getName]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set VARKEY [[::TransformInfoObjectConfigData::getInstance] jget VARKEY]
        $hashMap put [string cat $VARKEY [[::StoreFrontData::getInstance] jget NAME]] $storeName
        $hashMap put [string cat $VARKEY [[::TransformInfoData::getInstance] jget OWNER]] $viewName
        set pageName [[::TransformTemplateCustomizerUtil::getInstance] getPageNameHack [[my getTransformInfoInterface] getName] [[my getTransformInfoInterface] getStoreName]]
        $hashMap put [string cat $VARKEY [[::TransformInfoData::getInstance] jget PARTIAL]] $pageName
        set replace [::Replace new $hashMap]
        set newObjectConfigDocument [::DomDocumentHelper::create [$replace all $docString]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Final ObjectConfig: " [::XmlDocumentHelper::toString1 $newObjectConfigDocument]] [self] "generate()"
        }
        return $newObjectConfigDocument
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig} ::NoTemplateTransformInfoObjectConfig

namespace eval ::NoTemplateTransformInfoObjectConfig {
}


