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

if {[info object isa class ::ProgressActivityInterface]} {
    oo::define ::ProgressActivityInterface superclass ::JObject
} else {
oo::class create ::ProgressActivityInterface {
    superclass ::JObject
}
}

oo::define ::ProgressActivityInterface {
    method initDefaults_ProgressActivityInterface {} {
    }
    method initFields_ProgressActivityInterface {} {
        return
    }
    

    method runOnUiThread {action} {
        ::error [jexception AbstractMethodError runOnUiThread]
    }
    

    method onDismissTitleProgressBar {} {
        ::error [jexception AbstractMethodError onDismissTitleProgressBar]
    }
    

    method onShowTitleProgressBar {value indeterminate} {
        ::error [jexception AbstractMethodError onShowTitleProgressBar]
    }
    

    method onTitleProgressBarSetProgress {value} {
        ::error [jexception AbstractMethodError onTitleProgressBarSetProgress]
    }
}
jregisterclass {org.allbinary.android.activity.ProgressActivityInterface} ::ProgressActivityInterface

namespace eval ::ProgressActivityInterface {
}


