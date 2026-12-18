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
# package org.allbinary.business.category.hierarchy

if {[info object isa class ::CategoryHierarchyInterface]} {
    oo::define ::CategoryHierarchyInterface superclass ::JObject
} else {
oo::class create ::CategoryHierarchyInterface {
    superclass ::JObject
}
}

oo::define ::CategoryHierarchyInterface {
    method initDefaults_CategoryHierarchyInterface {} {
    }
    method initFields_CategoryHierarchyInterface {} {
        return
    }
    

    method getLevel {} {
        ::error [jexception AbstractMethodError getLevel]
    }
    

    method getLevelString {} {
        ::error [jexception AbstractMethodError getLevelString]
    }
    

    method getRoot {} {
        ::error [jexception AbstractMethodError getRoot]
    }
    

    method getParent {} {
        ::error [jexception AbstractMethodError getParent]
    }
    

    method setLevel {level} {
        ::error [jexception AbstractMethodError setLevel]
    }
    

    method setRoot {categoryInterface} {
        ::error [jexception AbstractMethodError setRoot]
    }
    

    method setParent {categoryInterface} {
        ::error [jexception AbstractMethodError setParent]
    }
}
jregisterclass {org.allbinary.business.category.hierarchy.CategoryHierarchyInterface} ::CategoryHierarchyInterface

namespace eval ::CategoryHierarchyInterface {
}


