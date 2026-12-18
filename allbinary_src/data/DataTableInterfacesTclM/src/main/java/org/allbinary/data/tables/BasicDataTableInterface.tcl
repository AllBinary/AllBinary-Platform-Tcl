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
# package org.allbinary.data.tables

if {[info object isa class ::BasicDataTableInterface]} {
    oo::define ::BasicDataTableInterface superclass ::JObject
} else {
oo::class create ::BasicDataTableInterface {
    superclass ::JObject
}
}

oo::define ::BasicDataTableInterface {
    method initDefaults_BasicDataTableInterface {} {
    }
    method initFields_BasicDataTableInterface {} {
        return
    }
    

    method createTable {} {
        ::error [jexception AbstractMethodError createTable]
    }
    

    method dropTable {} {
        ::error [jexception AbstractMethodError dropTable]
    }
}
jregisterclass {org.allbinary.data.tables.BasicDataTableInterface} ::BasicDataTableInterface

namespace eval ::BasicDataTableInterface {
}


