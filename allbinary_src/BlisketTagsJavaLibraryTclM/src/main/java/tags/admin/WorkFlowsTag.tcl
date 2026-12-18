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
# package tags.admin
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::WorkFlowsTag]} {
    oo::define ::WorkFlowsTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::WorkFlowsTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::WorkFlowsTag {
    method initDefaults_WorkFlowsTag {} {
    }
    method initFields_WorkFlowsTag {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_NEW]] == 0}]} {
                    my setName "New WorkFlow View"
                    my setObjectFile "views.admin.workflow.NewView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}]} {
                    my setName "Add Validation WorkFlow View"
                    my setObjectFile "views.admin.workflow.AddValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                    my setName "Validation WorkFlow View"
                    my setObjectFile "views.admin.workflow.WorkflowsValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_EDIT]] == 0}]} {
                    my setName "Validation WorkFlow View"
                    my setObjectFile "views.admin.workflow.EditValidationView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget UPDATE]] == 0}]} {
                    my setName "Update Validation WorkFlow View"
                    my setObjectFile "views.admin.workflow.UpdateValidationView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]} {
                    my setName "Delete Validation WorkFlow View"
                    my setObjectFile "views.admin.workflow.DeleteValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_BACKUP]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_RESTORE]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DROP]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget CREATE]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
                } else {
                    ::error [jexception Exception [string cat "No Such View Command: " [jstr [my getCommand]]]]
                }
                return [my [jsupermethod [self class] doStartTag]]
            }
            ::error [jexception Exception "Command Null"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::StoreValidationTransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.admin.WorkFlowsTag} ::WorkFlowsTag

namespace eval ::WorkFlowsTag {
}


