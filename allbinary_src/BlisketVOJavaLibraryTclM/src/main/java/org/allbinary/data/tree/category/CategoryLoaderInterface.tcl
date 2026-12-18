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
# package org.allbinary.data.tree.category

if {[info object isa class ::CategoryLoaderInterface]} {
    oo::define ::CategoryLoaderInterface superclass ::JObject
} else {
oo::class create ::CategoryLoaderInterface {
    superclass ::JObject
}
}

oo::define ::CategoryLoaderInterface {
    method initDefaults_CategoryLoaderInterface {} {
    }
    method initFields_CategoryLoaderInterface {} {
        return
    }
    

    method getDoc {categoryInterface} {
        ::error [jexception AbstractMethodError getDoc]
    }
    

    method get {categoryInterface} {
        ::error [jexception AbstractMethodError get]
    }
    

    method getAll {categoryInterface} {
        ::error [jexception AbstractMethodError getAll]
    }
}
jregisterclass {org.allbinary.data.tree.category.CategoryLoaderInterface} ::CategoryLoaderInterface {::CategoryModifierTreeInterface}

namespace eval ::CategoryLoaderInterface {
}


