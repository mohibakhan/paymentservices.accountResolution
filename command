For the new RTP Request for Payment (RFP) (we discussed with Zach this morning), The customer would send us a "CreatePayment" api request with a "Pull" type instead of "Push" (send).  
 
    [JsonProperty("type", Required = Required.Default)]

    [Description("PUSH or PULL")]

    public virtual string Type { get; set; }
 
If its "Push"  and ACHOPtions='R' (rtp), we will need an expiration date on the request, so a "pullOptions" object needs to be added to the models to accommodate :
 
"pullOptions":{"expirationDate":"2025-11-11T11:23:00Z"},  //required for RTP RFP
 
This would be added to the outbound Tabapay CreatePayment API request
Tabapay will return synchronously with a response of success or failure from TCH/Payor Bank for if the request for payment (RFP) is accepted, which we will forward back to the requestor.  
 
It gets a little muddy to me after that.   I dont see that an RTP receive actually follows (before expiration date). but that they simply add a detail line to the daily report when the money moves. but I guess we dont care otherwise.
 
 
Request for Payment via RTP by TCH | TabaPay Developers
 
 
 
 
 
 
being forwarded in the Tabapay 
Request for Payment via RTP by TCH | TabaPay Developers
Request for Payment ( RfP ) via the RTP network will allow you to be able to receive funds by requesting funds from a sender, who can then initiate a payment for you. This request therefore results...
 
