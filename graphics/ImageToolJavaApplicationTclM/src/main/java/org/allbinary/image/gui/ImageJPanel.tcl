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
# package org.allbinary.image.gui
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::ImageJPanel]} {
    oo::define ::ImageJPanel superclass ::JPanel
} else {
oo::class create ::ImageJPanel {
    superclass ::JPanel
}
}

oo::define ::ImageJPanel {
    method initDefaults_ImageJPanel {} {
        my variable logUtil commonStrings canvasStrings isDrawn bufferedImage
        set logUtil {}
        set commonStrings {}
        set canvasStrings {}
        set isDrawn false
        set bufferedImage {}
    }
    method initFields_ImageJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset canvasStrings [::CanvasStrings::getInstance]
        my jset isDrawn false
        
        return
    }
    
    constructor {bufferedImage} {
        my initDefaults_ImageJPanel
        next
        my initFields_ImageJPanel
        my initComponents
        my jset bufferedImage $bufferedImage
        my setSize [[my jget bufferedImage] getWidth {}] [[my jget bufferedImage] getHeight {}]
    }
    

    method paint {graphics} {
        my variable isDrawn bufferedImage
        if {[expr {!$isDrawn}]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget canvasStrings] jget PAINT]
            $graphics drawImage $bufferedImage 0 0 [$bufferedImage getWidth {}] [$bufferedImage getHeight {}] {}
            my jset isDrawn true
        }
    }
    

    method initComponents {} {
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 400 [::Short::staticGet_MAX_VALUE]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 300 [::Short::staticGet_MAX_VALUE]]
    }
}
jregisterclass {org.allbinary.image.gui.ImageJPanel} ::ImageJPanel

namespace eval ::ImageJPanel {
}


