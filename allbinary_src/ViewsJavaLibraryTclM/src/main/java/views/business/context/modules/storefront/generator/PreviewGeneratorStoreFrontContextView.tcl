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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeneratorStoreFrontContextView}

if {[info object isa class ::PreviewGeneratorStoreFrontContextView]} {
    oo::define ::PreviewGeneratorStoreFrontContextView superclass ::GeneratorStoreFrontContextView
} else {
oo::class create ::PreviewGeneratorStoreFrontContextView {
    superclass ::GeneratorStoreFrontContextView
}
}

oo::define ::PreviewGeneratorStoreFrontContextView {
    method initDefaults_PreviewGeneratorStoreFrontContextView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PreviewGeneratorStoreFrontContextView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_PreviewGeneratorStoreFrontContextView
        next $transformInfoInterface
        my initFields_PreviewGeneratorStoreFrontContextView
    }
    
    method view {args} {
        if {[llength $args] == 0} {
        try {
            set httpTransformInfoInterface [my getTransformInfoInterface]
            [$httpTransformInfoInterface getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget PARTIAL] [string cat [[::CommonSeps::getInstance] jget SPACE] [[::TransformInfosData::getInstance] jget PREVIEW]]
            return [my view [[::TransformInfosData::getInstance] jget PREVIEW]]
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
jregisterclass {views.business.context.modules.storefront.generator.PreviewGeneratorStoreFrontContextView} ::PreviewGeneratorStoreFrontContextView

namespace eval ::PreviewGeneratorStoreFrontContextView {
}


