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

if {[info object isa class ::ModifyTableInterface]} {
    oo::define ::ModifyTableInterface superclass ::JObject
} else {
oo::class create ::ModifyTableInterface {
    superclass ::JObject
}
}

oo::define ::ModifyTableInterface {
    method initDefaults_ModifyTableInterface {} {
    }
    method initFields_ModifyTableInterface {} {
        return
    }
    

    method insert {} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method delete {} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method update {} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {admin.taghelpers.ModifyTableInterface} ::ModifyTableInterface

namespace eval ::ModifyTableInterface {
}


