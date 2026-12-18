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
# package views.business.context.modules.storefront.customizer.includes.style.css
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::CssCustomizerView]} {
    oo::define ::CssCustomizerView superclass ::HttpStoreComponentView
} else {
oo::class create ::CssCustomizerView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::CssCustomizerView {
    method initDefaults_CssCustomizerView {} {
        my variable logUtil styleValidationInterface
        set logUtil {}
        set styleValidationInterface {}
    }
    method initFields_CssCustomizerView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_CssCustomizerView
        next $transformInfoInterface
        my initFields_CssCustomizerView
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [my jget styleValidationInterface]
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
jregisterclass {views.business.context.modules.storefront.customizer.includes.style.css.CssCustomizerView} ::CssCustomizerView

namespace eval ::CssCustomizerView {
}


