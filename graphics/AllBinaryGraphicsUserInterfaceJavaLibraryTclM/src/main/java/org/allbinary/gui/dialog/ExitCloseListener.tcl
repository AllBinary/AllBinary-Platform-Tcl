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

if {[info object isa class ::ExitCloseListener]} {
    oo::define ::ExitCloseListener superclass ::JObject
} else {
oo::class create ::ExitCloseListener {
    superclass ::JObject
}
}

oo::define ::ExitCloseListener {
    method initDefaults_ExitCloseListener {} {
    }
    method initFields_ExitCloseListener {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method onClose {} {
        ::System::exit [expr {-1}]
    }
}
jregisterclass {org.allbinary.gui.dialog.ExitCloseListener} ::ExitCloseListener {::CloseJDialogListenerInterface}

namespace eval ::ExitCloseListener {
}


