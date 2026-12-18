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
# package org.allbinary.business.category.store.theme

if {[info object isa class ::StoreThemeCategoriesView]} {
    oo::define ::StoreThemeCategoriesView superclass ::JObject
} else {
oo::class create ::StoreThemeCategoriesView {
    superclass ::JObject
}
}

oo::define ::StoreThemeCategoriesView {
    method initDefaults_StoreThemeCategoriesView {} {
        my variable categoryInterface
        set categoryInterface {}
    }
    method initFields_StoreThemeCategoriesView {} {
        
        return
    }
    
    constructor {categoryInterface} {
        my initDefaults_StoreThemeCategoriesView
        next
        my jset categoryInterface $categoryInterface
    }
    

    method toXmlNode {document} {
        my variable categoryInterface
        set node [[::StoreThemeCategoryView new $categoryInterface] toXmlNode $document]
        set childArray [[$categoryInterface getChildNodes] toArray]
        set size [$childArray length]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set childCategoryInterface [$childArray get $i]
            set childCategoryNode [[::StoreThemeCategoriesView new $childCategoryInterface] toXmlNode $document]
            $node appendChild $childCategoryNode
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.category.store.theme.StoreThemeCategoriesView} ::StoreThemeCategoriesView {::DomNodeInterface}

namespace eval ::StoreThemeCategoriesView {
}


