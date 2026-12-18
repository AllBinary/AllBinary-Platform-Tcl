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
# package org.allbinary.data.tables.log

if {[info object isa class ::LogTableEntityInterface]} {
    oo::define ::LogTableEntityInterface superclass ::JObject
} else {
oo::class create ::LogTableEntityInterface {
    superclass ::JObject
}
}

oo::define ::LogTableEntityInterface {
    method initDefaults_LogTableEntityInterface {} {
    }
    method initFields_LogTableEntityInterface {} {
        return
    }
    

    method deleteWhere {key value} {
        ::error [jexception AbstractMethodError deleteWhere]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
}
jregisterclass {org.allbinary.data.tables.log.LogTableEntityInterface} ::LogTableEntityInterface {::BasicDataTableInterface}

namespace eval ::LogTableEntityInterface {
}


