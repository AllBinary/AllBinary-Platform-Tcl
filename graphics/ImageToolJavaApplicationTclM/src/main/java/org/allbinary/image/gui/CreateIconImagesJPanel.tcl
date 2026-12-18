# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::Thread}

if {[info object isa class ::CreateIconImagesJPanel]} {
    oo::define ::CreateIconImagesJPanel superclass ::JPanel
} else {
oo::class create ::CreateIconImagesJPanel {
    superclass ::JPanel
}
}

oo::define ::CreateIconImagesJPanel {
    method initDefaults_CreateIconImagesJPanel {} {
        my variable logUtil commonStrings imageProcessorInput aboveJButton
        set logUtil {}
        set commonStrings {}
        set imageProcessorInput {}
        set aboveJButton {}
    }
    method initFields_CreateIconImagesJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {imageProcessorInput} {
        my initDefaults_CreateIconImagesJPanel
        next
        my initFields_CreateIconImagesJPanel
        my initComponents
        my jset imageProcessorInput $imageProcessorInput
        set numberStringArray [jarray 101 {} {ClassOrInterfaceType}]
        $numberStringArray set 0 [jstr [expr {-1}]]
        for {set index 1} {[expr {$index < 100}]} {jpostincr index 1} {
            $numberStringArray set $index [jstr $index]
        }
        set araster [[[[my jget imageProcessorInput] getBufferedImageArray] get 0] getAlphaRaster]
        if {[expr {$araster eq {}}]} {
            puts [jstr "there is no Alpha channel!!!!!!!!!"]
        } else {
            puts [jstr "Alpha channel found !"]
        }
    }
    

    method process {} {
        [::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 new [self]] start
    }
    

    method getImageProcessorInput {} {
        return [my jget imageProcessorInput]
    }
    

    method setImageProcessorInput {imageProcessorInput} {
        my jset imageProcessorInput $imageProcessorInput
    }
    

    method initComponents {} {
        my variable aboveJButton
        my jset aboveJButton [::JButton new]
        $aboveJButton setText "Process"
        $aboveJButton addActionListener [::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 new [self]]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createSequentialGroup] addComponent $aboveJButton] addGap 0 335 [::Short::staticGet_MAX_VALUE]]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addContainerGap] addComponent $aboveJButton] addContainerGap 286 [::Short::staticGet_MAX_VALUE]]]
    }
    

    method aboveJButtonActionPerformed {evt} {
        my process
    }
}
jregisterclass {org.allbinary.image.gui.CreateIconImagesJPanel} ::CreateIconImagesJPanel {::ImageProcessorInputCompositeInterface}

namespace eval ::CreateIconImagesJPanel {
}

if {[info object isa class ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1]} {
    oo::define ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 superclass ::Thread
} else {
oo::class create ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 {
    superclass ::Thread
}
}

oo::define ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 {
    method initDefaults_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set imageUtil [::ImageUtil::getInstance]
                set stringMaker [::StringMaker new]
                set imageProcessorInput [$jouter getImageProcessorInput]
                set files [$imageProcessorInput getFiles]
                set iconWidthList [::BasicArrayListD new]
                set iconHeightList [::BasicArrayListD new]
                $iconWidthList add 864
                $iconHeightList add 864
                set ANDROID "android-icon-"
                set IOS "ios-icon-"
                set size [$iconWidthList size]
                set width 0
                set height 0
                for {set index2 0} {[expr {$index2 < $size}]} {jpostincr index2 1} {
                    set width [junbox [$iconWidthList get $index2] intValue]
                    set height [junbox [$iconHeightList get $index2] intValue]
                    set generatedBufferedImageArray [$imageUtil createBufferedImage3 [$imageProcessorInput getBufferedImageArray] $width $height true]
                    set imagePersistanceUtil [::ImagePersistanceUtil::getInstance]
                    for {set index 0} {[expr {$index < [$generatedBufferedImageArray length]}]} {jpostincr index 1} {
                        set filePath [[$files get $index] getAbsolutePath]
                        set endIndex [jstringfind $filePath [jchar [scan "\\" %c]] last]
                        set path [jsubstring $filePath 0 [jint [expr {$endIndex + 1}]]]
                        $stringMaker delete 0 [$stringMaker length]
                        [[[$stringMaker append $path] append $ANDROID] appendint $width] append [[::CanvasStrings::getInstance] jget _PNG]
                        set newFilePath [jstr $stringMaker]
                        $imagePersistanceUtil saveWithBatik [::AbFile::createAbFile $newFilePath] [$generatedBufferedImageArray get $index]
                        $stringMaker delete 0 [$stringMaker length]
                        [[[$stringMaker append $path] append $IOS] appendint $width] append [[::CanvasStrings::getInstance] jget _PNG]
                        set newFilePath [jstr $stringMaker]
                        $imagePersistanceUtil saveWithBatik [::AbFile::createAbFile $newFilePath] [$generatedBufferedImageArray get $index]
                    }
                }
                [$jouter getParent] repaint
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1} ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1

namespace eval ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 {
}

if {[info object isa class ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1]} {
    oo::define ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 {
    method initDefaults_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] aboveJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1} ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 {
}


