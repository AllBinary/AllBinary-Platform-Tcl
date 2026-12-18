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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::Thread ::Thread ::Thread ::Thread}

if {[info object isa class ::ResizeImageJPanel]} {
    oo::define ::ResizeImageJPanel superclass ::JPanel
} else {
oo::class create ::ResizeImageJPanel {
    superclass ::JPanel
}
}

oo::define ::ResizeImageJPanel {
    method initDefaults_ResizeImageJPanel {} {
        my variable logUtil commonStrings imageProcessorInput aboveJButton adjustFor16AboveJButton adjustFor16BelowJButton floatPercentJTextField jComboBox1 jLabel1 jLabel2 jLabel3 jTextField1 jTextField2 updateJButton
        set logUtil {}
        set commonStrings {}
        set imageProcessorInput {}
        set aboveJButton {}
        set adjustFor16AboveJButton {}
        set adjustFor16BelowJButton {}
        set floatPercentJTextField {}
        set jComboBox1 {}
        set jLabel1 {}
        set jLabel2 {}
        set jLabel3 {}
        set jTextField1 {}
        set jTextField2 {}
        set updateJButton {}
    }
    method initFields_ResizeImageJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {imageProcessorInput} {
        my initDefaults_ResizeImageJPanel
        next
        my initFields_ResizeImageJPanel
        my initComponents
        my jset imageProcessorInput $imageProcessorInput
        set numberStringArray [jarray 101 {} {ClassOrInterfaceType}]
        $numberStringArray set 0 [jstr [expr {-1}]]
        for {set index 1} {[expr {$index < 100}]} {jpostincr index 1} {
            $numberStringArray set $index [jstr $index]
        }
        [my jget jComboBox1] setModel [::DefaultComboBoxModel new $numberStringArray]
        set araster [[[[my jget imageProcessorInput] getBufferedImageArray] get 0] getAlphaRaster]
        if {[expr {$araster eq {}}]} {
            puts [jstr "there is no Alpha channel!!!!!!!!!"]
        } else {
            puts [jstr "Alpha channel found !"]
        }
    }
    

    method process {} {
        [::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 new [self]] start
    }
    

    method update {} {
        [::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 new [self]] start
    }
    

    method updateFor16Above {} {
        [::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 new [self]] start
    }
    

    method updateFor16Below {} {
        [::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 new [self]] start
    }
    

    method getImageProcessorInput {} {
        return [my jget imageProcessorInput]
    }
    

    method setImageProcessorInput {imageProcessorInput} {
        my jset imageProcessorInput $imageProcessorInput
    }
    

    method initComponents {} {
        my variable aboveJButton adjustFor16AboveJButton adjustFor16BelowJButton floatPercentJTextField jComboBox1 jLabel1 jLabel2 jLabel3 jTextField1 jTextField2 updateJButton
        my jset jLabel1 [::JLabel new]
        my jset jComboBox1 [::JComboBox new]
        my jset aboveJButton [::JButton new]
        my jset jTextField1 [::JTextField new]
        my jset jLabel2 [::JLabel new]
        my jset jLabel3 [::JLabel new]
        my jset jTextField2 [::JTextField new]
        my jset updateJButton [::JButton new]
        my jset floatPercentJTextField [::JTextField new]
        my jset adjustFor16AboveJButton [::JButton new]
        my jset adjustFor16BelowJButton [::JButton new]
        $jLabel1 setText "Percent:"
        $jComboBox1 setModel [::DefaultComboBoxModel new [jarrayfrom [list "Item 1" "Item 2" "Item 3" "Item 4"] {ClassOrInterfaceType}]]
        $aboveJButton setText "Process"
        $aboveJButton addActionListener [::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 new [self]]
        $jLabel2 setText "Width:"
        $jLabel3 setText "Height:"
        $updateJButton setText "Update"
        $updateJButton addActionListener [::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 new [self]]
        $floatPercentJTextField setText "-1.000000"
        $floatPercentJTextField setMinimumSize [::Dimension new 120 22]
        $adjustFor16AboveJButton setText "Adjust for 16 Above"
        $adjustFor16AboveJButton addActionListener [::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 new [self]]
        $adjustFor16BelowJButton setText "Adjust for 16 Below"
        $adjustFor16BelowJButton addActionListener [::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 new [self]]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[$layout createSequentialGroup] addContainerGap] addGroup [[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jLabel1] addComponent $jLabel2] addComponent $jLabel3]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] false] addComponent $jComboBox1 0 [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $jTextField1] addComponent $jTextField2]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget UNRELATED]] addGroup [[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $floatPercentJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $adjustFor16AboveJButton] addComponent $adjustFor16BelowJButton]] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]] addGroup [[[[[$layout createSequentialGroup] addComponent $updateJButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $aboveJButton] addGap 0 250 [::Short::staticGet_MAX_VALUE]]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[$layout createSequentialGroup] addContainerGap] addGroup [[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $jComboBox1 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $floatPercentJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jTextField1 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel2] addComponent $adjustFor16AboveJButton]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel3] addComponent $jTextField2 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $adjustFor16BelowJButton]] addGap 18 18 18] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $aboveJButton] addComponent $updateJButton]] addContainerGap 175 [::Short::staticGet_MAX_VALUE]]]
    }
    

    method aboveJButtonActionPerformed {evt} {
        my process
    }
    

    method updateJButtonActionPerformed {evt} {
        my update
    }
    

    method adjustFor16AboveJButtonActionPerformed {evt} {
        my updateFor16Above
    }
    

    method adjustFor16BelowJButtonActionPerformed {evt} {
        my updateFor16Below
    }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel} ::ResizeImageJPanel {::ImageProcessorInputCompositeInterface}

namespace eval ::ResizeImageJPanel {
}

if {[info object isa class ::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1]} {
    oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 superclass ::Thread
} else {
oo::class create ::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 {
    superclass ::Thread
}
}

oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 {
    method initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set imageUtil [::ImageUtil::getInstance]
                set percent [jstr [[$jouter jget jComboBox1] getSelectedItem]]
                set percentAsFloat [string trim [[$jouter jget floatPercentJTextField] getText]]
                set imageProcessorInput [$jouter getImageProcessorInput]
                set files [$imageProcessorInput getFiles]
                set generatedBufferedImageArray {}
                if {[expr {[junbox $percentAsFloat intValue] != [expr {-1}]}]} {
                    set generatedBufferedImageArray [$imageUtil createBufferedImage2 [$imageProcessorInput getBufferedImageArray] $percentAsFloat true]
                } elseif {[expr {[junbox $percent intValue] != [expr {-1}]}]} {
                    set generatedBufferedImageArray [$imageUtil createBufferedImageForResize [$imageProcessorInput getBufferedImageArray] $percent true]
                } else {
                    set width [jstr [[$jouter jget jTextField1] getText]]
                    set height [jstr [[$jouter jget jTextField2] getText]]
                    set generatedBufferedImageArray [$imageUtil createBufferedImage3 [$imageProcessorInput getBufferedImageArray] $width $height true]
                }
                set araster [[$generatedBufferedImageArray get 0] getAlphaRaster]
                if {[expr {$araster eq {}}]} {
                    puts [jstr "No Alpha Channel In Result"]
                } else {
                    puts [jstr "Found Alpha Channel In Result"]
                }
                set imagePersistanceUtil [::ImagePersistanceUtil::getInstance]
                for {set index 0} {[expr {$index < [$generatedBufferedImageArray length]}]} {jpostincr index 1} {
                    $imagePersistanceUtil saveWithBatik [::FileWrapperUtil::wrapFile [$files get $index]] [$generatedBufferedImageArray get $index]
                }
                [$jouter getParent] repaint
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel_ResizeImageJPanel_Anon_process_1} ::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1

namespace eval ::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 {
}

if {[info object isa class ::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1]} {
    oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 superclass ::Thread
} else {
oo::class create ::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 {
    superclass ::Thread
}
}

oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 {
    method initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set imageProcessorInput [$jouter getImageProcessorInput]
                set size [[$imageProcessorInput getBufferedImageArray] length]
                set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
                set bufferedImage {}
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set bufferedImage [$bufferedImageArray get 0]
                    [$jouter jget jTextField1] setText [jstr [$bufferedImage getWidth]]
                    [$jouter jget jTextField2] setText [jstr [$bufferedImage getHeight]]
                }
                [$jouter getParent] repaint
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel_ResizeImageJPanel_Anon_update_1} ::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1

namespace eval ::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 {
}

if {[info object isa class ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1]} {
    oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 superclass ::Thread
} else {
oo::class create ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 {
    superclass ::Thread
}
}

oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 {
    method initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set imageProcessorInput [$jouter getImageProcessorInput]
                set size [[$imageProcessorInput getBufferedImageArray] length]
                set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
                set bufferedImage {}
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set bufferedImage [$bufferedImageArray get 0]
                    [$jouter jget jTextField1] setText [jstr [jint [expr {[jdiv [$bufferedImage getWidth] 16] * 16}]]]
                    [$jouter jget jTextField2] setText [jstr [jint [expr {[jdiv [$bufferedImage getHeight] 16] * 16}]]]
                }
                [$jouter getParent] repaint
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1} ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1

namespace eval ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 {
}

if {[info object isa class ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1]} {
    oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 superclass ::Thread
} else {
oo::class create ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 {
    superclass ::Thread
}
}

oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 {
    method initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set imageProcessorInput [$jouter getImageProcessorInput]
                set size [[$imageProcessorInput getBufferedImageArray] length]
                set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
                set bufferedImage {}
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set bufferedImage [$bufferedImageArray get 0]
                    [$jouter jget jTextField1] setText [jstr [jint [expr {[jint [expr {[jdiv [$bufferedImage getWidth] 16] + 1}]] * 16}]]]
                    [$jouter jget jTextField2] setText [jstr [jint [expr {[jint [expr {[jdiv [$bufferedImage getHeight] 16] + 1}]] * 16}]]]
                }
                [$jouter getParent] repaint
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1} ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1

namespace eval ::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 {
}

if {[info object isa class ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1]} {
    oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 {
    method initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] aboveJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1} ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2]} {
    oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 {
    method initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] updateJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2} ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3]} {
    oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 {
    method initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] adjustFor16AboveJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3} ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4]} {
    oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 {
    method initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] adjustFor16BelowJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4} ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 {::ActionListener}

namespace eval ::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 {
}


