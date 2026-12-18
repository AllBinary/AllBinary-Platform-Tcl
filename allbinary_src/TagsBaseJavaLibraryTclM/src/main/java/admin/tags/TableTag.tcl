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
# package admin.tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PropertiesTag}

if {[info object isa class ::TableTag]} {
    oo::define ::TableTag superclass ::PropertiesTag
} else {
oo::class create ::TableTag {
    superclass ::PropertiesTag
}
}

oo::define ::TableTag {
    method initDefaults_TableTag {} {
        my variable logUtil enabled tagHelperFactoryInterface tagRequestHelperFactoryInterface requestObject current total
        set logUtil {}
        set enabled {}
        set tagHelperFactoryInterface {}
        set tagRequestHelperFactoryInterface {}
        set requestObject {}
        set current {}
        set total {}
    }
    method initFields_TableTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_TableTag
        next
        my initFields_TableTag
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method setIsSelected {enabled} {
        my jset enabled $enabled
    }
    

    method isEnabled {} {
        my variable enabled
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $enabled]}]} {
            if {[expr {[[::BooleanUtil::getInstance] getFromString $enabled] || [expr {[jcompareto $enabled "on"] == 0}]}]} {
                return true
            }
        }
        return false
    }
    

    method setTagHelperFactory {tagHelperFactoryInterface} {
        my jset tagHelperFactoryInterface $tagHelperFactoryInterface
    }
    

    method getTagHelperFactoryInterface {} {
        return [my jget tagHelperFactoryInterface]
    }
    

    method setTagRequestHelperFactory {tagHelperFactoryInterface} {
        my jset tagRequestHelperFactoryInterface $tagHelperFactoryInterface
    }
    

    method getTagRequestHelperFactoryInterface {} {
        return [my jget tagRequestHelperFactoryInterface]
    }
    

    method setCurrent {current} {
        my jset current $current
    }
    

    method getCurrent {} {
        return [my jget current]
    }
    

    method setTotal {total} {
        my jset total $total
    }
    

    method getTotal {} {
        return [my jget total]
    }
    

    method drop {} {
        try {
            set anyType [[my getTagHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "drop" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget DROP] $e
            }
            return $error
        }
    }
    

    method create {} {
        try {
            set anyType [[my getTagHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "create" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "create()" $e
            }
            return $error
        }
    }
    

    method restore {} {
        try {
            set anyType [[my getTagHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "restore" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to restore backup"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "restore()" $e
            }
            return $error
        }
    }
    

    method backup {} {
        try {
            set anyType [[my getTagHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "backup" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to make backup"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "backup()" $e
            }
            return $error
        }
    }
    

    method insert {} {
        my variable requestObject
        try {
            set helperClass [jclassname $requestObject]
            set method [$helperClass getMethod "insert" {}]
            set result [$method invoke $requestObject {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to insert"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "insert()" $e
            }
            return $error
        }
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable requestObject
        try {
            set helperClass [jclassname $requestObject]
            set method [$helperClass getMethod [[my jget commonStrings] jget delete] {}]
            set result [$method invoke $requestObject {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to delete"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    

    method update {} {
        my variable requestObject
        try {
            set helperClass [jclassname $requestObject]
            set method [$helperClass getMethod "update" {}]
            set result [$method invoke $requestObject {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
    }
    

    method doStartTag {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                set request [[my jget pageContext] getRequest]
                set stringBuffer [::StringMaker new]
                $stringBuffer append "TableTag Helper: "
                $stringBuffer append [jclassname [my getTagHelperFactoryInterface]]
                $stringBuffer append " Request URI: "
                $stringBuffer append [$request getRequestURI]
                $logUtil putF [jstr $stringBuffer] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            if {[expr {[my getTagRequestHelperFactoryInterface] ne {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                    $logUtil putF [string cat "TableTag RequestHelper: " [jclassname [my getTagRequestHelperFactoryInterface]]] [self] [[my jget tagStrings] jget DO_START_TAG]
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                    $logUtil putF "TableTag RequestHelper: null" [self] [[my jget tagStrings] jget DO_START_TAG]
                }
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                $logUtil putF [string cat "TableTag this.getCommand(): " [jstr [my getCommand]]] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            if {[my isEnabled]} {
                if {[expr {[my getCommand] ne {}}]} {
                    if {[expr {[expr {[expr {[expr {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}] || [expr {[[my getCommand] compareTo [[::SqlStrings::getInstance] jget INSERT_INTO]] == 0}]}] || [expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]}] || [expr {[[my getCommand] compareTo [[my jget commonStrings] jget UPDATE]] == 0}]}] || [expr {[[my getCommand] compareTo [[::SqlStrings::getInstance] jget UPDATE]] == 0}]}]} {
                        my jset requestObject [[my getTagRequestHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
                    }
                    if {[expr {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}] || [expr {[[my getCommand] compareTo [[::SqlStrings::getInstance] jget INSERT_INTO]] == 0}]}]} {
                        my insert
                    } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]} {
                        my delete
                    } elseif {[expr {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget UPDATE]] == 0}] || [expr {[[my getCommand] compareTo [[::SqlStrings::getInstance] jget UPDATE]] == 0}]}]} {
                        my update
                    }
                    if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_BACKUP]] == 0}]} {
                        set output [my backup]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print [string cat $output "<br />"]
                        }
                        return [::PropertiesTag::staticGet_SKIP_BODY]
                    } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_RESTORE]] == 0}]} {
                        [my getPropertiesHashMap] put "current" [my getCurrent]
                        [my getPropertiesHashMap] put "total" [my getTotal]
                        set output [my restore]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print [string cat $output "<br />"]
                        }
                        return [::PropertiesTag::staticGet_SKIP_BODY]
                    } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DROP]] == 0}]} {
                        set output [my drop]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print [string cat $output "<br />"]
                        }
                        return [::PropertiesTag::staticGet_SKIP_BODY]
                    } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget CREATE]] == 0}]} {
                        set output [my create]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print [string cat $output "<br />"]
                        }
                        return [::PropertiesTag::staticGet_SKIP_BODY]
                    } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}]} {
                        set output [my insert]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print [string cat $output "<br />"]
                        }
                    } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]} {
                        set output [my delete]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print [string cat $output "<br />"]
                        }
                    } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget UPDATE]] == 0}]} {
                        set output [my update]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print [string cat $output "<br />"]
                        }
                    }
                }
            }
            return [::PropertiesTag::staticGet_EVAL_BODY_INCLUDE]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::PropertiesTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.TableTag} ::TableTag

namespace eval ::TableTag {
}


