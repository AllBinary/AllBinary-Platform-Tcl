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
# package org.allbinary.logic.communication.smtp

if {[info object isa class ::BasicEmail]} {
    oo::define ::BasicEmail superclass ::JObject
} else {
oo::class create ::BasicEmail {
    superclass ::JObject
}
}

oo::define ::BasicEmail {
    method initDefaults_BasicEmail {} {
        my variable email
        set email {}
    }
    method initFields_BasicEmail {} {
        
        return
    }
    
    constructor {emailInfo to} {
        my initDefaults_BasicEmail
        next
        set basicEmailInfo [$emailInfo getBasicEmailInfo]
        my jset email [::AbEmail new [[$basicEmailInfo getEmailServerConfigurationInterface] getSmtpServer] [[$basicEmailInfo getEmailServerConfigurationInterface] getAccountName] $to [$basicEmailInfo getSubject] [$basicEmailInfo getTextBody] [$emailInfo getHtmlAttachment] [$emailInfo getContentBase]]
    }
    

    method getEmail {} {
        return [[my jget email] getEmail]
    }
    

    method getMimeMessage {} {
        return [[my jget email] getMimeMessage]
    }
    

    method getDebugInfo {} {
        return [[my jget email] getDebugInfo]
    }
    

    method log {} {
        return [[my jget email] log]
    }
    

    method toHashMap {} {
        return [[my jget email] toHashMap]
    }
    

    method toXmlNode {document} {
        return [[my jget email] toXmlNode $document]
    }
    

    method toXmlDoc {} {
        return [[my jget email] toXmlDoc]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.BasicEmail} ::BasicEmail {::EmailInterface}

namespace eval ::BasicEmail {
}


