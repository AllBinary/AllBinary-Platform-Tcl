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
# package org.allbinary.gui.dialog

if {[info object isa class ::FileJDialogListenerInterface]} {
    oo::define ::FileJDialogListenerInterface superclass ::JObject
} else {
oo::class create ::FileJDialogListenerInterface {
    superclass ::JObject
}
}

oo::define ::FileJDialogListenerInterface {
    method initDefaults_FileJDialogListenerInterface {} {
    }
    method initFields_FileJDialogListenerInterface {} {
        return
    }
    

    method onFiles {files} {
        ::error [jexception AbstractMethodError onFiles]
    }
}
jregisterclass {org.allbinary.gui.dialog.FileJDialogListenerInterface} ::FileJDialogListenerInterface

namespace eval ::FileJDialogListenerInterface {
}


