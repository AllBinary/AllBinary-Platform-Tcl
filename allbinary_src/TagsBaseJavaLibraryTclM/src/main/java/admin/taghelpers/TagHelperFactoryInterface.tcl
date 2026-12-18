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
# package admin.taghelpers

if {[info object isa class ::TagHelperFactoryInterface]} {
    oo::define ::TagHelperFactoryInterface superclass ::JObject
} else {
oo::class create ::TagHelperFactoryInterface {
    superclass ::JObject
}
}

oo::define ::TagHelperFactoryInterface {
    method initDefaults_TagHelperFactoryInterface {} {
    }
    method initFields_TagHelperFactoryInterface {} {
        return
    }
    

    method getInstance {hashMap pageContext} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {admin.taghelpers.TagHelperFactoryInterface} ::TagHelperFactoryInterface

namespace eval ::TagHelperFactoryInterface {
}


