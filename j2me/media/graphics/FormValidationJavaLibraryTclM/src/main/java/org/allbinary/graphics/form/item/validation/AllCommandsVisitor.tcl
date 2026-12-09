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
# package org.allbinary.graphics.form.item.validation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Visitor}

if {[info object isa class ::AllCommandsVisitor]} {
    oo::define ::AllCommandsVisitor superclass ::Visitor
} else {
oo::class create ::AllCommandsVisitor {
    superclass ::Visitor
}
}

oo::define ::AllCommandsVisitor {
    method initDefaults_AllCommandsVisitor {} {
    }
    method initFields_AllCommandsVisitor {} {
        return
    }
    
    constructor {} {
        my initDefaults_AllCommandsVisitor
        next
        my initFields_AllCommandsVisitor
    }
    

    method visit {anyType} {
        return [[::BooleanFactory::getInstance] jget TRUE]
    }
}
jregisterclass {org.allbinary.graphics.form.item.validation.AllCommandsVisitor} ::AllCommandsVisitor

namespace eval ::AllCommandsVisitor {
}


