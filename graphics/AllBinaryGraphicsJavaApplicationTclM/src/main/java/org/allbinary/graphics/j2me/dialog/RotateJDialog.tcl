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
# package org.allbinary.graphics.j2me.dialog
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JDialog ::WindowAdapter ::ARunnable}

if {[info object isa class ::RotateJDialog]} {
    oo::define ::RotateJDialog superclass ::JDialog
} else {
oo::class create ::RotateJDialog {
    superclass ::JDialog
}
}

oo::define ::RotateJDialog {
    method initDefaults_RotateJDialog {} {
        my variable logUtil hashMap angleIncrementJTextField jButton1 jLabel1 jLabel2 jPanel1 totalRotationJTextField
        set logUtil {}
        set hashMap {}
        set angleIncrementJTextField {}
        set jButton1 {}
        set jLabel1 {}
        set jLabel2 {}
        set jPanel1 {}
        set totalRotationJTextField {}
    }
    method initFields_RotateJDialog {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset hashMap [[::StdUtil::getInstance] createHashMap]
        
        
        
        
        
        
        return
    }
    
    constructor {parent modal} {
        my initDefaults_RotateJDialog
        next $parent $modal
        my initFields_RotateJDialog
        my initComponents
    }
    

    method initComponents {} {
        my variable angleIncrementJTextField jButton1 jLabel1 jLabel2 jPanel1 totalRotationJTextField
        my jset angleIncrementJTextField [::JTextField new]
        my jset jLabel1 [::JLabel new]
        my jset totalRotationJTextField [::JTextField new]
        my jset jLabel2 [::JLabel new]
        my jset jPanel1 [::JPanel new]
        my jset jButton1 [::JButton new]
        my setDefaultCloseOperation [::WindowConstants::staticGet_DISPOSE_ON_CLOSE]
        $angleIncrementJTextField setText "36"
        $jLabel1 setText "Angle Increment:"
        $totalRotationJTextField setText "360"
        $jLabel2 setText "Total Angular Rotation:"
        $jButton1 setText "OK"
        $jButton1 addActionListener [::RotateJDialog_RotateJDialog_Anon_initComponents_1 new [self]]
        set jPanel1Layout [::GroupLayout new $jPanel1]
        $jPanel1 setLayout $jPanel1Layout
        $jPanel1Layout setHorizontalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$jPanel1Layout createSequentialGroup] addGap 62 62 62] addComponent $jButton1] addContainerGap 62 [::Short::staticGet_MAX_VALUE]]]
        $jPanel1Layout setVerticalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jButton1]
        set layout [::GroupLayout new [my getContentPane]]
        [my getContentPane] setLayout $layout
        $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[$layout createSequentialGroup] addContainerGap] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addComponent $jLabel1] addComponent $jLabel2]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget UNRELATED]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $totalRotationJTextField [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] 31 [::Short::staticGet_MAX_VALUE]] addComponent $angleIncrementJTextField [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_PREFERRED_SIZE] 31 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addContainerGap]] addComponent $jPanel1 [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[$layout createSequentialGroup] addContainerGap] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $angleIncrementJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel1]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $totalRotationJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel2]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 16 [::Short::staticGet_MAX_VALUE]] addComponent $jPanel1 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap]]
        my pack
    }
    

    method jButton1ActionPerformed {evt} {
        my variable hashMap
        try {
            $hashMap put [jstr 0] [jstr [[my jget angleIncrementJTextField] getText]]
            $hashMap put [jstr 1] [jstr [[my jget totalRotationJTextField] getText]]
            [my getParent] onHashMap $hashMap
            my setVisible false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget EXCEPTION] [self] "jButton1ActionPerformed"
        }
    }
    
}
jregisterclass {org.allbinary.graphics.j2me.dialog.RotateJDialog} ::RotateJDialog

namespace eval ::RotateJDialog {
    proc main {args} {
        ::EventQueue::invokeLater [::RotateJDialog_RotateJDialog_Anon_main_1 new]
    }
}

if {[info object isa class ::RotateJDialog_RotateJDialog_Anon_initComponents_1]} {
    oo::define ::RotateJDialog_RotateJDialog_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::RotateJDialog_RotateJDialog_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::RotateJDialog_RotateJDialog_Anon_initComponents_1 {
    method initDefaults_RotateJDialog_RotateJDialog_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_RotateJDialog_RotateJDialog_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jButton1ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.dialog.RotateJDialog_RotateJDialog_Anon_initComponents_1} ::RotateJDialog_RotateJDialog_Anon_initComponents_1 {::ActionListener}

namespace eval ::RotateJDialog_RotateJDialog_Anon_initComponents_1 {
}

if {[info object isa class ::RotateJDialog_RotateJDialog_Anon_main_1]} {
    oo::define ::RotateJDialog_RotateJDialog_Anon_main_1 superclass ::ARunnable
} else {
oo::class create ::RotateJDialog_RotateJDialog_Anon_main_1 {
    superclass ::ARunnable
}
}

oo::define ::RotateJDialog_RotateJDialog_Anon_main_1 {
    method initDefaults_RotateJDialog_RotateJDialog_Anon_main_1 {} {
    }
    method initFields_RotateJDialog_RotateJDialog_Anon_main_1 {} {
        return
    }
        
    constructor {} {
            next
        }
        

        method run {} {
            set dialog [::RotateJDialog new [::JFrame new] true]
            $dialog addWindowListener [::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 new]
            $dialog setVisible true
        }
}
jregisterclass {org.allbinary.graphics.j2me.dialog.RotateJDialog_RotateJDialog_Anon_main_1} ::RotateJDialog_RotateJDialog_Anon_main_1

namespace eval ::RotateJDialog_RotateJDialog_Anon_main_1 {
}

if {[info object isa class ::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1]} {
    oo::define ::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 superclass ::WindowAdapter
} else {
oo::class create ::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 {
    superclass ::WindowAdapter
}
}

oo::define ::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 {
    method initDefaults_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 {} {
    }
    method initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 {} {
        return
    }
            
    constructor {} {
                next
            }
            

            method windowClosing {e} {
                ::System::exit 0
            }
}
jregisterclass {org.allbinary.graphics.j2me.dialog.RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1} ::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1

namespace eval ::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 {
}


