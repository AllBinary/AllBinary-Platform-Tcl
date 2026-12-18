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
# package org.allbinary.input.motion.button

if {[info object isa class ::BaseTouchInput]} {
    oo::define ::BaseTouchInput superclass ::JObject
} else {
oo::class create ::BaseTouchInput {
    superclass ::JObject
}
}

oo::define ::BaseTouchInput {
    method initDefaults_BaseTouchInput {} {
        my variable commonStrings basicArrayListUtil
        set commonStrings {}
        set basicArrayListUtil {}
    }
    method initFields_BaseTouchInput {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_BaseTouchInput
        next
        my initFields_BaseTouchInput
    }
    

    method getList {} {
        return [[my jget basicArrayListUtil] getImmutableInstance]
    }
    

    method toString {} {
        return [jclassname [self]]
    }
}
jregisterclass {org.allbinary.input.motion.button.BaseTouchInput} ::BaseTouchInput

namespace eval ::BaseTouchInput {
}


