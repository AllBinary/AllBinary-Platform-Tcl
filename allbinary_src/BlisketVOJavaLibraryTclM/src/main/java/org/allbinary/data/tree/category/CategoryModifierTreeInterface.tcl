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

if {[info object isa class ::CategoryModifierTreeInterface]} {
    oo::define ::CategoryModifierTreeInterface superclass ::JObject
} else {
oo::class create ::CategoryModifierTreeInterface {
    superclass ::JObject
}
}

oo::define ::CategoryModifierTreeInterface {
    method initDefaults_CategoryModifierTreeInterface {} {
    }
    method initFields_CategoryModifierTreeInterface {} {
        return
    }
    

    method insert {parentCategoryInterface newChildCategoryInterface} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method delete {parentCategoryInterface newChildCategoryInterface} {
        ::error [jexception AbstractMethodError delete]
    }
}
jregisterclass {org.allbinary.data.tree.category.CategoryModifierTreeInterface} ::CategoryModifierTreeInterface

namespace eval ::CategoryModifierTreeInterface {
}


