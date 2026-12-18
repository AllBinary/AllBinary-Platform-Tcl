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
# package views.business.context.modules.storefront.customizer.generic.page
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PageView}

if {[info object isa class ::PageValidationView]} {
    oo::define ::PageValidationView superclass ::PageView
} else {
oo::class create ::PageValidationView {
    superclass ::PageView
}
}

oo::define ::PageValidationView {
    method initDefaults_PageValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PageValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_PageValidationView
        next $transformInfoInterface
        my initFields_PageValidationView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] "PageViewValidation()"
        }
    }
    

    method isValid {} {
        my variable logUtil
        try {
            set isValid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget IS_VALID]
            }
            set transformInfoEntityInterface [::TransformInfoEntityBuilder::getInstance]
            set pageObjectConfigInterface [[my getTransformInfoInterface] getObjectConfigInterface]
            set allViewsToBeModifiedVector [$pageObjectConfigInterface getGroupTransforms]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Views To Be Modified: " [jstr [$allViewsToBeModifiedVector size]]] [self] "get(transformInfoInterface)"
            }
            set size [$allViewsToBeModifiedVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set transformInfoInterface [$allViewsToBeModifiedVector get $index]
                set viewNameOfViewToBeModified [$transformInfoInterface getName]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append [[my getTransformInfoInterface] getName]
                    $stringBuffer append " is modifying view: "
                    $stringBuffer append $viewNameOfViewToBeModified
                    $logUtil putF [jstr $stringBuffer] [self] "insert()"
                }
                set httpTransformInfoInterface [my getTransformInfoInterface]
                set specifiedTransformInfoInterface [$transformInfoEntityInterface get $viewNameOfViewToBeModified [$httpTransformInfoInterface getPropertiesHashMap] [$httpTransformInfoInterface getPageContext]]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append [[my getTransformInfoInterface] getName]
                    $stringBuffer append " is adding data to view: "
                    $stringBuffer append $viewNameOfViewToBeModified
                    $logUtil putF [jstr $stringBuffer] [self] "insert()"
                }
                set hashMap [[::StdUtil::getInstance] createHashMap]
                set title [[$specifiedTransformInfoInterface getName] substring [[[my getTransformInfoInterface] getStoreName] length]]
                if {[expr {[jcompareto $title "index"] == 0}]} {
                    $hashMap put [[::TitleData::getInstance] jget TEXT] [string cat [[my getTransformInfoInterface] getStoreName] " - Home Page"]
                } else {
                    $hashMap put [[::TitleData::getInstance] jget TEXT] [string cat [string cat [[my getTransformInfoInterface] getStoreName] " -"] $title]
                }
                set pageValidation [::PageValidation new $hashMap]
                if {[expr {[$pageValidation isValid] == false}]} {
                    set isValid false
                }
                if {[expr {$isValid eq true}]} {
                    set document [::DomDocumentHelper::create]
                    $document appendChild [$pageValidation toXmlNode $document]
                    set documentString [::XmlDocumentHelper::toString1 $document]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                        set stringBuffer [::StringMaker new]
                        $stringBuffer append $viewNameOfViewToBeModified
                        $stringBuffer append " is changing data in "
                        $stringBuffer append [jstr [$specifiedTransformInfoInterface getDataFilePath]]
                        $stringBuffer append " to the following data:\n"
                        $stringBuffer append $documentString
                        $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                    }
                    [::CustomizerUtil::getInstance] write $specifiedTransformInfoInterface $documentString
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
            set transformInfoEntityInterface [::TransformInfoEntityBuilder::getInstance]
            set objectConfig [[my getTransformInfoInterface] getObjectConfigInterface]
            set httpTransformInfoInterface [my getTransformInfoInterface]
            set allViewsToBeModifiedVector [$objectConfig getGroupTransforms]
            set size [$allViewsToBeModifiedVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set transformInfoInterface [$allViewsToBeModifiedVector get $index]
                set viewNameOfViewToBeModified [$transformInfoInterface getName]
                set specifiedTransformInfoInterface [$transformInfoEntityInterface get $viewNameOfViewToBeModified [$httpTransformInfoInterface getPropertiesHashMap] [$httpTransformInfoInterface getPageContext]]
                set hashMap [[::StdUtil::getInstance] createHashMap]
                set title [[$specifiedTransformInfoInterface getName] substring [[[my getTransformInfoInterface] getStoreName] length]]
                if {[expr {[jcompareto $title "index"] == 0}]} {
                    $hashMap put [[::TitleData::getInstance] jget TEXT] [string cat [[my getTransformInfoInterface] getStoreName] " - Home Page"]
                } else {
                    $hashMap put [[::TitleData::getInstance] jget TEXT] [string cat [string cat [[my getTransformInfoInterface] getStoreName] " -"] $title]
                }
                set pageValidation [::PageValidation new $hashMap]
                if {[expr {[$pageValidation isValid] == false}]} {
                    $stringBuffer append [string cat "TransformInfo Name for PageValidation:" [$specifiedTransformInfoInterface getName]]
                    $stringBuffer append [string cat "PageValidation:" [jstr $hashMap]]
                    $stringBuffer append [string cat "PageValidation Info:" [jstr [$pageValidation validationInfo]]]
                }
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "An auto generated page name was invalid."
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.generic.page.PageValidationView} ::PageValidationView {::ValidationComponentInterface}

namespace eval ::PageValidationView {
}


