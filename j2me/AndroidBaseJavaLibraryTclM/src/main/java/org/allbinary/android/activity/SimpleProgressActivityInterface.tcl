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

if {[info object isa class ::SimpleProgressActivityInterface]} {
    oo::define ::SimpleProgressActivityInterface superclass ::JObject
} else {
oo::class create ::SimpleProgressActivityInterface {
    superclass ::JObject
}
}

oo::define ::SimpleProgressActivityInterface {
    method initDefaults_SimpleProgressActivityInterface {} {
    }
    method initFields_SimpleProgressActivityInterface {} {
        return
    }
    

    method runOnUiThread {action} {
        ::error [jexception AbstractMethodError runOnUiThread]
    }
    

    method onSetProgress {value text} {
        ::error [jexception AbstractMethodError onSetProgress]
    }
    

    method onDismissProgress {animationSequence} {
        ::error [jexception AbstractMethodError onDismissProgress]
    }
    

    method onShowProgress {indeterminate animationSequence} {
        ::error [jexception AbstractMethodError onShowProgress]
    }
}
jregisterclass {org.allbinary.android.activity.SimpleProgressActivityInterface} ::SimpleProgressActivityInterface

namespace eval ::SimpleProgressActivityInterface {
}


