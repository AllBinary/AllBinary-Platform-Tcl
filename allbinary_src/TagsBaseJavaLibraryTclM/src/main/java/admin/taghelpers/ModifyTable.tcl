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
# package admin.taghelpers

if {[info object isa class ::ModifyTable]} {
    oo::define ::ModifyTable superclass ::JObject
} else {
oo::class create ::ModifyTable {
    superclass ::JObject
}
}

oo::define ::ModifyTable {
    method initDefaults_ModifyTable {} {
        my variable commonStrings tagStrings
        set commonStrings {}
        set tagStrings {}
    }
    method initFields_ModifyTable {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset tagStrings [::TagStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_ModifyTable
        next
        my initFields_ModifyTable
    }
    

    method insert {} {
        ::error [jexception RuntimeException {}]
    }
    

    method delete {} {
        ::error [jexception RuntimeException {}]
    }
    

    method update {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {admin.taghelpers.ModifyTable} ::ModifyTable {::ModifyTableInterface}

namespace eval ::ModifyTable {
}


