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

if {[info object isa class ::NullProgressActivity]} {
    oo::define ::NullProgressActivity superclass ::JObject
} else {
oo::class create ::NullProgressActivity {
    superclass ::JObject
}
}

oo::define ::NullProgressActivity {
    method initDefaults_NullProgressActivity {} {
    }
    method initFields_NullProgressActivity {} {
        return
    }

    constructor {} {
        next
    }
    

    method runOnUiThread {action} {
    }
    

    method onDismissTitleProgressBar {} {
    }
    

    method onShowTitleProgressBar {value indeterminate} {
    }
    

    method onTitleProgressBarSetProgress {value} {
    }
}
jregisterclass {org.allbinary.android.activity.NullProgressActivity} ::NullProgressActivity {::ProgressActivityInterface}

namespace eval ::NullProgressActivity {
    variable NULL_PROGRESS_ACTIVITYValue {}
    variable NULL_PROGRESS_ACTIVITYSet 0
    proc staticGet_NULL_PROGRESS_ACTIVITY {} {
        variable NULL_PROGRESS_ACTIVITYValue
        variable NULL_PROGRESS_ACTIVITYSet
        if {!$NULL_PROGRESS_ACTIVITYSet} {
            set NULL_PROGRESS_ACTIVITYSet 1
            set NULL_PROGRESS_ACTIVITYValue [::NullProgressActivity new]
        }
        return $NULL_PROGRESS_ACTIVITYValue
    }
    proc staticSet_NULL_PROGRESS_ACTIVITY {value} {
        variable NULL_PROGRESS_ACTIVITYValue
        variable NULL_PROGRESS_ACTIVITYSet
        set NULL_PROGRESS_ACTIVITYSet 1
        set NULL_PROGRESS_ACTIVITYValue $value
    }
}


