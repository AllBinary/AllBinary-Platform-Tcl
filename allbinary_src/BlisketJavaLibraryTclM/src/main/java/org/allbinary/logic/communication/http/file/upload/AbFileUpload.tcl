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
# package org.allbinary.logic.communication.http.file.upload
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::FileUpload}

if {[info object isa class ::AbFileUpload]} {
    oo::define ::AbFileUpload superclass ::FileUpload
} else {
oo::class create ::AbFileUpload {
    superclass ::FileUpload
}
}

oo::define ::AbFileUpload {
    method initDefaults_AbFileUpload {} {
    }
    method initFields_AbFileUpload {} {
        return
    }
    
    constructor {fileItemFactory} {
        next $fileItemFactory
    }
    

    method getItemIterator {request} {
        return [my [jsupermethod [self class] getItemIterator] [::ServletRequestContext new $request]]
    }
}
jregisterclass {org.allbinary.logic.communication.http.file.upload.AbFileUpload} ::AbFileUpload

namespace eval ::AbFileUpload {
}


