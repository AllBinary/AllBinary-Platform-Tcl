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
# package org.allbinary.business.category

if {[info object isa class ::CategoryFactoryInterface]} {
    oo::define ::CategoryFactoryInterface superclass ::JObject
} else {
oo::class create ::CategoryFactoryInterface {
    superclass ::JObject
}
}

oo::define ::CategoryFactoryInterface {
    method initDefaults_CategoryFactoryInterface {} {
    }
    method initFields_CategoryFactoryInterface {} {
        return
    }
    
    method getRootInstance {args} {
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError getRootInstance]
            return
        }
        if {[llength $args] == 1} {
            lassign $args categoryPath
        ::error [jexception AbstractMethodError getRootInstance]
            return
        }
        return [next {*}$args]
    }
    
    

    method getRootInstanceFromNode {node} {
        ::error [jexception AbstractMethodError getRootInstanceFromNode]
    }
    
    method getInstance {args} {
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface String}]} {
            lassign $args rootCategoryInterface parentCategoryInterface name
        ::error [jexception AbstractMethodError getInstance]
            return
        }
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface Node}]} {
            lassign $args rootCategoryInterface parentCategoryInterface node
        ::error [jexception AbstractMethodError getInstance]
            return
        }
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface HashMap}]} {
            lassign $args rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap
        ::error [jexception AbstractMethodError getInstance]
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.business.category.CategoryFactoryInterface} ::CategoryFactoryInterface

namespace eval ::CategoryFactoryInterface {
}


