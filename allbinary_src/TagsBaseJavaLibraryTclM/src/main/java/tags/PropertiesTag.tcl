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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CommandTag}

if {[info object isa class ::PropertiesTag]} {
    oo::define ::PropertiesTag superclass ::CommandTag
} else {
oo::class create ::PropertiesTag {
    superclass ::CommandTag
}
}

oo::define ::PropertiesTag {
    method initDefaults_PropertiesTag {} {
        my variable logUtil propertiesHashMap
        set logUtil {}
        set propertiesHashMap {}
    }
    method initFields_PropertiesTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_PropertiesTag
        next
        my initFields_PropertiesTag
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my jset propertiesHashMap [[::StdUtil::getInstance] createHashMap]
    }
    

    method getPropertiesHashMap {} {
        return [my jget propertiesHashMap]
    }
    

    method doEndTag {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF "Tag Ended" [self] "doEndTag"
        }
        my jset propertiesHashMap [[::StdUtil::getInstance] createHashMap]
        return [::CommandTag::staticGet_EVAL_PAGE]
    }
}
jregisterclass {tags.PropertiesTag} ::PropertiesTag

namespace eval ::PropertiesTag {
}


