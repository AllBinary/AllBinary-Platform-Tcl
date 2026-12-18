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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JDialog ::WindowAdapter}

if {[info object isa class ::NewWorkAreaJDialog]} {
    oo::define ::NewWorkAreaJDialog superclass ::JDialog
} else {
oo::class create ::NewWorkAreaJDialog {
    superclass ::JDialog
}
}

oo::define ::NewWorkAreaJDialog {
    method initDefaults_NewWorkAreaJDialog {} {
        my variable parent dimension xSizeJTextField ySizeJTextField nameJTextField
        set parent {}
        set dimension {}
        set xSizeJTextField {}
        set ySizeJTextField {}
        set nameJTextField {}
    }
    method initFields_NewWorkAreaJDialog {} {
        
        
        
        
        
        return
    }
    
    constructor {parent modal dimension newName} {
        my initDefaults_NewWorkAreaJDialog
        next $parent $modal
        try {
            my initComponents
            my jset parent $parent
            my jset xSizeJTextField [::JTextField new "12"]
            my jset ySizeJTextField [::JTextField new "12"]
            my jset nameJTextField [::JTextField new $newName]
            my jset dimension $dimension
            set submitButton [::JButton new "Ok"]
            $submitButton addActionListener [::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 new [self]]
            my setSize 150 100
            [my getContentPane] setLayout [::GridLayout new 5 2]
            [my getContentPane] add [::JLabel new "Please enter"]
            [my getContentPane] add [::JLabel new " the size."]
            [my getContentPane] add [::JLabel new "Name:"]
            [my getContentPane] add [my jget nameJTextField]
            [my getContentPane] add [::JLabel new "X: "]
            [my getContentPane] add [my jget xSizeJTextField]
            [my getContentPane] add [::JLabel new "Y: "]
            [my getContentPane] add [my jget ySizeJTextField]
            [my getContentPane] add $submitButton
            my show
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method disposeNewDialog {} {
        try {
            set canvasWidth [[my jget xSizeJTextField] getText]
            set canvasHeight [[my jget ySizeJTextField] getText]
            set newName [[my jget nameJTextField] getText]
            if {[expr {$newName eq {}}]} {
                ::error [::GraphicsException new "No Name" [self] "disposeNewDialog"]
            }
            set workAreaJPanel [::WorkAreaJPanel new $newName [my jget dimension] [junbox $canvasWidth intValue] [junbox $canvasHeight intValue]]
            $workAreaJPanel setLayout [::GridLayout new 1 1]
            [my jget parent] add $workAreaJPanel
            my dispose
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method initComponents {} {
        my addWindowListener [::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 new [self]]
        my pack
    }
    

    method closeDialog {evt} {
        my setVisible false
        my dispose
    }
    
}
jregisterclass {org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog} ::NewWorkAreaJDialog

namespace eval ::NewWorkAreaJDialog {
    proc main {args} {
        try {
            [::NewWorkAreaJDialog new [::MyFrame new] true [::Dimension new 100 100] "testing"] show
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
    }
}

if {[info object isa class ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1]} {
    oo::define ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 superclass ::JObject
} else {
oo::class create ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 {
    superclass ::JObject
}
}

oo::define ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 {
    method initDefaults_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            try {
                [my jget jouter] disposeNewDialog
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            }
        }
}
jregisterclass {org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1} ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 {::ActionListener}

namespace eval ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 {
}

if {[info object isa class ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1]} {
    oo::define ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 superclass ::WindowAdapter
} else {
oo::class create ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 {
    superclass ::WindowAdapter
}
}

oo::define ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 {
    method initDefaults_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1
            next
            my jset jouter $jouter
        }
        

        method windowClosing {evt} {
            [my jget jouter] closeDialog $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1} ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1

namespace eval ::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 {
}


