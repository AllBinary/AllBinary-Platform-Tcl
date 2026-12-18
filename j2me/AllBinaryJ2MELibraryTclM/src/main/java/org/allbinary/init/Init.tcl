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
# package org.allbinary.init

if {[info object isa class ::Init]} {
    oo::define ::Init superclass ::JObject
} else {
oo::class create ::Init {
    superclass ::JObject
}
}

oo::define ::Init {
    method initDefaults_Init {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_Init {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_Init
        next
        my initFields_Init
    }
    

    method init {} {
    }
}
jregisterclass {org.allbinary.init.Init} ::Init {::InitInterface}

namespace eval ::Init {
}


