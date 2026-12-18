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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::NoTemplateTransformInfoObjectConfig}

if {[info object isa class ::InsertTemplateCustomizerTransformInfoObjectConfig]} {
    oo::define ::InsertTemplateCustomizerTransformInfoObjectConfig superclass ::NoTemplateTransformInfoObjectConfig
} else {
oo::class create ::InsertTemplateCustomizerTransformInfoObjectConfig {
    superclass ::NoTemplateTransformInfoObjectConfig
}
}

oo::define ::InsertTemplateCustomizerTransformInfoObjectConfig {
    method initDefaults_InsertTemplateCustomizerTransformInfoObjectConfig {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InsertTemplateCustomizerTransformInfoObjectConfig {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_InsertTemplateCustomizerTransformInfoObjectConfig
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_InsertTemplateCustomizerTransformInfoObjectConfig_1 {*}$jctorArgs]
                next $transformInfoInterface
                my initFields_InsertTemplateCustomizerTransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs transformInfoInterface document
                lappend jctorCalls [list jctor_InsertTemplateCustomizerTransformInfoObjectConfig_2 {*}$jctorArgs]
                next $transformInfoInterface $document
                my initFields_InsertTemplateCustomizerTransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs transformInfoInterface name type
                lappend jctorCalls [list jctor_InsertTemplateCustomizerTransformInfoObjectConfig_3 {*}$jctorArgs]
                next $transformInfoInterface $name $type
                my initFields_InsertTemplateCustomizerTransformInfoObjectConfig
                break
            }
            ::error "No matching InsertTemplateCustomizerTransformInfoObjectConfig constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_InsertTemplateCustomizerTransformInfoObjectConfig_1 {transformInfoInterface} {
        
    }
    
    method jctor_InsertTemplateCustomizerTransformInfoObjectConfig_2 {transformInfoInterface document} {
        
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method jctor_InsertTemplateCustomizerTransformInfoObjectConfig_3 {transformInfoInterface name type} {
        
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args aParentViewName
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Setting: " $aParentViewName] [self] "set()"
        }
        set document [my toXmlDoc]
        set parentComponentsNodeList [$document getElementsByTagName [[::TransformInfosData::getInstance] jget NAME]]
        if {[expr {[expr {$parentComponentsNodeList ne {}}] && [expr {[$parentComponentsNodeList getLength] > 0}]}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Replacing" [self] "set()"
            }
            set componentNode [[[$parentComponentsNodeList item 0] getChildNodes] item 0]
            if {[expr {$componentNode ne {}}]} {
                $document removeChild $componentNode
            }
            [$parentComponentsNodeList item 0] appendChild [[::TransformInfoDomNodeView new $aParentViewName] toXmlNode $document]
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Setting" [self] "set()"
            }
            set objectConfigNode [[$document getElementsByTagName [[::TransformInfoObjectConfigData::getInstance] jget NAME]] item 0]
            set parentComponentsNode [$document createElement [[::TransformInfosData::getInstance] jget NAME]]
            $objectConfigNode appendChild $parentComponentsNode
            set transformInfoDomNodeView [::TransformInfoDomNodeView new $aParentViewName]
            $parentComponentsNode appendChild [$transformInfoDomNodeView toXmlNode $document]
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig} ::InsertTemplateCustomizerTransformInfoObjectConfig

namespace eval ::InsertTemplateCustomizerTransformInfoObjectConfig {
}


