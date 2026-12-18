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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreThemeCategoryView}

if {[info object isa class ::StoreThemeCategoryValidationView]} {
    oo::define ::StoreThemeCategoryValidationView superclass ::StoreThemeCategoryView
} else {
oo::class create ::StoreThemeCategoryValidationView {
    superclass ::StoreThemeCategoryView
}
}

oo::define ::StoreThemeCategoryValidationView {
    method initDefaults_StoreThemeCategoryValidationView {} {
    }
    method initFields_StoreThemeCategoryValidationView {} {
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
jregisterclass {org.allbinary.business.category.store.theme.StoreThemeCategoryValidationView} ::StoreThemeCategoryValidationView {::ValidationInterface}

namespace eval ::StoreThemeCategoryValidationView {
}


