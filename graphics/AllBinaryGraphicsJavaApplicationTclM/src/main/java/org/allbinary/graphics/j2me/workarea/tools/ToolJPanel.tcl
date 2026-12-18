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
# package org.allbinary.graphics.j2me.workarea.tools
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter}

if {[info object isa class ::ToolJPanel]} {
    oo::define ::ToolJPanel superclass ::JPanel
} else {
oo::class create ::ToolJPanel {
    superclass ::JPanel
}
}

oo::define ::ToolJPanel {
    method initDefaults_ToolJPanel {} {
        my variable arcJButton charJButton colorJList colorJPanel dottedArcJButton dottedFillArcJButton dottedFillRectJButton dottedFillRountRectJButton dottedLineJButton dottedRectButton fillArcJButton fillRectJButton fillRoundRectJButton imageJButton lineJButton rectJButton roundRectJButton stringJButton
        set arcJButton {}
        set charJButton {}
        set colorJList {}
        set colorJPanel {}
        set dottedArcJButton {}
        set dottedFillArcJButton {}
        set dottedFillRectJButton {}
        set dottedFillRountRectJButton {}
        set dottedLineJButton {}
        set dottedRectButton {}
        set fillArcJButton {}
        set fillRectJButton {}
        set fillRoundRectJButton {}
        set imageJButton {}
        set lineJButton {}
        set rectJButton {}
        set roundRectJButton {}
        set stringJButton {}
    }
    method initFields_ToolJPanel {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ToolJPanel
        next
        my initComponents
    }
    

    method initComponents {} {
        my variable arcJButton charJButton colorJList colorJPanel dottedArcJButton dottedFillArcJButton dottedFillRectJButton dottedFillRountRectJButton dottedLineJButton dottedRectButton fillArcJButton fillRectJButton fillRoundRectJButton imageJButton lineJButton rectJButton roundRectJButton stringJButton
        my jset lineJButton [::JButton new]
        my jset rectJButton [::JButton new]
        my jset arcJButton [::JButton new]
        my jset stringJButton [::JButton new]
        my jset charJButton [::JButton new]
        my jset roundRectJButton [::JButton new]
        my jset imageJButton [::JButton new]
        my jset fillArcJButton [::JButton new]
        my jset fillRectJButton [::JButton new]
        my jset fillRoundRectJButton [::JButton new]
        my jset dottedLineJButton [::JButton new]
        my jset dottedRectButton [::JButton new]
        my jset dottedArcJButton [::JButton new]
        my jset dottedFillRectJButton [::JButton new]
        my jset dottedFillArcJButton [::JButton new]
        my jset dottedFillRountRectJButton [::JButton new]
        my jset colorJPanel [::JPanel new]
        my jset colorJList [::JList new]
        my setLayout [::GridLayout new 17 1]
        $lineJButton setFont [::Font new "Dialog" 0 10]
        $lineJButton setText [::LinesGraphicItem::getStaticName]
        $lineJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_1 new [self]]
        my add $lineJButton
        $rectJButton setFont [::Font new "Dialog" 0 10]
        $rectJButton setText "Rect"
        $rectJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_2 new [self]]
        my add $rectJButton
        $arcJButton setFont [::Font new "Dialog" 0 10]
        $arcJButton setText "Arc"
        $arcJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_3 new [self]]
        my add $arcJButton
        $stringJButton setFont [::Font new "Dialog" 0 10]
        $stringJButton setText "String"
        $stringJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_4 new [self]]
        my add $stringJButton
        $charJButton setFont [::Font new "Dialog" 0 10]
        $charJButton setText "Char"
        $charJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_5 new [self]]
        my add $charJButton
        $roundRectJButton setFont [::Font new "Dialog" 0 10]
        $roundRectJButton setText "Round Rect"
        $roundRectJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_6 new [self]]
        my add $roundRectJButton
        $imageJButton setFont [::Font new "Dialog" 0 10]
        $imageJButton setText "Image"
        $imageJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_7 new [self]]
        my add $imageJButton
        $fillArcJButton setFont [::Font new "Dialog" 0 10]
        $fillArcJButton setText "Fill Arc"
        $fillArcJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_8 new [self]]
        my add $fillArcJButton
        $fillRectJButton setFont [::Font new "Dialog" 0 10]
        $fillRectJButton setText "Fill Rect"
        $fillRectJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_9 new [self]]
        my add $fillRectJButton
        $fillRoundRectJButton setFont [::Font new "Dialog" 0 10]
        $fillRoundRectJButton setText "Fill Rnd Rect"
        $fillRoundRectJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_10 new [self]]
        my add $fillRoundRectJButton
        $dottedLineJButton setFont [::Font new "Dialog" 0 10]
        $dottedLineJButton setText "Dot Line"
        $dottedLineJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_11 new [self]]
        my add $dottedLineJButton
        $dottedRectButton setFont [::Font new "Dialog" 0 10]
        $dottedRectButton setText "Dot Rect"
        $dottedRectButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_12 new [self]]
        my add $dottedRectButton
        $dottedArcJButton setFont [::Font new "Dialog" 0 10]
        $dottedArcJButton setText "Dot Arc"
        $dottedArcJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_13 new [self]]
        my add $dottedArcJButton
        $dottedFillRectJButton setFont [::Font new "Dialog" 0 10]
        $dottedFillRectJButton setText "Dot Fill Rect"
        $dottedFillRectJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_14 new [self]]
        my add $dottedFillRectJButton
        $dottedFillArcJButton setFont [::Font new "Dialog" 0 10]
        $dottedFillArcJButton setText "Dot Fill Arc"
        $dottedFillArcJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_15 new [self]]
        my add $dottedFillArcJButton
        $dottedFillRountRectJButton setFont [::Font new "Dialog" 0 10]
        $dottedFillRountRectJButton setText "Dot Fill Rnd Rect"
        $dottedFillRountRectJButton addMouseListener [::ToolJPanel_ToolJPanel_Anon_initComponents_16 new [self]]
        my add $dottedFillRountRectJButton
        $colorJPanel setLayout [::GridLayout new 1 1]
        $colorJPanel add $colorJList
        my add $colorJPanel
    }
    

    method dottedFillRountRectJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget dottedFillRountRectJButton] getText]
    }
    

    method dottedFillArcJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget dottedFillArcJButton] getText]
    }
    

    method dottedFillRectJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget dottedFillRectJButton] getText]
    }
    

    method dottedArcJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget dottedArcJButton] getText]
    }
    

    method dottedRectButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget dottedRectButton] getText]
    }
    

    method dottedLineJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget dottedLineJButton] getText]
    }
    

    method fillRoundRectJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget fillRoundRectJButton] getText]
    }
    

    method fillRectJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget fillRectJButton] getText]
    }
    

    method fillArcJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget fillArcJButton] getText]
    }
    

    method imageJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget imageJButton] getText]
    }
    

    method roundRectJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget roundRectJButton] getText]
    }
    

    method charJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget charJButton] getText]
    }
    

    method stringJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget stringJButton] getText]
    }
    

    method arcJButtonMousePressed {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget arcJButton] getText]
    }
    

    method rectJButtonMouseClicked {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget rectJButton] getText]
    }
    

    method lineJButtonMouseClicked {evt} {
        [::ToolFactory::getInstance] setSelectedTool [[my jget lineJButton] getText]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel} ::ToolJPanel

namespace eval ::ToolJPanel {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_1]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_1 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_1 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_1 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_1
            next
            my jset jouter $jouter
        }
        
        method mouseClicked {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] lineJButtonMouseClicked $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_1} ::ToolJPanel_ToolJPanel_Anon_initComponents_1

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_2]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_2 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_2 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_2 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_2
            next
            my jset jouter $jouter
        }
        
        method mouseClicked {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] rectJButtonMouseClicked $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_2} ::ToolJPanel_ToolJPanel_Anon_initComponents_2

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_3]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_3 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_3 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_3 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_3
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] arcJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_3} ::ToolJPanel_ToolJPanel_Anon_initComponents_3

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_4]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_4 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_4 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_4 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_4
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] stringJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_4} ::ToolJPanel_ToolJPanel_Anon_initComponents_4

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_4 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_5]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_5 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_5 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_5 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_5
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] charJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_5} ::ToolJPanel_ToolJPanel_Anon_initComponents_5

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_5 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_6]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_6 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_6 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_6 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_6 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_6 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_6
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] roundRectJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_6} ::ToolJPanel_ToolJPanel_Anon_initComponents_6

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_6 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_7]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_7 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_7 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_7 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_7 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_7 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_7
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] imageJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_7} ::ToolJPanel_ToolJPanel_Anon_initComponents_7

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_7 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_8]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_8 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_8 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_8 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_8 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_8 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_8
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] fillArcJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_8} ::ToolJPanel_ToolJPanel_Anon_initComponents_8

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_8 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_9]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_9 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_9 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_9 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_9 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_9 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_9
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] fillRectJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_9} ::ToolJPanel_ToolJPanel_Anon_initComponents_9

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_9 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_10]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_10 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_10 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_10 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_10 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_10 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_10
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] fillRoundRectJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_10} ::ToolJPanel_ToolJPanel_Anon_initComponents_10

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_10 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_11]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_11 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_11 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_11 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_11 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_11 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_11
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] dottedLineJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_11} ::ToolJPanel_ToolJPanel_Anon_initComponents_11

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_11 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_12]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_12 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_12 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_12 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_12 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_12 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_12
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] dottedRectButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_12} ::ToolJPanel_ToolJPanel_Anon_initComponents_12

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_12 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_13]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_13 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_13 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_13 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_13 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_13 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_13
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] dottedArcJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_13} ::ToolJPanel_ToolJPanel_Anon_initComponents_13

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_13 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_14]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_14 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_14 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_14 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_14 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_14 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_14
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] dottedFillRectJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_14} ::ToolJPanel_ToolJPanel_Anon_initComponents_14

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_14 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_15]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_15 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_15 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_15 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_15 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_15 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_15
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] dottedFillArcJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_15} ::ToolJPanel_ToolJPanel_Anon_initComponents_15

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_15 {
}

if {[info object isa class ::ToolJPanel_ToolJPanel_Anon_initComponents_16]} {
    oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_16 superclass ::MouseAdapter
} else {
oo::class create ::ToolJPanel_ToolJPanel_Anon_initComponents_16 {
    superclass ::MouseAdapter
}
}

oo::define ::ToolJPanel_ToolJPanel_Anon_initComponents_16 {
    method initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_16 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_16 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ToolJPanel_ToolJPanel_Anon_initComponents_16
            next
            my jset jouter $jouter
        }
        
        method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args evt
            [my jget jouter] dottedFillRountRectJButtonMousePressed $evt
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.ToolJPanel_ToolJPanel_Anon_initComponents_16} ::ToolJPanel_ToolJPanel_Anon_initComponents_16

namespace eval ::ToolJPanel_ToolJPanel_Anon_initComponents_16 {
}


