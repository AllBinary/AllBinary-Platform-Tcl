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
# package org.allbinary.logic.communication.http
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DefaultFileItemFactory}

if {[info object isa class ::AbFileItemFactory]} {
    oo::define ::AbFileItemFactory superclass ::DefaultFileItemFactory
} else {
oo::class create ::AbFileItemFactory {
    superclass ::DefaultFileItemFactory
}
}

oo::define ::AbFileItemFactory {
    method initDefaults_AbFileItemFactory {} {
    }
    method initFields_AbFileItemFactory {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.http.AbFileItemFactory} ::AbFileItemFactory

namespace eval ::AbFileItemFactory {
}


