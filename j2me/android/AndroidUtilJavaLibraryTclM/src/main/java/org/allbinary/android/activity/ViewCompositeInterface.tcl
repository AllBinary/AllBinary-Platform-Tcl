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
# package org.allbinary.android.activity

if {[info object isa class ::ViewCompositeInterface]} {
    oo::define ::ViewCompositeInterface superclass ::JObject
} else {
oo::class create ::ViewCompositeInterface {
    superclass ::JObject
}
}

oo::define ::ViewCompositeInterface {
    method initDefaults_ViewCompositeInterface {} {
    }
    method initFields_ViewCompositeInterface {} {
        return
    }
    

    method getRootView {} {
        ::error [jexception AbstractMethodError getRootView]
    }
    

    method getView {} {
        ::error [jexception AbstractMethodError getView]
    }
    

    method runOnUiThread {action} {
        ::error [jexception AbstractMethodError runOnUiThread]
    }
}
jregisterclass {org.allbinary.android.activity.ViewCompositeInterface} ::ViewCompositeInterface

namespace eval ::ViewCompositeInterface {
}


