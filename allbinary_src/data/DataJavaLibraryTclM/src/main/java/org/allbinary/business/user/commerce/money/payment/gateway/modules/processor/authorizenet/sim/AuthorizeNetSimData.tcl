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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim

if {[info object isa class ::AuthorizeNetSimData]} {
    oo::define ::AuthorizeNetSimData superclass ::JObject
} else {
oo::class create ::AuthorizeNetSimData {
    superclass ::JObject
}
}

oo::define ::AuthorizeNetSimData {
    method initDefaults_AuthorizeNetSimData {} {
    }
    method initFields_AuthorizeNetSimData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim.AuthorizeNetSimData} ::AuthorizeNetSimData

namespace eval ::AuthorizeNetSimData {
    variable X_FP_HASHValue {}
    variable X_FP_HASHSet 0
    proc staticGet_X_FP_HASH {} {
        variable X_FP_HASHValue
        variable X_FP_HASHSet
        if {!$X_FP_HASHSet} {
            set X_FP_HASHSet 1
            set X_FP_HASHValue "x_fp_hash"
        }
        return $X_FP_HASHValue
    }
    proc staticSet_X_FP_HASH {value} {
        variable X_FP_HASHValue
        variable X_FP_HASHSet
        set X_FP_HASHSet 1
        set X_FP_HASHValue $value
    }
    variable X_FP_SEQUENCEValue {}
    variable X_FP_SEQUENCESet 0
    proc staticGet_X_FP_SEQUENCE {} {
        variable X_FP_SEQUENCEValue
        variable X_FP_SEQUENCESet
        if {!$X_FP_SEQUENCESet} {
            set X_FP_SEQUENCESet 1
            set X_FP_SEQUENCEValue "x_fp_sequence"
        }
        return $X_FP_SEQUENCEValue
    }
    proc staticSet_X_FP_SEQUENCE {value} {
        variable X_FP_SEQUENCEValue
        variable X_FP_SEQUENCESet
        set X_FP_SEQUENCESet 1
        set X_FP_SEQUENCEValue $value
    }
    variable X_FP_TIMESTAMPValue {}
    variable X_FP_TIMESTAMPSet 0
    proc staticGet_X_FP_TIMESTAMP {} {
        variable X_FP_TIMESTAMPValue
        variable X_FP_TIMESTAMPSet
        if {!$X_FP_TIMESTAMPSet} {
            set X_FP_TIMESTAMPSet 1
            set X_FP_TIMESTAMPValue "x_fp_timestamp"
        }
        return $X_FP_TIMESTAMPValue
    }
    proc staticSet_X_FP_TIMESTAMP {value} {
        variable X_FP_TIMESTAMPValue
        variable X_FP_TIMESTAMPSet
        set X_FP_TIMESTAMPSet 1
        set X_FP_TIMESTAMPValue $value
    }
    variable X_SHOW_FORMValue {}
    variable X_SHOW_FORMSet 0
    proc staticGet_X_SHOW_FORM {} {
        variable X_SHOW_FORMValue
        variable X_SHOW_FORMSet
        if {!$X_SHOW_FORMSet} {
            set X_SHOW_FORMSet 1
            set X_SHOW_FORMValue "x_show_form"
        }
        return $X_SHOW_FORMValue
    }
    proc staticSet_X_SHOW_FORM {value} {
        variable X_SHOW_FORMValue
        variable X_SHOW_FORMSet
        set X_SHOW_FORMSet 1
        set X_SHOW_FORMValue $value
    }
    variable X_HEADER_HTML_PAYMENT_FORMValue {}
    variable X_HEADER_HTML_PAYMENT_FORMSet 0
    proc staticGet_X_HEADER_HTML_PAYMENT_FORM {} {
        variable X_HEADER_HTML_PAYMENT_FORMValue
        variable X_HEADER_HTML_PAYMENT_FORMSet
        if {!$X_HEADER_HTML_PAYMENT_FORMSet} {
            set X_HEADER_HTML_PAYMENT_FORMSet 1
            set X_HEADER_HTML_PAYMENT_FORMValue "x_header_html_payment_form"
        }
        return $X_HEADER_HTML_PAYMENT_FORMValue
    }
    proc staticSet_X_HEADER_HTML_PAYMENT_FORM {value} {
        variable X_HEADER_HTML_PAYMENT_FORMValue
        variable X_HEADER_HTML_PAYMENT_FORMSet
        set X_HEADER_HTML_PAYMENT_FORMSet 1
        set X_HEADER_HTML_PAYMENT_FORMValue $value
    }
    variable X_FOOTER_HTML_PAYMENT_FORMValue {}
    variable X_FOOTER_HTML_PAYMENT_FORMSet 0
    proc staticGet_X_FOOTER_HTML_PAYMENT_FORM {} {
        variable X_FOOTER_HTML_PAYMENT_FORMValue
        variable X_FOOTER_HTML_PAYMENT_FORMSet
        if {!$X_FOOTER_HTML_PAYMENT_FORMSet} {
            set X_FOOTER_HTML_PAYMENT_FORMSet 1
            set X_FOOTER_HTML_PAYMENT_FORMValue "x_footer_html_payment_form"
        }
        return $X_FOOTER_HTML_PAYMENT_FORMValue
    }
    proc staticSet_X_FOOTER_HTML_PAYMENT_FORM {value} {
        variable X_FOOTER_HTML_PAYMENT_FORMValue
        variable X_FOOTER_HTML_PAYMENT_FORMSet
        set X_FOOTER_HTML_PAYMENT_FORMSet 1
        set X_FOOTER_HTML_PAYMENT_FORMValue $value
    }
    variable X_HEADER_HTML_RECEIPTValue {}
    variable X_HEADER_HTML_RECEIPTSet 0
    proc staticGet_X_HEADER_HTML_RECEIPT {} {
        variable X_HEADER_HTML_RECEIPTValue
        variable X_HEADER_HTML_RECEIPTSet
        if {!$X_HEADER_HTML_RECEIPTSet} {
            set X_HEADER_HTML_RECEIPTSet 1
            set X_HEADER_HTML_RECEIPTValue "x_header_html_receipt"
        }
        return $X_HEADER_HTML_RECEIPTValue
    }
    proc staticSet_X_HEADER_HTML_RECEIPT {value} {
        variable X_HEADER_HTML_RECEIPTValue
        variable X_HEADER_HTML_RECEIPTSet
        set X_HEADER_HTML_RECEIPTSet 1
        set X_HEADER_HTML_RECEIPTValue $value
    }
    variable X_FOOTER_HTML_RECEIPTValue {}
    variable X_FOOTER_HTML_RECEIPTSet 0
    proc staticGet_X_FOOTER_HTML_RECEIPT {} {
        variable X_FOOTER_HTML_RECEIPTValue
        variable X_FOOTER_HTML_RECEIPTSet
        if {!$X_FOOTER_HTML_RECEIPTSet} {
            set X_FOOTER_HTML_RECEIPTSet 1
            set X_FOOTER_HTML_RECEIPTValue "x_footer_html_receipt"
        }
        return $X_FOOTER_HTML_RECEIPTValue
    }
    proc staticSet_X_FOOTER_HTML_RECEIPT {value} {
        variable X_FOOTER_HTML_RECEIPTValue
        variable X_FOOTER_HTML_RECEIPTSet
        set X_FOOTER_HTML_RECEIPTSet 1
        set X_FOOTER_HTML_RECEIPTValue $value
    }
    variable X_RECEIPT_LINK_TEXTValue {}
    variable X_RECEIPT_LINK_TEXTSet 0
    proc staticGet_X_RECEIPT_LINK_TEXT {} {
        variable X_RECEIPT_LINK_TEXTValue
        variable X_RECEIPT_LINK_TEXTSet
        if {!$X_RECEIPT_LINK_TEXTSet} {
            set X_RECEIPT_LINK_TEXTSet 1
            set X_RECEIPT_LINK_TEXTValue "x_receipt_link_text"
        }
        return $X_RECEIPT_LINK_TEXTValue
    }
    proc staticSet_X_RECEIPT_LINK_TEXT {value} {
        variable X_RECEIPT_LINK_TEXTValue
        variable X_RECEIPT_LINK_TEXTSet
        set X_RECEIPT_LINK_TEXTSet 1
        set X_RECEIPT_LINK_TEXTValue $value
    }
    variable X_RECEIPT_LINK_URLValue {}
    variable X_RECEIPT_LINK_URLSet 0
    proc staticGet_X_RECEIPT_LINK_URL {} {
        variable X_RECEIPT_LINK_URLValue
        variable X_RECEIPT_LINK_URLSet
        if {!$X_RECEIPT_LINK_URLSet} {
            set X_RECEIPT_LINK_URLSet 1
            set X_RECEIPT_LINK_URLValue "x_receipt_link_url"
        }
        return $X_RECEIPT_LINK_URLValue
    }
    proc staticSet_X_RECEIPT_LINK_URL {value} {
        variable X_RECEIPT_LINK_URLValue
        variable X_RECEIPT_LINK_URLSet
        set X_RECEIPT_LINK_URLSet 1
        set X_RECEIPT_LINK_URLValue $value
    }
    variable X_LOGO_URLValue {}
    variable X_LOGO_URLSet 0
    proc staticGet_X_LOGO_URL {} {
        variable X_LOGO_URLValue
        variable X_LOGO_URLSet
        if {!$X_LOGO_URLSet} {
            set X_LOGO_URLSet 1
            set X_LOGO_URLValue "x_logo_url"
        }
        return $X_LOGO_URLValue
    }
    proc staticSet_X_LOGO_URL {value} {
        variable X_LOGO_URLValue
        variable X_LOGO_URLSet
        set X_LOGO_URLSet 1
        set X_LOGO_URLValue $value
    }
    variable X_BACKGROUND_URLValue {}
    variable X_BACKGROUND_URLSet 0
    proc staticGet_X_BACKGROUND_URL {} {
        variable X_BACKGROUND_URLValue
        variable X_BACKGROUND_URLSet
        if {!$X_BACKGROUND_URLSet} {
            set X_BACKGROUND_URLSet 1
            set X_BACKGROUND_URLValue "x_background_url"
        }
        return $X_BACKGROUND_URLValue
    }
    proc staticSet_X_BACKGROUND_URL {value} {
        variable X_BACKGROUND_URLValue
        variable X_BACKGROUND_URLSet
        set X_BACKGROUND_URLSet 1
        set X_BACKGROUND_URLValue $value
    }
    variable X_COLOR_BACKGROUNDValue {}
    variable X_COLOR_BACKGROUNDSet 0
    proc staticGet_X_COLOR_BACKGROUND {} {
        variable X_COLOR_BACKGROUNDValue
        variable X_COLOR_BACKGROUNDSet
        if {!$X_COLOR_BACKGROUNDSet} {
            set X_COLOR_BACKGROUNDSet 1
            set X_COLOR_BACKGROUNDValue "x_color_background"
        }
        return $X_COLOR_BACKGROUNDValue
    }
    proc staticSet_X_COLOR_BACKGROUND {value} {
        variable X_COLOR_BACKGROUNDValue
        variable X_COLOR_BACKGROUNDSet
        set X_COLOR_BACKGROUNDSet 1
        set X_COLOR_BACKGROUNDValue $value
    }
    variable X_COLOR_LINKValue {}
    variable X_COLOR_LINKSet 0
    proc staticGet_X_COLOR_LINK {} {
        variable X_COLOR_LINKValue
        variable X_COLOR_LINKSet
        if {!$X_COLOR_LINKSet} {
            set X_COLOR_LINKSet 1
            set X_COLOR_LINKValue "x_color_link"
        }
        return $X_COLOR_LINKValue
    }
    proc staticSet_X_COLOR_LINK {value} {
        variable X_COLOR_LINKValue
        variable X_COLOR_LINKSet
        set X_COLOR_LINKSet 1
        set X_COLOR_LINKValue $value
    }
    variable X_COLOR_TEXTValue {}
    variable X_COLOR_TEXTSet 0
    proc staticGet_X_COLOR_TEXT {} {
        variable X_COLOR_TEXTValue
        variable X_COLOR_TEXTSet
        if {!$X_COLOR_TEXTSet} {
            set X_COLOR_TEXTSet 1
            set X_COLOR_TEXTValue "x_color_text"
        }
        return $X_COLOR_TEXTValue
    }
    proc staticSet_X_COLOR_TEXT {value} {
        variable X_COLOR_TEXTValue
        variable X_COLOR_TEXTSet
        set X_COLOR_TEXTSet 1
        set X_COLOR_TEXTValue $value
    }
    variable X_RELAY_URLValue {}
    variable X_RELAY_URLSet 0
    proc staticGet_X_RELAY_URL {} {
        variable X_RELAY_URLValue
        variable X_RELAY_URLSet
        if {!$X_RELAY_URLSet} {
            set X_RELAY_URLSet 1
            set X_RELAY_URLValue "x_relay_url"
        }
        return $X_RELAY_URLValue
    }
    proc staticSet_X_RELAY_URL {value} {
        variable X_RELAY_URLValue
        variable X_RELAY_URLSet
        set X_RELAY_URLSet 1
        set X_RELAY_URLValue $value
    }
}


