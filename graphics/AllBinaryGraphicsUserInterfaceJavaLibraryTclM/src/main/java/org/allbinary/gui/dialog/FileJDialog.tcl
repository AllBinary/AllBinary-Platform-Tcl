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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JDialog ::ARunnable}

if {[info object isa class ::FileJDialog]} {
    oo::define ::FileJDialog superclass ::JDialog
} else {
oo::class create ::FileJDialog {
    superclass ::JDialog
}
}

oo::define ::FileJDialog {
    method initDefaults_FileJDialog {} {
        my variable logUtil finishedListenerInterface jFileChooser1
        set logUtil {}
        set finishedListenerInterface {}
        set jFileChooser1 {}
    }
    method initFields_FileJDialog {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_FileJDialog
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_FileJDialog_1 {*}$jctorArgs]
                next 
                my initFields_FileJDialog
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs parent modal
                lappend jctorCalls [list jctor_FileJDialog_2 {*}$jctorArgs]
                next $parent $modal
                my initFields_FileJDialog
                break
            }
            ::error "No matching FileJDialog constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_FileJDialog_1 {} {
        
        my initComponents
        [my getJFileChooser1] setMultiSelectionEnabled true
    }
    
    method jctor_FileJDialog_2 {parent modal} {
        
        my initComponents
        [my getJFileChooser1] setMultiSelectionEnabled true
    }
    

    method addFinishedListener {finishedListenerInterface} {
        my jset finishedListenerInterface $finishedListenerInterface
    }
    

    method initComponents {} {
        my variable jFileChooser1
        my jset jFileChooser1 [::JFileChooser new]
        my setDefaultCloseOperation [::WindowConstants::staticGet_DISPOSE_ON_CLOSE]
        $jFileChooser1 addActionListener [::FileJDialog_FileJDialog_Anon_initComponents_1 new [self]]
        set layout [::GroupLayout new [my getContentPane]]
        [my getContentPane] setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [::GroupLayout::staticGet_TRAILING] [[[[$layout createSequentialGroup] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] add $jFileChooser1 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap]]
        $layout setVerticalGroup [[$layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[$layout createSequentialGroup] addContainerGap] add $jFileChooser1 [::GroupLayout::staticGet_PREFERRED_SIZE] 357 [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        my pack
    }
    

    method jFileChooser1ActionPerformed {evt} {
        [my jget logUtil] putF [string cat "Starting Action Command: " [jstr [$evt getActionCommand]]] [self] "ActionPerformed"
        set files [[my getJFileChooser1] getSelectedFiles]
        if {[expr {[$evt getActionCommand] == [[my getJFileChooser1] jget CANCEL_SELECTION]}]} {
            my setVisible false
        }
        if {[expr {[$evt getActionCommand] == [[my getJFileChooser1] jget APPROVE_SELECTION]}]} {
            if {[expr {[expr {$files ne {}}] && [expr {[$files length] > 0}]}]} {
                [my jget finishedListenerInterface] onFiles $files
            }
        }
    }
    
    

    method getJFileChooser1 {} {
        return [my jget jFileChooser1]
    }
    

    method setJFileChooser1 {jFileChooser1} {
        my jset jFileChooser1 $jFileChooser1
    }
}
jregisterclass {org.allbinary.gui.dialog.FileJDialog} ::FileJDialog

namespace eval ::FileJDialog {
    proc main {args} {
        ::EventQueue::invokeLater [::FileJDialog_FileJDialog_Anon_main_1 new]
    }
}

if {[info object isa class ::FileJDialog_FileJDialog_Anon_initComponents_1]} {
    oo::define ::FileJDialog_FileJDialog_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::FileJDialog_FileJDialog_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::FileJDialog_FileJDialog_Anon_initComponents_1 {
    method initDefaults_FileJDialog_FileJDialog_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_FileJDialog_FileJDialog_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_FileJDialog_FileJDialog_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jFileChooser1ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.gui.dialog.FileJDialog_FileJDialog_Anon_initComponents_1} ::FileJDialog_FileJDialog_Anon_initComponents_1 {::ActionListener}

namespace eval ::FileJDialog_FileJDialog_Anon_initComponents_1 {
}

if {[info object isa class ::FileJDialog_FileJDialog_Anon_main_1]} {
    oo::define ::FileJDialog_FileJDialog_Anon_main_1 superclass ::ARunnable
} else {
oo::class create ::FileJDialog_FileJDialog_Anon_main_1 {
    superclass ::ARunnable
}
}

oo::define ::FileJDialog_FileJDialog_Anon_main_1 {
    method initDefaults_FileJDialog_FileJDialog_Anon_main_1 {} {
    }
    method initFields_FileJDialog_FileJDialog_Anon_main_1 {} {
        return
    }
        
    constructor {} {
            next
        }
        

        method run {} {
            [::FileJDialog new [::JFrame new] true] setVisible true
        }
}
jregisterclass {org.allbinary.gui.dialog.FileJDialog_FileJDialog_Anon_main_1} ::FileJDialog_FileJDialog_Anon_main_1

namespace eval ::FileJDialog_FileJDialog_Anon_main_1 {
}


