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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CategoryView}

if {[info object isa class ::CategoryComponent]} {
    oo::define ::CategoryComponent superclass ::CategoryView
} else {
oo::class create ::CategoryComponent {
    superclass ::CategoryView
}
}

oo::define ::CategoryComponent {
    method initDefaults_CategoryComponent {} {
        my variable NO_TYPE
        set NO_TYPE 0
    }
    method initFields_CategoryComponent {} {
        my jset NO_TYPE 0
        return
    }
    
    constructor {categoryInterface} {
        my initDefaults_CategoryComponent
        next $categoryInterface
        my initFields_CategoryComponent
    }
    

    method getTypeId {} {
        return [my jget NO_TYPE]
    }
    

    method getTransformDocumentInterface {} {
        return {}
    }
    

    method getTransformInfoInterface {} {
        return {}
    }
    

    method setTransformDocumentInterface {viewDocumentInterface} {
    }
    

    method toXmlDoc {} {
        set document [::DomDocumentHelper::create]
        $document appendChild [[::CategoryView new [my getCategoryInterface]] toXmlNode $document]
        return $document
    }
    

    method view {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.category.CategoryComponent} ::CategoryComponent {::TransformInterface}

namespace eval ::CategoryComponent {
}


