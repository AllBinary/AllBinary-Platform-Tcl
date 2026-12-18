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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CategoryView}

if {[info object isa class ::StoreThemeCategoryView]} {
    oo::define ::StoreThemeCategoryView superclass ::CategoryView
} else {
oo::class create ::StoreThemeCategoryView {
    superclass ::CategoryView
}
}

oo::define ::StoreThemeCategoryView {
    method initDefaults_StoreThemeCategoryView {} {
    }
    method initFields_StoreThemeCategoryView {} {
        return
    }
    
    constructor {categoryInterface} {
        next $categoryInterface
    }
    

    method toXmlNode {document} {
        set node [my [jsupermethod [self class] toXmlNode] $document]
        set storeThemeCategoryInterface [my getCategoryInterface]
        set themeValidationArray [[$storeThemeCategoryInterface getThemes] toArray]
        ::Arrays::sort $themeValidationArray [::ThemeComparator new]
        set size [$themeValidationArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set themeValidation [$themeValidationArray get $index]
            $node appendChild [$themeValidation toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.category.store.theme.StoreThemeCategoryView} ::StoreThemeCategoryView {::DomNodeInterface}

namespace eval ::StoreThemeCategoryView {
}


