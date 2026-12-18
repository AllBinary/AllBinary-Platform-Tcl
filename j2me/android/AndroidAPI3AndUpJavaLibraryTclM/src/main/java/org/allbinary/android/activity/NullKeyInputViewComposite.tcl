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
# package org.allbinary.android.activity

if {[info object isa class ::NullKeyInputViewComposite]} {
    oo::define ::NullKeyInputViewComposite superclass ::JObject
} else {
oo::class create ::NullKeyInputViewComposite {
    superclass ::JObject
}
}

oo::define ::NullKeyInputViewComposite {
    method initDefaults_NullKeyInputViewComposite {} {
    }
    method initFields_NullKeyInputViewComposite {} {
        return
    }

    constructor {} {
        next
    }
    

    method setKeyInputView {keyInputView} {
    }
    

    method getRootView {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getView {} {
        ::error [jexception RuntimeException {}]
    }
    

    method runOnUiThread {action} {
    }
}
jregisterclass {org.allbinary.android.activity.NullKeyInputViewComposite} ::NullKeyInputViewComposite {::KeyInputViewCompositeInterface}

namespace eval ::NullKeyInputViewComposite {
    variable NULL_KEY_INPUT_VIEW_COMPOSITEValue {}
    variable NULL_KEY_INPUT_VIEW_COMPOSITESet 0
    proc staticGet_NULL_KEY_INPUT_VIEW_COMPOSITE {} {
        variable NULL_KEY_INPUT_VIEW_COMPOSITEValue
        variable NULL_KEY_INPUT_VIEW_COMPOSITESet
        if {!$NULL_KEY_INPUT_VIEW_COMPOSITESet} {
            set NULL_KEY_INPUT_VIEW_COMPOSITESet 1
            set NULL_KEY_INPUT_VIEW_COMPOSITEValue [::NullKeyInputViewComposite new]
        }
        return $NULL_KEY_INPUT_VIEW_COMPOSITEValue
    }
    proc staticSet_NULL_KEY_INPUT_VIEW_COMPOSITE {value} {
        variable NULL_KEY_INPUT_VIEW_COMPOSITEValue
        variable NULL_KEY_INPUT_VIEW_COMPOSITESet
        set NULL_KEY_INPUT_VIEW_COMPOSITESet 1
        set NULL_KEY_INPUT_VIEW_COMPOSITEValue $value
    }
}


