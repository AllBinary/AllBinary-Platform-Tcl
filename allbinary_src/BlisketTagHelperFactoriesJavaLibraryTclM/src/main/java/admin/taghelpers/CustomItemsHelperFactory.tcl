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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelperFactory}

if {[info object isa class ::CustomItemsHelperFactory]} {
    oo::define ::CustomItemsHelperFactory superclass ::TagHelperFactory
} else {
oo::class create ::CustomItemsHelperFactory {
    superclass ::TagHelperFactory
}
}

oo::define ::CustomItemsHelperFactory {
    method initDefaults_CustomItemsHelperFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CustomItemsHelperFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_CustomItemsHelperFactory
        next
        my initFields_CustomItemsHelperFactory
    }
    

    method getInstance {hashMap pageContext} {
        try {
            return [::CustomItemsHelper new $hashMap $pageContext]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}
jregisterclass {admin.taghelpers.CustomItemsHelperFactory} ::CustomItemsHelperFactory

namespace eval ::CustomItemsHelperFactory {
}


