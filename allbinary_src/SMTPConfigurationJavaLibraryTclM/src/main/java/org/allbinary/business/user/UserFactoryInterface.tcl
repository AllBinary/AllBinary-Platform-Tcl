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
# package org.allbinary.business.user

if {[info object isa class ::UserFactoryInterface]} {
    oo::define ::UserFactoryInterface superclass ::JObject
} else {
oo::class create ::UserFactoryInterface {
    superclass ::JObject
}
}

oo::define ::UserFactoryInterface {
    method initDefaults_UserFactoryInterface {} {
    }
    method initFields_UserFactoryInterface {} {
        return
    }
    

    method getInstance {hashMap} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.business.user.UserFactoryInterface} ::UserFactoryInterface {::Serializable}

namespace eval ::UserFactoryInterface {
}


