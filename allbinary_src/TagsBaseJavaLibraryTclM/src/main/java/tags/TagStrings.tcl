# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::TagStrings]} {
    oo::define ::TagStrings superclass ::JObject
} else {
oo::class create ::TagStrings {
    superclass ::JObject
}
}

oo::define ::TagStrings {
    method initDefaults_TagStrings {} {
        my variable DO_START_TAG
        set DO_START_TAG {}
    }
    method initFields_TagStrings {} {
        my jset DO_START_TAG "doStartTag"
        return
    }

    constructor {} {
        my initDefaults_TagStrings
        next
        my initFields_TagStrings
    }
    
}
jregisterclass {tags.TagStrings} ::TagStrings

namespace eval ::TagStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TagStrings new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TagStrings::staticGet_instance]
    }
}


