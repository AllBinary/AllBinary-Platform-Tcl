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
# package org.allbinary.gui.swing.workers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SwingWorker}

if {[info object isa class ::JListSwingWorker]} {
    oo::define ::JListSwingWorker superclass ::SwingWorker
} else {
oo::class create ::JListSwingWorker {
    superclass ::SwingWorker
}
}

oo::define ::JListSwingWorker {
    method initDefaults_JListSwingWorker {} {
        my variable jList listModel
        set jList {}
        set listModel {}
    }
    method initFields_JListSwingWorker {} {
        
        
        return
    }
    
    constructor {jList listModel} {
        my initDefaults_JListSwingWorker
        next
        my setJList $jList
        my setListModel $listModel
    }
    

    method doInBackground {} {
        return {}
    }
    

    method done {} {
        [my getJList] setModel [my getListModel]
    }
    

    method getJList {} {
        return [my jget jList]
    }
    

    method setJList {jList} {
        my jset jList $jList
    }
    

    method getListModel {} {
        return [my jget listModel]
    }
    

    method setListModel {listModel} {
        my jset listModel $listModel
    }
}
jregisterclass {org.allbinary.gui.swing.workers.JListSwingWorker} ::JListSwingWorker

namespace eval ::JListSwingWorker {
}


