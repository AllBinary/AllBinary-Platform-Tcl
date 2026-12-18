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
# package admin.taghelpers

if {[info object isa class ::BasicTableInterface]} {
    oo::define ::BasicTableInterface superclass ::JObject
} else {
oo::class create ::BasicTableInterface {
    superclass ::JObject
}
}

oo::define ::BasicTableInterface {
    method initDefaults_BasicTableInterface {} {
    }
    method initFields_BasicTableInterface {} {
        return
    }
    

    method drop {} {
        ::error [jexception AbstractMethodError drop]
    }
    

    method create {} {
        ::error [jexception AbstractMethodError create]
    }
    

    method restore {} {
        ::error [jexception AbstractMethodError restore]
    }
    

    method backup {} {
        ::error [jexception AbstractMethodError backup]
    }
}
jregisterclass {admin.taghelpers.BasicTableInterface} ::BasicTableInterface

namespace eval ::BasicTableInterface {
}


