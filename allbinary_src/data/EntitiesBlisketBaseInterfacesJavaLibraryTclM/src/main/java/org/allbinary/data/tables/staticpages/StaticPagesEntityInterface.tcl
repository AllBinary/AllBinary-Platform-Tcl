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
# package org.allbinary.data.tables.staticpages

if {[info object isa class ::StaticPagesEntityInterface]} {
    oo::define ::StaticPagesEntityInterface superclass ::JObject
} else {
oo::class create ::StaticPagesEntityInterface {
    superclass ::JObject
}
}

oo::define ::StaticPagesEntityInterface {
    method initDefaults_StaticPagesEntityInterface {} {
    }
    method initFields_StaticPagesEntityInterface {} {
        return
    }
    

    method getFile {store keywords} {
        ::error [jexception AbstractMethodError getFile]
    }
    

    method delete {value} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.staticpages.StaticPagesEntityInterface} ::StaticPagesEntityInterface {::BasicDataTableInterface}

namespace eval ::StaticPagesEntityInterface {
}


