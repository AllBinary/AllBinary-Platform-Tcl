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
# package views.business.context.modules.storefront.customizer.includes.style.theme
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::ThemeCustomizerView]} {
    oo::define ::ThemeCustomizerView superclass ::HttpStoreComponentView
} else {
oo::class create ::ThemeCustomizerView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::ThemeCustomizerView {
    method initDefaults_ThemeCustomizerView {} {
        my variable logUtil validationInterface
        set logUtil {}
        set validationInterface {}
    }
    method initFields_ThemeCustomizerView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_ThemeCustomizerView
        next $transformInfoInterface
        my initFields_ThemeCustomizerView
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [my jget validationInterface]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.includes.style.theme.ThemeCustomizerView} ::ThemeCustomizerView

namespace eval ::ThemeCustomizerView {
}


