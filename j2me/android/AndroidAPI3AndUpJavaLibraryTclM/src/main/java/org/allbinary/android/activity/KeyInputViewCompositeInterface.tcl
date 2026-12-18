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

if {[info object isa class ::KeyInputViewCompositeInterface]} {
    oo::define ::KeyInputViewCompositeInterface superclass ::JObject
} else {
oo::class create ::KeyInputViewCompositeInterface {
    superclass ::JObject
}
}

oo::define ::KeyInputViewCompositeInterface {
    method initDefaults_KeyInputViewCompositeInterface {} {
    }
    method initFields_KeyInputViewCompositeInterface {} {
        return
    }
    

    method setKeyInputView {keyInputView} {
        ::error [jexception AbstractMethodError setKeyInputView]
    }
}
jregisterclass {org.allbinary.android.activity.KeyInputViewCompositeInterface} ::KeyInputViewCompositeInterface {::ViewCompositeInterface}

namespace eval ::KeyInputViewCompositeInterface {
}


