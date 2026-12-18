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

if {[info object isa class ::BasicTable]} {
    oo::define ::BasicTable superclass ::JObject
} else {
oo::class create ::BasicTable {
    superclass ::JObject
}
}

oo::define ::BasicTable {
    method initDefaults_BasicTable {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_BasicTable {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_BasicTable
        next
        my initFields_BasicTable
    }
    

    method drop {} {
        ::error [jexception RuntimeException {}]
    }
    

    method create {} {
        ::error [jexception RuntimeException {}]
    }
    

    method restore {} {
        ::error [jexception RuntimeException {}]
    }
    

    method backup {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {admin.taghelpers.BasicTable} ::BasicTable {::BasicTableInterface}

namespace eval ::BasicTable {
}


