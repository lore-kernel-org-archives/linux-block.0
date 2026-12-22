Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930733;
	b=tbx9WllEXtNO+EEncfHUwrTlPvGFFgzI3Bb9anMqexd4FlWIQW4dda+aTudrwtpLGSVo
	 WiUgGOy3QzdxZSba5RRgUBVzcaFVdly3WqERk2AZDGUxqqtAzGSqltTTJrAHqISF9x1wZ
	 pONXltOW/ez1vxvj+25Q9tkwgY4dGKKlJcjs1gqWnXjLYtxGJHS6r4MQuRjWSQMGuVNhB
	 XtkwaaLmR/n3eqROS2RjbtQIzTZ9ttzoOFgOMsy0vuxt1h3UTQZnej22iRcZKSgv6pDb3
	 YT4S7Hf2ltclLx99eaWxgVA0BOfMc9hVsZ85gbmIxfwAgAJjrmpsryco0YtYOoK4heA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930733;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NYjaXzC5paxhl2vNG+Lsol3egM2NdYGoeKx7QqSlDvM=;
	b=KrKI3uFN3pNxTymC5qB6ooGKzqFDl3+s/rIp8oHaJ01//zUEh8mpGRa3M5mYjxgA404A
	 q8kX0xgK/9GkLPlqOzNQaQPu5nEHRHRxr9gA/mqNJlRFaLegV495Rm6P0WCiAqoq/LXhm
	 Xrh2dp51YyIYESiN9ogLVQy/yYB3u7MMbQG/wAZ9WEtb/86VbUQeR7WHfBDnA/xre9t8L
	 lTw2MQq9xxhngnaeSS2ZUg32gbv6q4h9Er6xJYXL0ivmkmyqI1BLJGW5pGYcnm2IbsTZp
	 PLw+jw/5C+rCN7k0HeJ3m2absuMA7aHU16ZxUvYE9hRGdvYBRdFTIKxV3D8QAHFJqfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwnJl3p1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E1E606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 09:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwnJl3p1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285E81F000DA;
	Tue, 22 Dec 2026 09:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930732;
	bh=NYjaXzC5paxhl2vNG+Lsol3egM2NdYGoeKx7QqSlDvM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fwnJl3p1YZC6iXLutxd05NL1iqMo4ZBJdCZvdePu66I3N7X9rE+NOm+fo2R3dDvtb
	 7ak/SA4PpGNf4o7FA8jxSZyU5UIZYQC01aS0IPJKG959RUNubjTpuqqoZIQ8IRV9gL
	 cj1W81sru67kPOQdy5fTN8jcv1qXVHZ0ZB2KM0b1XniJmhkKpnPQjqiU4jrY/UQZ/Y
	 AFYJW3mn3cgNjJljCdoVgWyPMVFnY7ddbFYbQ+5KD+W/YNsbCmUic6tITV/GzIFlX6
	 Su47VXAK9jY70bOfJziNoLC3RakzDUJBL9REEGteH0+qVxAqUjKTcEjl3pWG4Xsuep
	 zhT9Vv34nmeIw==
Message-ID: <cec66c0c-8496-48b7-a430-20129608bb28@kernel.org>
Date: Tue, 22 Dec 2026 18:12:10 +0900
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] block: prevent merging of zone management commands
To: Christoph Hellwig <hch@lst.de>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 Lingchen Kong <klc666@csu.edu.cn>
References: <20261222075026.182352-1-dlemoal@kernel.org>
 <20261222082731.GA12499@lst.de>
 <e78b04b4-7d1b-47b9-b7dc-2c177cb9b117@kernel.org>
 <20261222090223.GA15158@lst.de>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261222090223.GA15158@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 18:02, Christoph Hellwig wrote:
> On Tue, Dec 22, 2026 at 05:44:03PM +0900, Damien Le Moal wrote:
>> On 12/22/26 17:27, Christoph Hellwig wrote:
>>> I think the subject is a bit misleading - this prevents merging of
>>> all opcodes except for a small opt-in list. 
>>>
>>>>  	if (rq->cmd_flags & REQ_NOMERGE_FLAGS)
>>>>  		return false;
>>>>  	if (rq->rq_flags & RQF_NOMERGE_FLAGS)
>>>>  		return false;
>>>
>>> The checks could move into the switch below because they only make
>>> sense when merging is otherwise allowed.
>>>
>>> But we should probably refactor this to have a well-documented helper in
>>> blk_types.h next to the operations that does the mergable decision purely
>>> on the opcode that could be reused in other places as well, and then call
>>> that here, and if true the flags checks.
>>>
>>> And I suspect we also need to use in the horrible spread out other bio
>>> based and scheduler related merge decisions, but trying to pinpoint down
>>> all that logic keeps driving me crazy.
>>
>> Actually, it is not that bad (I checked it). The inefficient stuff in there is
>> that non-mergeable BIOs are no cought by bio_mergeable() as that one only checks
>> for any of the REQ_NOMERGE_FLAGS being set (REQ_NOMERGE | REQ_PREFLUSH |
>> REQ_FUA). So for non-mergeable operations we endup needing a couple of function
>> calls that are useless as they fail to merge.
> 
> But what about thinks like blk_try_merge?  Which right now looks like
> it could merge random things?

I have this:

diff --git a/include/linux/blk_types.h b/include/linux/blk_types.h
index 1a5812fa4052..3ef08155d83d 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -451,6 +451,25 @@ enum req_flag_bits {
 #define REQ_NOMERGE_FLAGS \
        (REQ_NOMERGE | REQ_PREFLUSH | REQ_FUA)

+/*
+ * Check if a BIO or request is mergeable based of the operation code. If this
+ * helper returns true for a BIO or a request, this does not necessarilly imply
+ * that the BIO or request can be merged. The final decision on merging also
+ * depends on the BIO or request flags, the use of priority, etc.
+ */
+static inline bool op_is_mergeable(enum req_op op)
+{
+       switch (op) {
+       case REQ_OP_READ:
+       case REQ_OP_WRITE:
+       case REQ_OP_DISCARD:
+       case REQ_OP_SECURE_ERASE:
+               return true;
+       default:
+               return false;
+       }
+}
+

Whis is used to refactor rq_mergeable:

@@ -181,20 +189,15 @@ static inline bool bvec_gap_to_prev(const struct
queue_limits *lim,

 static inline bool rq_mergeable(struct request *rq)
 {
+       if (!op_is_mergeable(req_op(rq)))
+               return false;
+
        if (rq->cmd_flags & REQ_NOMERGE_FLAGS)
                return false;
        if (rq->rq_flags & RQF_NOMERGE_FLAGS)
                return false;

-       switch (req_op(rq)) {
-       case REQ_OP_READ:
-       case REQ_OP_WRITE:
-       case REQ_OP_DISCARD:
-       case REQ_OP_SECURE_ERASE:
-               return true;
-       default:
-               return false;
-       }
+       return true;
 }

and also added this:

diff --git a/block/blk.h b/block/blk.h
index fb79cbdc5288..cafdc6d23330 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -141,6 +141,14 @@ static inline bool biovec_phys_mergeable(struct
request_queue *q,
        return true;
 }

+static inline bool bio_mergeable(struct bio *bio)
+{
+       if (!op_is_mergeable(bio_op(bio)))
+               return false;
+
+       return !(bio->bi_opf & REQ_NOMERGE_FLAGS);
+}
+

That hunk should take care of all the first attempts to merge BIOs like the
elevator using blk_try_merge().

-- 
Damien Le Moal
Western Digital Research
