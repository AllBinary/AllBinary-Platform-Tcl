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
# package views.business.context.modules.storefront.customizer.template
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

#Sets Template Type
if {[info object isa class ::InsertCustomizerValidationView]} {
    oo::define ::InsertCustomizerValidationView superclass ::HttpStoreComponentView
} else {
oo::class create ::InsertCustomizerValidationView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::InsertCustomizerValidationView {
    method initDefaults_InsertCustomizerValidationView {} {
        my variable logUtil viewName
        set logUtil {}
        set viewName {}
    }
    method initFields_InsertCustomizerValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_InsertCustomizerValidationView
        next $transformInfoInterface
        my initFields_InsertCustomizerValidationView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        set requestHashMap [[::RequestParams new [my getPageContext]] toHashMap]
        my jset viewName [$requestHashMap get [[::TransformInfoData::getInstance] jget NAME]]
    }
    

    method isValid {} {
        my variable logUtil viewName
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Started Validation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            set isValid true
            if {[[::StringValidationUtil::getInstance] isEmpty $viewName]} {
                set isValid false
            } else {
                set objectConfig [::NoTemplateTransformInfoObjectConfig new [my getTransformInfoInterface] [[[my getTransformInfoInterface] getObjectConfigInterface] toXmlDoc]]
                set componentVector [$objectConfig getGroupTransforms]
                set size [$componentVector size]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "Pointing "
                    $stringBuffer appendint [$componentVector size]
                    $stringBuffer append " Components"
                    $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                }
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set transformInfo [$componentVector get $index]
                    set transformInfoName [$transformInfo getName]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                        $logUtil putF [string cat "Setting Template Component with ViewName: " $transformInfoName] [self] [[my jget commonStrings] jget IS_VALID]
                    }
                    set componentInterface [[::TransformFactory::getInstance] getInstance [my jget abeClientInformation] $transformInfoName [my getTransformInfoInterface]]
                    set templateViewObjectConfig [::InsertTemplateCustomizerTransformInfoObjectConfig new [$componentInterface getTransformInfoInterface] [[[$componentInterface getTransformInfoInterface] getObjectConfigInterface] toXmlDoc]]
                    set storeName [[my getTransformInfoInterface] getStoreName]
                    set endIndex [jint [expr {[jstringfind $viewName $storeName first] + [string length $storeName]}]]
                    set storePrepend [jsubstring $viewName 0 $endIndex]
                    set viewNamePostfix [jsubstring $viewName $endIndex [string length $viewName]]
                    set newViewNameStringBuffer [::StringMaker new]
                    $newViewNameStringBuffer append $storePrepend
                    set commonSeps [::CommonSeps::getInstance]
                    set transformInfosData [::TransformInfosData::getInstance]
                    if {[expr {[jstringfind $transformInfoName [$transformInfosData jget SMALL_PREVIEW] first] >= 0}]} {
                        $newViewNameStringBuffer append [$commonSeps jget SPACE]
                        $newViewNameStringBuffer append [$transformInfosData jget SMALL_PREVIEW]
                    } elseif {[expr {[jstringfind $transformInfoName [$transformInfosData jget PREVIEW] first] >= 0}]} {
                        $newViewNameStringBuffer append [$commonSeps jget SPACE]
                        $newViewNameStringBuffer append [$transformInfosData jget PREVIEW]
                    }
                    $newViewNameStringBuffer append [$commonSeps jget SPACE]
                    $newViewNameStringBuffer append $viewNamePostfix
                    if {[expr {[jstringfind $transformInfoName [::GeneratorTransformInfoData::staticGet_NAME] first] >= 0}]} {
                        $newViewNameStringBuffer append [$commonSeps jget SPACE]
                        $newViewNameStringBuffer append [::GeneratorTransformInfoData::staticGet_NAME]
                    }
                    set newViewName [jstr $newViewNameStringBuffer]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                        set stringBuffer [::StringMaker new]
                        $stringBuffer append "Template Component: "
                        $stringBuffer append $transformInfoName
                        $stringBuffer append "\n Now Pointing To View Name: "
                        $stringBuffer append $newViewName
                        $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                    }
                    $templateViewObjectConfig set $newViewName
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                        set stringBuffer [::StringMaker new]
                        $stringBuffer append "Template Component: "
                        $stringBuffer append $transformInfoName
                        $stringBuffer append "\n with ObjectConfig: "
                        $stringBuffer append [jstr $templateViewObjectConfig]
                        $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                    }
                    [$componentInterface getTransformInfoInterface] setObjectConfigInterface $templateViewObjectConfig
                    set updatedTransformInfoHashMap [[$componentInterface getTransformInfoInterface] toHashMap]
                    [::TransformInfoEntityBuilder::getInstance] update $updatedTransformInfoHashMap
                }
            }
            return $isValid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to validate" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Error: Template Name Is Empty."
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Getting Validation Info"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    
    method view {args} {
        if {[llength $args] == 0} {
        return [[::ValidationOnlyTempUtil::getInstance] view [self]]
            return
        }
        return [next {*}$args]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView} ::InsertCustomizerValidationView {::ValidationComponentInterface}

namespace eval ::InsertCustomizerValidationView {
}


