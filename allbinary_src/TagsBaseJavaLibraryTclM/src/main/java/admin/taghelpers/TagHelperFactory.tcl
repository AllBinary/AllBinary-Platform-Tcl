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

if {[info object isa class ::TagHelperFactory]} {
    oo::define ::TagHelperFactory superclass ::JObject
} else {
oo::class create ::TagHelperFactory {
    superclass ::JObject
}
}

oo::define ::TagHelperFactory {
    method initDefaults_TagHelperFactory {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_TagHelperFactory {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_TagHelperFactory
        next
        my initFields_TagHelperFactory
    }
    

    method getInstance {hashMap pageContext} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {admin.taghelpers.TagHelperFactory} ::TagHelperFactory {::TagHelperFactoryInterface}

namespace eval ::TagHelperFactory {
}


