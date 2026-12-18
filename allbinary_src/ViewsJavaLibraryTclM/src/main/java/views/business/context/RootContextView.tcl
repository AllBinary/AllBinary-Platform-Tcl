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

if {[info object isa class ::RootContextView]} {
    oo::define ::RootContextView superclass ::HttpStoreComponentView
} else {
oo::class create ::RootContextView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::RootContextView {
    method initDefaults_RootContextView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_RootContextView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_RootContextView
        next $transformInfoInterface
        my initFields_RootContextView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] "RootContextView()"
        }
    }
    

    method view {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "View Name: " [[my getTransformInfoInterface] getName]] [self] "view()"
            }
            set viewName [my getName]
            set componentInterface [[::TransformFactory::getInstance] getInstance [my jget abeClientInformation] $viewName [my getTransformInfoInterface]]
            return [$componentInterface view]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method getName {} {
        my variable logUtil
        try {
            set objectConfig [::NoTemplateTransformInfoObjectConfig new [my getTransformInfoInterface] [[[my getTransformInfoInterface] getObjectConfigInterface] toXmlDoc]]
            set componentsVector [$objectConfig getTransforms]
            if {[expr {[$componentsVector size] == 0}]} {
                ::error [jexception Exception "Template View Not Set - No Components"]
            }
            if {[expr {[$componentsVector size] > 1}]} {
                ::error [jexception Exception [string cat "To Many Root Template Views: " [jstr [$componentsVector size]]]]
            }
            set transformInfoInterface [$componentsVector get 0]
            set viewName [$transformInfoInterface getName]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Root Template With View Name: " $viewName] [self] "getName()"
            }
            if {[[::StringValidationUtil::getInstance] isEmpty $viewName]} {
                ::error [jexception Exception "Template View Not Set - No View Name"]
            }
            return $viewName
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "getName()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.business.context.RootContextView} ::RootContextView {::TransformTemplateInterface}

namespace eval ::RootContextView {
}


