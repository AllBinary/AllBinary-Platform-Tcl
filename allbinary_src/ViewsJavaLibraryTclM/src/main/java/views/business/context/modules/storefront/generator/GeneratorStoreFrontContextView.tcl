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
# package views.business.context.modules.storefront.generator
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::GeneratorStoreFrontContextView]} {
    oo::define ::GeneratorStoreFrontContextView superclass ::HttpStoreComponentView
} else {
oo::class create ::GeneratorStoreFrontContextView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::GeneratorStoreFrontContextView {
    method initDefaults_GeneratorStoreFrontContextView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_GeneratorStoreFrontContextView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_GeneratorStoreFrontContextView
        next $transformInfoInterface
        my initFields_GeneratorStoreFrontContextView
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method view {args} {
        if {[llength $args] == 1} {
            lassign $args group
        set result [[::TransformsGeneratorUtil::getInstance] generateComponentsFromObjectConfig [my jget abeClientInformation] [my getTransformInfoInterface] $group]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPEXTRAOUTPUT]]} {
            return $result
        } else {
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
            return
        }
        if {[llength $args] == 0} {
        try {
            return [my view [[::TransformInfosData::getInstance] jget ALL]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {views.business.context.modules.storefront.generator.GeneratorStoreFrontContextView} ::GeneratorStoreFrontContextView

namespace eval ::GeneratorStoreFrontContextView {
}


