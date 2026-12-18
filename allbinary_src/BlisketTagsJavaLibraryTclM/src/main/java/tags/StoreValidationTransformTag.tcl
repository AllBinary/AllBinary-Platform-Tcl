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
# package tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ValidationTransformTag}

if {[info object isa class ::StoreValidationTransformTag]} {
    oo::define ::StoreValidationTransformTag superclass ::ValidationTransformTag
} else {
oo::class create ::StoreValidationTransformTag {
    superclass ::ValidationTransformTag
}
}

oo::define ::StoreValidationTransformTag {
    method initDefaults_StoreValidationTransformTag {} {
        my variable logUtil storeName
        set logUtil {}
        set storeName {}
    }
    method initFields_StoreValidationTransformTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_StoreValidationTransformTag
        next
        my initFields_StoreValidationTransformTag
    }
    

    method setStoreName {value} {
        my variable storeName
        my jset storeName $value
        [my getPropertiesHashMap] put [[::StoreFrontData::getInstance] jget NAME] $storeName
    }
    

    method doStartTag {} {
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                [my jget logUtil] putF "Tag Start" [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            return [my [jsupermethod [self class] doStartTag]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::ValidationTransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.StoreValidationTransformTag} ::StoreValidationTransformTag

namespace eval ::StoreValidationTransformTag {
}


