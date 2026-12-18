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
# package views.business.context
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::OverrideObjectConfigRootContextView]} {
    oo::define ::OverrideObjectConfigRootContextView superclass ::HttpStoreComponentView
} else {
oo::class create ::OverrideObjectConfigRootContextView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::OverrideObjectConfigRootContextView {
    method initDefaults_OverrideObjectConfigRootContextView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_OverrideObjectConfigRootContextView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_OverrideObjectConfigRootContextView
        next $transformInfoInterface
        my initFields_OverrideObjectConfigRootContextView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] "OverrideObjectRootContextView()"
        }
    }
    

    method view {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "View Name: " [[my getTransformInfoInterface] getName]] [self] "view()"
            }
            set rootTransformInfoInterface [::TransformInfoHttp new [my getTransformInfoInterface]]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[my getTransformInfoInterface] getStoreName]
            $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
            set nameStart [jstr $stringBuffer]
            if {[expr {[[[my getTransformInfoInterface] getName] indexOf [::GeneratorTransformInfoData::staticGet_NAME]] > 0}]} {
                $rootTransformInfoInterface setName [string cat $nameStart [::GeneratorTransformInfoData::staticGet_NAME]]
            } elseif {[expr {[[[my getTransformInfoInterface] getName] indexOf [::RootTransformInfoData::staticGet_NAME]] > 0}]} {
                $rootTransformInfoInterface setName [string cat $nameStart [::RootTransformInfoData::staticGet_NAME]]
            } else {
                ::error [jexception Exception "Override Currently Not Supported"]
            }
            set overrideObjectConfigDocument [[[my getTransformInfoInterface] getObjectConfigInterface] toXmlDoc]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Retrieved OverrideObjectConfig: " [::XmlDocumentHelper::toString1 $overrideObjectConfigDocument]] [self] "view()"
            }
            set transformFactory [::TransformFactory::getInstance]
            set rootComponentInterface [$transformFactory getInstance [my jget abeClientInformation] [$rootTransformInfoInterface getName] $rootTransformInfoInterface]
            set transformTemplateInterface $rootComponentInterface
            set componentInterface [$transformFactory getInstance [my jget abeClientInformation] [$transformTemplateInterface getName] [$rootComponentInterface getTransformInfoInterface]]
            set transformInfoObjectConfigInterface [[::TransformInfoObjectConfigAndManipulatorFactory::getInstance] getInstance [my jget abeClientInformation] [$componentInterface getTransformInfoInterface] $overrideObjectConfigDocument]
            [$componentInterface getTransformInfoInterface] setObjectConfigInterface $transformInfoObjectConfigInterface
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Set OverrideObjectConfig: " [jstr [[$componentInterface getTransformInfoInterface] getObjectConfigInterface]]] [self] "view()"
            }
            return [$componentInterface view]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.business.context.OverrideObjectConfigRootContextView} ::OverrideObjectConfigRootContextView

namespace eval ::OverrideObjectConfigRootContextView {
}


