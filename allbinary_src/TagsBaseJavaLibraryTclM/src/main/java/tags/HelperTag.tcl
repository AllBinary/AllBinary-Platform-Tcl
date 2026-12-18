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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PropertiesTag}

if {[info object isa class ::HelperTag]} {
    oo::define ::HelperTag superclass ::PropertiesTag
} else {
oo::class create ::HelperTag {
    superclass ::PropertiesTag
}
}

oo::define ::HelperTag {
    method initDefaults_HelperTag {} {
        my variable logUtil tagHelperFactoryInterface anyType
        set logUtil {}
        set tagHelperFactoryInterface {}
        set anyType {}
    }
    method initFields_HelperTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {tagHelperFactoryInterface} {
        my initDefaults_HelperTag
        next
        my initFields_HelperTag
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my jset tagHelperFactoryInterface $tagHelperFactoryInterface
    }
    

    method setHelper {} {
        my variable anyType
        if {[expr {$anyType eq {}}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                [my jget logUtil] putF [string cat "Creating TagHelper with: \n" [jstr [my getPropertiesHashMap]]] [self] "doStartTag"
            }
            my jset anyType [[my jget tagHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
        }
    }
    

    method getHelper {} {
        return [my jget anyType]
    }
    

    method doEndTag {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF "Tag Ended" [self] "doEndTag"
        }
        my jset anyType {}
        return [my [jsupermethod [self class] doEndTag]]
    }
}
jregisterclass {tags.HelperTag} ::HelperTag

namespace eval ::HelperTag {
}


