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

if {[info object isa class ::CloseJDialogListenerInterface]} {
    oo::define ::CloseJDialogListenerInterface superclass ::JObject
} else {
oo::class create ::CloseJDialogListenerInterface {
    superclass ::JObject
}
}

oo::define ::CloseJDialogListenerInterface {
    method initDefaults_CloseJDialogListenerInterface {} {
    }
    method initFields_CloseJDialogListenerInterface {} {
        return
    }
    

    method onClose {} {
        ::error [jexception AbstractMethodError onClose]
    }
}
jregisterclass {org.allbinary.gui.dialog.CloseJDialogListenerInterface} ::CloseJDialogListenerInterface

namespace eval ::CloseJDialogListenerInterface {
}


