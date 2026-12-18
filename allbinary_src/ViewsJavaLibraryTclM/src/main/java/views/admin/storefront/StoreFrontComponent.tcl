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
# package views.admin.storefront
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::StoreFrontComponent]} {
    oo::define ::StoreFrontComponent superclass ::HttpStoreComponentView
} else {
oo::class create ::StoreFrontComponent {
    superclass ::HttpStoreComponentView
}
}

oo::define ::StoreFrontComponent {
    method initDefaults_StoreFrontComponent {} {
        my variable logUtil newStoreFrontInterface
        set logUtil {}
        set newStoreFrontInterface {}
    }
    method initFields_StoreFrontComponent {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_StoreFrontComponent
        next $transformInfoInterface
        my initFields_StoreFrontComponent
        my jset newStoreFrontInterface [::StoreFront new [[my getPageContext] getRequest]]
        if {[expr {[[my jget newStoreFrontInterface] getName] eq {}}]} {
            [my jget newStoreFrontInterface] setName [[my getWeblisketSession] getStoreName]
        }
    }
    

    method view {} {
        try {
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.admin.storefront.StoreFrontComponent} ::StoreFrontComponent

namespace eval ::StoreFrontComponent {
}


