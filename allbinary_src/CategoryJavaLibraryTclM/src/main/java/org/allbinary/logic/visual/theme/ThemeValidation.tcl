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
# package org.allbinary.logic.visual.theme

if {[info object isa class ::ThemeValidation]} {
    oo::define ::ThemeValidation superclass ::JObject
} else {
oo::class create ::ThemeValidation {
    superclass ::JObject
}
}

oo::define ::ThemeValidation {
    method initDefaults_ThemeValidation {} {
        my variable logUtil commonStrings transformInfoInterface styleValidationInterface themeName themePreviewImageName webAppAbPath categoryAbPath fileAbPath
        set logUtil {}
        set commonStrings {}
        set transformInfoInterface {}
        set styleValidationInterface {}
        set themeName {}
        set themePreviewImageName {}
        set webAppAbPath {}
        set categoryAbPath {}
        set fileAbPath {}
    }
    method initFields_ThemeValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_ThemeValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs transformInfoInterface cssStyleValidation categoryThemePath
                lappend jctorCalls [list jctor_ThemeValidation_1 {*}$jctorArgs]
                next 
                my initFields_ThemeValidation
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface HashMap}]} {
                lassign $jctorArgs transformInfoInterface hashMap
                lappend jctorCalls [list jctor_ThemeValidation_2 {*}$jctorArgs]
                next 
                my initFields_ThemeValidation
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {StoreThemeCategoryInterface Node}]} {
                lassign $jctorArgs storeThemeCategoryInterface node
                lappend jctorCalls [list jctor_ThemeValidation_3 {*}$jctorArgs]
                next 
                my initFields_ThemeValidation
                break
            }
            ::error "No matching ThemeValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ThemeValidation_1 {transformInfoInterface cssStyleValidation categoryThemePath} {
        my jset transformInfoInterface $transformInfoInterface
        set pathData [::AbPathData::getInstance]
        set pathUtil [::PathUtil::getInstance]
        my jset categoryAbPath [$pathUtil removeNameFromPath $categoryThemePath]
        my jset themeName [$pathData getNameFromPath $categoryThemePath]
        my jset styleValidationInterface $cssStyleValidation
        my init
    }
    
    method jctor_ThemeValidation_2 {transformInfoInterface hashMap} {
        my jset transformInfoInterface $transformInfoInterface
        set categoryThemeAbPath [::AbPath new [$hashMap get [[::ThemeData::getInstance] jget PATH]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        set pathData [::AbPathData::getInstance]
        set pathUtil [::PathUtil::getInstance]
        my jset categoryAbPath [$pathUtil removeNameFromPath [jstr $categoryThemeAbPath]]
        my jset themeName [$pathData getNameFromPath [jstr $categoryThemeAbPath]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "CategoryThemePath: "
            $stringBuffer append [jstr $categoryThemeAbPath]
            $stringBuffer append " & CategoryPath: "
            $stringBuffer append [jstr [my jget categoryAbPath]]
            $stringBuffer append " & ThemeName: "
            $stringBuffer append [my jget themeName]
            [my jget logUtil] putF "Http Request Constructor" [self] [jstr $stringBuffer]
        }
        my init
    }
    
    method jctor_ThemeValidation_3 {storeThemeCategoryInterface node} {
        my jset transformInfoInterface [$storeThemeCategoryInterface getTransformInfoInterface]
        my jset categoryAbPath [$storeThemeCategoryInterface getPath]
        set themeNameNode [::DomSearchHelper::getNode [[::ThemeData::getInstance] jget NAME] [$node getChildNodes]]
        set valueNode [::DomSearchHelper::getNode [::DomData::staticGet_VALUE] [$themeNameNode getChildNodes]]
        my jset themeName [::DomNodeHelper::getTextNodeValue $valueNode]
        set previewImageNameNode [::DomSearchHelper::getNode [[::ThemeData::getInstance] jget PREVIEW_IMAGE_NAME] [$node getChildNodes]]
        set previewImageNameValueNode [::DomSearchHelper::getNode [::DomData::staticGet_VALUE] [$previewImageNameNode getChildNodes]]
        my jset themePreviewImageName [::DomNodeHelper::getTextNodeValue $previewImageNameValueNode]
        my jset webAppAbPath [$storeThemeCategoryInterface getWebAppPath]
        my init $storeThemeCategoryInterface
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        set categoryFactoryInterface [::StoreThemeCategoryFactory new [my getTransformInfoInterface]]
        set categoryLoaderInterface [::CategoryLoaderFactory::getInstance $categoryFactoryInterface]
        set rootStoreThemeCategoryInterface [$categoryFactoryInterface getRootInstance]
        my init $rootStoreThemeCategoryInterface
            return
        }
        if {[llength $args] == 1} {
            lassign $args storeThemeCategoryInterface
        my jset fileAbPath [::AbPath new [string cat [jstr [$storeThemeCategoryInterface getRootFilePath]] [jstr [my jget categoryAbPath]]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my jset webAppAbPath [$storeThemeCategoryInterface getWebAppPath]
            return
        }
        return [next {*}$args]
    }
    
    

    method getTransformInfoInterface {} {
        return [my jget transformInfoInterface]
    }
    

    method getName {} {
        return [my jget themeName]
    }
    

    method getPreviewImageName {} {
        return [my jget themePreviewImageName]
    }
    

    method getPreviewImagePath {} {
        return [string cat [jstr [my jget webAppAbPath]] [jstr [my jget categoryAbPath]]]
    }
    

    method getPath {} {
        return [jstr [my jget categoryAbPath]]
    }
    

    method getCssStyleValidation {} {
        my variable styleValidationInterface
        if {[expr {$styleValidationInterface eq {}}]} {
            set cssStyleFileAbPath [::AbPath new [jstr [my jget fileAbPath]] [string cat [string cat [my jget themeName] [[::AbPathData::getInstance] jget EXTENSION_SEP]] [[::CategoryData::getInstance] jget UNCRYPTED_EXTENSION]]]
            set cryptFileReader [::CryptFileReader new [[::CategoryData::getInstance] jget UNCRYPTED_EXTENSION] [[::CategoryData::getInstance] jget ENCRYPTED_EXTENSION]]
            set document [::DomDocumentHelper::create [$cryptFileReader get $cssStyleFileAbPath]]
            my jset styleValidationInterface [::CssStyleValidation new $document]
        }
        return $styleValidationInterface
    }
    

    method isValid {} {
        my variable logUtil commonStrings
        try {
            set isValid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget IS_VALID]
            }
            if {[expr {![[::StringValidationUtil::getInstance] isValidRequired [jstr [my jget categoryAbPath]] [::AbSqlData::staticGet_MINSTRING] [::AbSqlData::staticGet_MAXSTRING]]}]} {
                set isValid false
            }
            if {[expr {![[::StringValidationUtil::getInstance] isValidRequired [my jget themeName] [::AbSqlData::staticGet_MINSTRING] [::AbSqlData::staticGet_MAXSTRING]]}]} {
                set isValid false
            }
            if {[expr {![junbox [[my getCssStyleValidation] isValid] booleanValue]}]} {
                set isValid false
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "End: " [jstr $isValid]] [self] [$commonStrings jget IS_VALID]
            }
            return $isValid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put "Failed to validate form" [self] [$commonStrings jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Theme Validation Error"
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Validating Form"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method getKey {} {
        return [my getName]
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        $vector add [my getName]
        $vector add [my getPath]
        $vector add [my getPreviewImageName]
        $vector add [my getPreviewImagePath]
        return $vector
    }
    

    method toHashMap {} {
        set themeData [::ThemeData::getInstance]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [$themeData jget NAME] [my getName]
        $hashMap put [$themeData jget PATH] [my getPath]
        $hashMap put [$themeData jget PREVIEW_IMAGE_NAME] [my getPreviewImageName]
        $hashMap put [$themeData jget PREVIEW_IMAGE_PATH] [my getPreviewImagePath]
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [::ModDomHelper::createNameValueNodes $document [[::ThemeData::getInstance] jget NAME] [my toHashMap]]
        set domNodeInterface [my getCssStyleValidation]
        $node appendChild [$domNodeInterface toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.theme.ThemeValidation} ::ThemeValidation {::ThemeInterface ::ValidationInterface ::DomNodeInterface ::CompositeTransformInfoInterface}

namespace eval ::ThemeValidation {
}


