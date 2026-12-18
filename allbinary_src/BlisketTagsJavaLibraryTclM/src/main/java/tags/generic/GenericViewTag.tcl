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
# package tags.generic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformTag}

if {[info object isa class ::GenericViewTag]} {
    oo::define ::GenericViewTag superclass ::TransformTag
} else {
oo::class create ::GenericViewTag {
    superclass ::TransformTag
}
}

oo::define ::GenericViewTag {
    method initDefaults_GenericViewTag {} {
        my variable logUtil output file
        set logUtil {}
        set output {}
        set file {}
    }
    method initFields_GenericViewTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_GenericViewTag
        next
        my initFields_GenericViewTag
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method setOutput {value} {
        my variable output
        my jset output $value
        [my getPropertiesHashMap] put [[::InputOutputTypeData::getInstance] jget NAME] $output
    }
    

    method setFile {value} {
        my variable file
        my jset file $value
        [my getPropertiesHashMap] put [[::InputOutputTypeData::getInstance] jget FILE] $file
    }
}
jregisterclass {tags.generic.GenericViewTag} ::GenericViewTag

namespace eval ::GenericViewTag {
}


