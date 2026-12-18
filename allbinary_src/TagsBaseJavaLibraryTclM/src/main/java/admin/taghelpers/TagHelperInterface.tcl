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

if {[info object isa class ::TagHelperInterface]} {
    oo::define ::TagHelperInterface superclass ::JObject
} else {
oo::class create ::TagHelperInterface {
    superclass ::JObject
}
}

oo::define ::TagHelperInterface {
    method initDefaults_TagHelperInterface {} {
    }
    method initFields_TagHelperInterface {} {
        return
    }
}
jregisterclass {admin.taghelpers.TagHelperInterface} ::TagHelperInterface

namespace eval ::TagHelperInterface {
}


