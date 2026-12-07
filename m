Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670080;
	b=hbKowUAxJ5Zi1k6HZM9FuZ+erPr+NT/IGpgHmPRt8/6vvoYNA4ptD0IMaB+ifnQfPN2L
	 kukp8NcBxvPAcXL8m7S0a9bDk0Zr2C72VKeb3gj2Vl/sGhFMywMaaLAv/b1+M2y14qyv9
	 i3Aimbi9T6yFH3GCcsd0IIss+/hdZOaowHO8AK6nyd63aLizBTXmptKKOIQS86fISTRBs
	 KCPy9buItjFhhLvY/H+q77I4cNBqynnPOSTiNjCPSilL7Yf/GGJwPW/RhNVATPunQJ4ph
	 LiT8ATkwiKqsmXK0thzfKjKFg1A2yKbn1Z/QF6CjKE3yPjNLwtCf9SyZwth1aRQliMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=971LeDzahnwFHL7/QfvlBWEuP3o+8TzClo9oaF2kH0E=;
	b=n0RCRquIWrSTkknXaV8TmefAr551UO/ud54RWD+T33rghXTWtphHmCn4u6b0xjbOoOQ9
	 BkKnYqZ3tFnScMQ6aq+0Khva38kDP61kfc+pW9Hzu3b8lPUcFSKT6S+DiXBJJIZkV2k4D
	 3JmieL5bvXv32fmRi7HVjsQVLnO8yM9Z1EXqqoTK4z0OrGOg8PULVLQ4/306LVuNPLsTL
	 SZMhsIeHTOE0z587d83BvvVv/bWZUanCGCqKp7PqUFUU2suG/o+UqCFOyNigw0BDNVi5x
	 Un4B2QsDkJktjmLYTHQnpXgt8IM0tYMnxS3ivBn5NBnJkN4G13Xl+5XUypvSD0brBQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="F0q/H8kY";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88791606A32D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 19:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88791606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=F0q/H8kY
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jjrzf6snFzlfl6C;
	Mon,  7 Dec 2026 19:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796670075; x=1799262076; bh=971LeDzahnwFHL7/QfvlBWEu
	P3o+8TzClo9oaF2kH0E=; b=F0q/H8kYMsEBcWtFV4A9MxZ5IRnIsqNHOUEvCy/O
	YA1QyKCHn5+oktlUpym+w+/NeelbL2gvHjy59YfitL7EYIim/5LIGO6M9xBrctZO
	xym9+uW8yRyNkoatPkrITxDNvR6pjHFRj8uK+UEguuolCj63fIjtTStlnfcxG8QD
	zWJF5x6F3EK6cbN25M1mhqkvd7XqiCH8oiFQptf3Btos31acH0H3M8Cdyto4HkLg
	dcexl3TV7lB/Bk+k8sCHtYHwmJ8lo2DP+C0rBBRCbl7b4DLO6xFalN/4LSFMQ6o9
	IYjGbjBN3PElD2iPbHIC9lezB1dTt21UWc6A793fB7RKVg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id fCfCyFA7f3TS; Mon,  7 Dec 2026 19:01:15 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jjrzb1bRFzlfvpw;
	Mon,  7 Dec 2026 19:01:15 +0000 (UTC)
Message-ID: <ab7415c9-13c4-4dbc-b898-a0567950e499@acm.org>
Date: Mon, 7 Dec 2026 11:01:14 -0800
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
Subject: Re: [PATCH v2 3/4] block: add context annotations for tag_list_lock
 and quiesce_lock
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, hch@lst.de,
 kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
 mkhalfella@purestorage.com, josef@toxicpanda.com, tom.leiming@gmail.com,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261207093421.2548886-6-nilay@linux.ibm.com>
 <20261207093421.2548886-9-nilay@linux.ibm.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261207093421.2548886-9-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 1:32 AM, Nilay Shroff wrote:
 > to document this locking requirement. However, note that the context
 > analyzer cannot enforce the requirement to hold both locks
 > when ->tag_list is passed to list_xxx() APIs. Since these APIs take
 > &tag_list, the analyzer treats the operation as a read access.

Please also note that list_del(&q->tag_set_list) does not reference
set->tag_list at all.

 > __blk_mq_update_nr_hw_queues()  with __must_hold(&tag_list_lock)

Minor: extra space before "with".

 > Reviewed-by: Hannes Reinecke <hare@kernel.org>

Since this patch changed non-trivially from v1 (moving from
__context_unsafe() on blk_mq_alloc_tag_set() to context_unsafe() and
adding lockdep_assert_held() calls in block/blk-mq-sched.c), this
Reviewed-by tag should probably be dropped unless Hannes re-confirms on
v2.

 > + * @tag_list_lock: Serializes tag_list accesses together with 
@quiesce_lock.
 > + *		   Updates to @tag_list must be serialized using @tag_list_lock
 > + *		   and @quiesce_lock, while reads  must be serialized using
 > + *		   either  @tag_list_lock or @quiesce_lock. See also
 > + *		   @quiesce_lock.

Minor: double spaces in "reads  must" and "either  @tag_list_lock".

With the above minor nits addressed:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
