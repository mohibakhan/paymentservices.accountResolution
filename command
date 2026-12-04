https://developers.tabapay.com/docs/request-for-payment-via-rtp-by-tch

Other things we are likely to have to validate are the destination account in evolve as we do in receive, before forwarding the request.  Product will need to decide if we are whitelisting the Payors and need to validate those before sending as well.  I would assume we can go ahead and limit check these as well.  Since we dont get the actual payment back via Webhook or response, not sure if Ledger needs to be updated, (since this is more like a Receive in my mind) 

So what we should do is have status of "pending" on the RFP   payment request until the actual receive comes in provided the rfp call to tabapay gets a success response back.

On the RFP flow.  
 
So the initial request is just a request to send an rtp payment but the actual payment wi be an rtp receive at some later time before the pulloption.expiration.
 
maybe something other than "pending"  which sounds like the request hasn't completed yet.   the request has been sent to tabapay, tabapay response says the payer says OK "I will send a payment later".  But the actual RTP hasn't come through yet.  We successfully asked for a payment.  But that payment is pending.
 
