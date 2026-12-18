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
# package org.allbinary.android.view

if {[info object isa class ::BaseViewWrapper]} {
    oo::define ::BaseViewWrapper superclass ::JObject
} else {
oo::class create ::BaseViewWrapper {
    superclass ::JObject
}
}

oo::define ::BaseViewWrapper {
    method initDefaults_BaseViewWrapper {} {
    }
    method initFields_BaseViewWrapper {} {
        return
    }

    constructor {} {
        next
    }
    

    method invalidate {} {
    }
    

    method postInvalidate {} {
    }
}
jregisterclass {org.allbinary.android.view.BaseViewWrapper} ::BaseViewWrapper

namespace eval ::BaseViewWrapper {
    variable NULL_VIEW_WRAPPERValue {}
    variable NULL_VIEW_WRAPPERSet 0
    proc staticGet_NULL_VIEW_WRAPPER {} {
        variable NULL_VIEW_WRAPPERValue
        variable NULL_VIEW_WRAPPERSet
        if {!$NULL_VIEW_WRAPPERSet} {
            set NULL_VIEW_WRAPPERSet 1
            set NULL_VIEW_WRAPPERValue [::BaseViewWrapper new]
        }
        return $NULL_VIEW_WRAPPERValue
    }
    proc staticSet_NULL_VIEW_WRAPPER {value} {
        variable NULL_VIEW_WRAPPERValue
        variable NULL_VIEW_WRAPPERSet
        set NULL_VIEW_WRAPPERSet 1
        set NULL_VIEW_WRAPPERValue $value
    }
}


