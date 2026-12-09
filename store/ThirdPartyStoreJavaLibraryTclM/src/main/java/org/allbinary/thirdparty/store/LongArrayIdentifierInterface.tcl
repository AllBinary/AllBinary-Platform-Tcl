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
# package org.allbinary.thirdparty.store

if {[info object isa class ::LongArrayIdentifierInterface]} {
    oo::define ::LongArrayIdentifierInterface superclass ::JObject
} else {
oo::class create ::LongArrayIdentifierInterface {
    superclass ::JObject
}
}

oo::define ::LongArrayIdentifierInterface {
    method initDefaults_LongArrayIdentifierInterface {} {
    }
    method initFields_LongArrayIdentifierInterface {} {
        return
    }
    

    method getLongArrayIdentifier {} {
        ::error [jexception AbstractMethodError getLongArrayIdentifier]
    }
}
jregisterclass {org.allbinary.thirdparty.store.LongArrayIdentifierInterface} ::LongArrayIdentifierInterface

namespace eval ::LongArrayIdentifierInterface {
}


