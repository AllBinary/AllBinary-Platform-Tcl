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

if {[info object isa class ::CategoryData]} {
    oo::define ::CategoryData superclass ::JObject
} else {
oo::class create ::CategoryData {
    superclass ::JObject
}
}

oo::define ::CategoryData {
    method initDefaults_CategoryData {} {
        my variable PARENT NAME PATH LABEL VIEW LEVEL REQUEST ROOTCATEGORY UNCRYPTED_EXTENSION ENCRYPTED_EXTENSION
        set PARENT {}
        set NAME {}
        set PATH {}
        set LABEL {}
        set VIEW {}
        set LEVEL {}
        set REQUEST {}
        set ROOTCATEGORY {}
        set UNCRYPTED_EXTENSION {}
        set ENCRYPTED_EXTENSION {}
    }
    method initFields_CategoryData {} {
        my jset PARENT "CATEGORY_PARENT"
        my jset NAME "CATEGORY_NAME"
        my jset PATH "CATEGORY_PATH"
        my jset LABEL "CATEGORY_LABEL"
        my jset VIEW "CATEGORY_VIEW_CATEGORY"
        my jset LEVEL "CATEGORY_LEVEL"
        my jset REQUEST "request"
        my jset ROOTCATEGORY "Category"
        my jset UNCRYPTED_EXTENSION [[::CommonDataFileStrings::getInstance] jget UNCRYPTED_EXTENSION]
        my jset ENCRYPTED_EXTENSION [[::CommonDataFileStrings::getInstance] jget ENCRYPTED_EXTENSION]
        return
    }
    
    
    constructor {} {
        my initDefaults_CategoryData
        next
        my initFields_CategoryData
    }
}
jregisterclass {org.allbinary.business.category.CategoryData} ::CategoryData

namespace eval ::CategoryData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CategoryData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::CategoryData::staticGet_instance]
    }
}


