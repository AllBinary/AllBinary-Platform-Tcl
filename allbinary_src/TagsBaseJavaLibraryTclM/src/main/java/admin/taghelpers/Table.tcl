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

if {[info object isa class ::Table]} {
    oo::define ::Table superclass ::JObject
} else {
oo::class create ::Table {
    superclass ::JObject
}
}

oo::define ::Table {
    method initDefaults_Table {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_Table {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_Table
        next
        my initFields_Table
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
jregisterclass {admin.taghelpers.Table} ::Table {::TableInterface}

namespace eval ::Table {
}


