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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreThemeCategoryPathView}

if {[info object isa class ::StoreThemeCategoryPathValidationView]} {
    oo::define ::StoreThemeCategoryPathValidationView superclass ::StoreThemeCategoryPathView
} else {
oo::class create ::StoreThemeCategoryPathValidationView {
    superclass ::StoreThemeCategoryPathView
}
}

oo::define ::StoreThemeCategoryPathValidationView {
    method initDefaults_StoreThemeCategoryPathValidationView {} {
    }
    method initFields_StoreThemeCategoryPathValidationView {} {
        return
    }
    
    constructor {categoryInterface} {
        next $categoryInterface
    }
    

    method isValid {} {
        return true
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        return "Error"
    }
}
jregisterclass {org.allbinary.business.category.store.theme.StoreThemeCategoryPathValidationView} ::StoreThemeCategoryPathValidationView {::ValidationInterface}

namespace eval ::StoreThemeCategoryPathValidationView {
}


