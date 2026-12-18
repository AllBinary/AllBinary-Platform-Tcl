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
# package org.allbinary.graphics.canvas.transition.progress
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProgressCanvas}

if {[info object isa class ::AndroidTitleProgressBar]} {
    oo::define ::AndroidTitleProgressBar superclass ::ProgressCanvas
} else {
oo::class create ::AndroidTitleProgressBar {
    superclass ::ProgressCanvas
}
}

oo::define ::AndroidTitleProgressBar {
    method initDefaults_AndroidTitleProgressBar {} {
        my variable showTitleProgressBarRunnable dismissTitleProgressBarRunnable progressDialogPortionSetProgressRunnable progressDialogSetProgressRunnable progressActivity portion
        set showTitleProgressBarRunnable {}
        set dismissTitleProgressBarRunnable {}
        set progressDialogPortionSetProgressRunnable {}
        set progressDialogSetProgressRunnable {}
        set progressActivity {}
        set portion 0
    }
    method initFields_AndroidTitleProgressBar {} {
        my jset showTitleProgressBarRunnable [::AndroidTitleProgressBar_ShowTitleProgressBarRunnable new [self] [self]]
        my jset dismissTitleProgressBarRunnable [::AndroidTitleProgressBar_DismissTitleProgressBarRunnable new [self] [self]]
        my jset progressDialogPortionSetProgressRunnable [::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable new [self] [self]]
        my jset progressDialogSetProgressRunnable [::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable new [self] [self]]
        my jset progressActivity [::NullProgressActivity::staticGet_NULL_PROGRESS_ACTIVITY]
        my jset portion 0
        return
    }
    
    constructor {title backgroundBasicColor foregroundBasicColor} {
        my initDefaults_AndroidTitleProgressBar
        next $title $backgroundBasicColor $foregroundBasicColor
        my initFields_AndroidTitleProgressBar
    }
    
    method init {args} {
        if {[llength $args] == 1 && [joverload $args {ProgressActivityInterface}]} {
            lassign $args activity
        my jset progressActivity $activity
            return
        }
        return [next {*}$args]
    }
    

    method isInitialized {} {
        if {[expr {[my jget progressActivity] ne [::NullProgressActivity::staticGet_NULL_PROGRESS_ACTIVITY]}]} {
            return true
        } else {
            return false
        }
    }
    

    method start {} {
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget START_METHOD_NAME]
            my [jsupermethod [self class] start]
            [my jget progressActivity] runOnUiThread [my jget showTitleProgressBarRunnable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget START_METHOD_NAME] $e
        }
    }
    

    method end {} {
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget END_METHOD_NAME]
            [my jget progressActivity] runOnUiThread [my jget dismissTitleProgressBarRunnable]
            my [jsupermethod [self class] end]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget END_METHOD_NAME] $e
        }
    }
    

    method addPortion {value text index} {
        try {
            my [jsupermethod [self class] addPortion] $value $text $index
            my jset portion $value
            [my jget progressActivity] runOnUiThread [my jget progressDialogPortionSetProgressRunnable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [my jget ADD_PORTION] $e
        }
    }
    

    method addNormalPortion {value text} {
        try {
            my [jsupermethod [self class] addNormalPortion] $value $text
            my jset portion $value
            [my jget progressActivity] runOnUiThread [my jget progressDialogPortionSetProgressRunnable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [my jget ADD_PORTION] $e
        }
    }
    

    method setValue {value} {
        try {
            my [jsupermethod [self class] setValue] $value
            [my jget progressActivity] runOnUiThread [my jget progressDialogSetProgressRunnable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "setValue" $e
        }
    }
    

    method waitUntilDisplayed {} {
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar} ::AndroidTitleProgressBar

namespace eval ::AndroidTitleProgressBar {
}

if {[info object isa class ::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable]} {
    oo::define ::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable superclass ::JObject
} else {
oo::class create ::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable {
    superclass ::JObject
}
}

oo::define ::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable {
    method initDefaults_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable {} {
        my variable jouter androidTitleProgressBar
        set jouter {}
        set androidTitleProgressBar {}
    }
    method initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable {} {
            
            
        return
    }
        
    constructor {jouter androidTitleProgressBar} {
        my initDefaults_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable
        next
            my jset jouter $jouter
            my jset androidTitleProgressBar $androidTitleProgressBar
        }
        

        method run {} {
        my variable androidTitleProgressBar
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            try {
                set value [jint [jd2i [$androidTitleProgressBar getValue]]]
                [$androidTitleProgressBar jget progressActivity] onTitleProgressBarSetProgress $value
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable} ::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable {::Runnable}

namespace eval ::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable {
}

if {[info object isa class ::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable]} {
    oo::define ::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable superclass ::JObject
} else {
oo::class create ::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable {
    superclass ::JObject
}
}

oo::define ::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable {
    method initDefaults_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable {} {
        my variable jouter androidTitleProgressBar
        set jouter {}
        set androidTitleProgressBar {}
    }
    method initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable {} {
            
            
        return
    }
        
    constructor {jouter androidTitleProgressBar} {
        my initDefaults_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable
        next
            my jset jouter $jouter
            my jset androidTitleProgressBar $androidTitleProgressBar
        }
        

        method run {} {
        my variable androidTitleProgressBar
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            try {
                set value [jint [expr {[$androidTitleProgressBar getValue] + [expr {[$androidTitleProgressBar getMaxValue] / [$androidTitleProgressBar jget portion]}]}]]
                [$androidTitleProgressBar jget progressActivity] onTitleProgressBarSetProgress $value
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable} ::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable {::Runnable}

namespace eval ::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable {
}

if {[info object isa class ::AndroidTitleProgressBar_ShowTitleProgressBarRunnable]} {
    oo::define ::AndroidTitleProgressBar_ShowTitleProgressBarRunnable superclass ::JObject
} else {
oo::class create ::AndroidTitleProgressBar_ShowTitleProgressBarRunnable {
    superclass ::JObject
}
}

oo::define ::AndroidTitleProgressBar_ShowTitleProgressBarRunnable {
    method initDefaults_AndroidTitleProgressBar_ShowTitleProgressBarRunnable {} {
        my variable jouter androidTitleProgressBar
        set jouter {}
        set androidTitleProgressBar {}
    }
    method initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable {} {
            
            
        return
    }
        
    constructor {jouter androidTitleProgressBar} {
        my initDefaults_AndroidTitleProgressBar_ShowTitleProgressBarRunnable
        next
            my jset jouter $jouter
            my jset androidTitleProgressBar $androidTitleProgressBar
        }
        

        method run {} {
        my variable androidTitleProgressBar
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            try {
                set maxValue [jint [jd2i [$androidTitleProgressBar getMaxValue]]]
                [$androidTitleProgressBar jget progressActivity] onShowTitleProgressBar $maxValue false
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar_ShowTitleProgressBarRunnable} ::AndroidTitleProgressBar_ShowTitleProgressBarRunnable {::Runnable}

namespace eval ::AndroidTitleProgressBar_ShowTitleProgressBarRunnable {
}

if {[info object isa class ::AndroidTitleProgressBar_DismissTitleProgressBarRunnable]} {
    oo::define ::AndroidTitleProgressBar_DismissTitleProgressBarRunnable superclass ::JObject
} else {
oo::class create ::AndroidTitleProgressBar_DismissTitleProgressBarRunnable {
    superclass ::JObject
}
}

oo::define ::AndroidTitleProgressBar_DismissTitleProgressBarRunnable {
    method initDefaults_AndroidTitleProgressBar_DismissTitleProgressBarRunnable {} {
        my variable jouter androidTitleProgressBar
        set jouter {}
        set androidTitleProgressBar {}
    }
    method initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable {} {
            
            
        return
    }
        
    constructor {jouter androidTitleProgressBar} {
        my initDefaults_AndroidTitleProgressBar_DismissTitleProgressBarRunnable
        next
            my jset jouter $jouter
            my jset androidTitleProgressBar $androidTitleProgressBar
        }
        

        method run {} {
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            try {
                [[my jget androidTitleProgressBar] jget progressActivity] onDismissTitleProgressBar
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar_DismissTitleProgressBarRunnable} ::AndroidTitleProgressBar_DismissTitleProgressBarRunnable {::Runnable}

namespace eval ::AndroidTitleProgressBar_DismissTitleProgressBarRunnable {
}


