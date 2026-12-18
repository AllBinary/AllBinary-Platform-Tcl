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

if {[info object isa class ::BasicTextJDialog]} {
    oo::define ::BasicTextJDialog superclass ::JDialog
} else {
oo::class create ::BasicTextJDialog {
    superclass ::JDialog
}
}

oo::define ::BasicTextJDialog {
    method initDefaults_BasicTextJDialog {} {
        my variable closeListenerInterface jButton1 textJLabel
        set closeListenerInterface {}
        set jButton1 {}
        set textJLabel {}
    }
    method initFields_BasicTextJDialog {} {
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_BasicTextJDialog
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs parent modal text
                lappend jctorCalls [list jctor_BasicTextJDialog_1 {*}$jctorArgs]
                next $parent $modal
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs text
                lappend jctorCalls [list jctor_BasicTextJDialog_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching BasicTextJDialog constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicTextJDialog_1 {parent modal text} {
        
        my initComponents
        my setText $text
    }
    

    method setText {text} {
        [my jget textJLabel] setText $text
    }
    

    method addCloseListener {closeListenerInterface} {
        my jset closeListenerInterface $closeListenerInterface
    }
    
    method jctor_BasicTextJDialog_2 {text} {
        my initComponents
        [my jget textJLabel] setText $text
    }
    

    method initComponents {} {
        my variable jButton1 textJLabel
        my jset jButton1 [::JButton new]
        my jset textJLabel [::JLabel new]
        my setDefaultCloseOperation [::WindowConstants::staticGet_DISPOSE_ON_CLOSE]
        $jButton1 setText "OK"
        $jButton1 addActionListener [::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 new [self]]
        $textJLabel setText "No Text Set"
        set layout [::GroupLayout new [my getContentPane]]
        [my getContentPane] setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createSequentialGroup] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createSequentialGroup] addGap 80 80 80] addComponent $jButton1]] addGroup [[[$layout createSequentialGroup] addContainerGap] addComponent $textJLabel [::GroupLayout::staticGet_DEFAULT_SIZE] 184 [::Short::staticGet_MAX_VALUE]]]] addContainerGap]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[$layout createSequentialGroup] addGap 20 20 20] addComponent $textJLabel [::GroupLayout::staticGet_PREFERRED_SIZE] 20 [::GroupLayout::staticGet_PREFERRED_SIZE]] addGap 30 30 30] addComponent $jButton1]]
        my pack
    }
    

    method jButton1ActionPerformed {evt} {
        my variable closeListenerInterface
        my setVisible false
        if {[expr {$closeListenerInterface ne {}}]} {
            $closeListenerInterface onClose
        }
    }
    
}
jregisterclass {org.allbinary.gui.dialog.BasicTextJDialog} ::BasicTextJDialog

namespace eval ::BasicTextJDialog {
    proc main {args} {
        ::EventQueue::invokeLater [::BasicTextJDialog_BasicTextJDialog_Anon_main_1 new]
    }
}

if {[info object isa class ::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1]} {
    oo::define ::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 {
    method initDefaults_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jButton1ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.gui.dialog.BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1} ::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 {::ActionListener}

namespace eval ::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 {
}

if {[info object isa class ::BasicTextJDialog_BasicTextJDialog_Anon_main_1]} {
    oo::define ::BasicTextJDialog_BasicTextJDialog_Anon_main_1 superclass ::ARunnable
} else {
oo::class create ::BasicTextJDialog_BasicTextJDialog_Anon_main_1 {
    superclass ::ARunnable
}
}

oo::define ::BasicTextJDialog_BasicTextJDialog_Anon_main_1 {
    method initDefaults_BasicTextJDialog_BasicTextJDialog_Anon_main_1 {} {
    }
    method initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1 {} {
        return
    }
        
    constructor {} {
            next
        }
        

        method run {} {
            [::BasicTextJDialog new [::JFrame new] true "Test"] setVisible true
        }
}
jregisterclass {org.allbinary.gui.dialog.BasicTextJDialog_BasicTextJDialog_Anon_main_1} ::BasicTextJDialog_BasicTextJDialog_Anon_main_1

namespace eval ::BasicTextJDialog_BasicTextJDialog_Anon_main_1 {
}


