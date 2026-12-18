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
# package admin.tags

if {[info object isa class ::AbTagData]} {
    oo::define ::AbTagData superclass ::JObject
} else {
oo::class create ::AbTagData {
    superclass ::JObject
}
}

oo::define ::AbTagData {
    method initDefaults_AbTagData {} {
    }
    method initFields_AbTagData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {admin.tags.AbTagData} ::AbTagData

namespace eval ::AbTagData {
    variable PARENTValue {}
    variable PARENTSet 0
    proc staticGet_PARENT {} {
        variable PARENTValue
        variable PARENTSet
        if {!$PARENTSet} {
            set PARENTSet 1
            set PARENTValue "TAG_PARENT"
        }
        return $PARENTValue
    }
    proc staticSet_PARENT {value} {
        variable PARENTValue
        variable PARENTSet
        set PARENTSet 1
        set PARENTValue $value
    }
}


