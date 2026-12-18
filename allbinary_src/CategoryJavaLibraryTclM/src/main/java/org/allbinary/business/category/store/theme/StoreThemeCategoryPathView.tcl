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

if {[info object isa class ::StoreThemeCategoryPathView]} {
    oo::define ::StoreThemeCategoryPathView superclass ::CategoryView
} else {
oo::class create ::StoreThemeCategoryPathView {
    superclass ::CategoryView
}
}

oo::define ::StoreThemeCategoryPathView {
    method initDefaults_StoreThemeCategoryPathView {} {
    }
    method initFields_StoreThemeCategoryPathView {} {
        return
    }
    
    constructor {categoryInterface} {
        next $categoryInterface
    }
    

    method toXmlNode {document} {
        set node [my [jsupermethod [self class] toXmlNode] $document]
        set storeThemeCategoryInterface [my getCategoryInterface]
        set themeArray [[$storeThemeCategoryInterface getThemes] toArray]
        set size [$themeArray length]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set themeValidation [$themeArray get $i]
            set domNodeInterface [::ThemePropertiesView new $themeValidation]
            $node appendChild [$domNodeInterface toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.category.store.theme.StoreThemeCategoryPathView} ::StoreThemeCategoryPathView {::DomNodeInterface}

namespace eval ::StoreThemeCategoryPathView {
}


