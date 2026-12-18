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

if {[info object isa class ::CategoriesView]} {
    oo::define ::CategoriesView superclass ::JObject
} else {
oo::class create ::CategoriesView {
    superclass ::JObject
}
}

oo::define ::CategoriesView {
    method initDefaults_CategoriesView {} {
        my variable categoryInterface
        set categoryInterface {}
    }
    method initFields_CategoriesView {} {
        
        return
    }
    
    constructor {categoryInterface} {
        my initDefaults_CategoriesView
        next
        my jset categoryInterface $categoryInterface
    }
    

    method toXmlNode {document} {
        my variable categoryInterface
        set node [[::CategoryView new $categoryInterface] toXmlNode $document]
        set childArray [[$categoryInterface getChildNodes] toArray]
        set size [$childArray length]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set childCategoryInterface [$childArray get $i]
            set childCategoryNode [[::CategoriesView new $childCategoryInterface] toXmlNode $document]
            $node appendChild $childCategoryNode
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.category.CategoriesView} ::CategoriesView {::DomNodeInterface}

namespace eval ::CategoriesView {
}


