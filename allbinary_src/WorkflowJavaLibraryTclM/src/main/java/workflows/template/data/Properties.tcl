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
# package workflows.template.data

if {[info object isa class ::Properties]} {
    oo::define ::Properties superclass ::JObject
} else {
oo::class create ::Properties {
    superclass ::JObject
}
}

oo::define ::Properties {
    method initDefaults_Properties {} {
        my variable logUtil commonStrings propertiesHashMap
        set logUtil {}
        set commonStrings {}
        set propertiesHashMap {}
    }
    method initFields_Properties {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_Properties
        next
        my initFields_Properties
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF "Start/Tag" [self] [[my jget commonStrings] jget CONSTRUCTOR]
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
        return [::TagSupport::staticGet_EVAL_PAGE]
    }
}
jregisterclass {workflows.template.data.Properties} ::Properties

namespace eval ::Properties {
}


