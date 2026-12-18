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
# package admin.taghelpers

if {[info object isa class ::TagHelper]} {
    oo::define ::TagHelper superclass ::JObject
} else {
oo::class create ::TagHelper {
    superclass ::JObject
}
}

oo::define ::TagHelper {
    method initDefaults_TagHelper {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_TagHelper {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_TagHelper
        next
        my initFields_TagHelper
    }
}
jregisterclass {admin.taghelpers.TagHelper} ::TagHelper {::TagHelperInterface}

namespace eval ::TagHelper {
}


