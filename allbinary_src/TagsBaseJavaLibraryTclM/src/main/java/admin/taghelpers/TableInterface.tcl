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

if {[info object isa class ::TableInterface]} {
    oo::define ::TableInterface superclass ::JObject
} else {
oo::class create ::TableInterface {
    superclass ::JObject
}
}

oo::define ::TableInterface {
    method initDefaults_TableInterface {} {
    }
    method initFields_TableInterface {} {
        return
    }
}
jregisterclass {admin.taghelpers.TableInterface} ::TableInterface {::BasicTableInterface ::ModifyTableInterface}

namespace eval ::TableInterface {
}


