Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670212;
	b=bVQtVAL+/BNatXQtpwwAauQmThWwRt6WiHy7UPmzQXBDKfJQcgIDG0XcgTYKFET2MRlq
	 ZPhsbrchfCkV53w9VtVDPBMDOt8OVDE0oVH3NAJYeuaYVdMoUIUwqtHdemsWdfodAJtvy
	 /7+V0aRbxIvN2cQIkhKGrStqWvPuKZr4RhechoLmLzEQ1WhrLZoYap4jw2S2v0X4yhZ47
	 X29yWtBDw2G8riK3t4rZylUAYnU0ZV0E0wnciguCszlz3WIb9ZPK/SFx9GkGQVYFvIFnM
	 78HVw3hqnF0lMPiUrtWv6+oggpkE+se+G0BPuFcCbKY2e3hl+LM/B+TuECYoo1ltHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pkK4LZ6uhzczhLmc5hX8Cctcvnt4QmQnMpgv0Y0ubjU=;
	b=abv/NY2X2XU7Owen0oPU0RA2zu4AAJts4rmUR0ZkY8/lXUcEXn0yd5mSUFcH9F1wOPDY
	 cV9d8/TIbB4Aa/+r8Uc0dow6ZPeUegRY6PcvMQwltOALyiXf8QIRQJrMC/aq4Onuwdmnc
	 sSMBnKTU9v41Sla1XFAEeKdEAe9KtrkiuGAVeDdh80mm8B6me/4cAwt422TXh8HHA6ezL
	 hVsxLyXp1D+S8y11O8o4IjWge2ZMwejSGZJDWUlLxZwxzQEHgSuXdLJXeFqAXOW6vwESw
	 H9loAlvjcMdrGivIeGXn4YjmZz4oS47pWBZf8dNrPGuzpKjxYX9L3s14dOIUaRZ46nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=SllB8+ZJ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294E2606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 19:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=SllB8+ZJ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jjs2C48gTzlfvpw;
	Mon,  7 Dec 2026 19:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796670207; x=1799262208; bh=pkK4LZ6uhzczhLmc5hX8Cctc
	vnt4QmQnMpgv0Y0ubjU=; b=SllB8+ZJGwesUpPN7uTVWSUERnq/WEGj68WoUsaB
	Kj/KZ/OeeuUHeAd2B6blYNZdZeyWV3rBz1p8xVYgucRgxT2dZEmPcDXc9CmRJxcn
	tgdYE3qxNPenq4f9dKRlkeT2vxrTgZ4YWzVMZYsznaV36f8xlKh5Vakwm1HcEk1l
	mX/qGfgL8yWJRh7V8VW/+mKc8uQdaDGSzpOM9QMXIonbL+xxwCFaGzVdWOhoQPdC
	MWcU78BAiq5DGTnHXb7aRXbnsto4ODkVYIKiKIrMxjVpzjygfEupHeN04cvWERTC
	RBRVFlMj92FDPynFCGNCIJYgbn6eu8kU2DKK1OoTw/dyuw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id CVNTwCvS0NtC; Mon,  7 Dec 2026 19:03:27 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jjs266xXWzlfvpy;
	Mon,  7 Dec 2026 19:03:26 +0000 (UTC)
Message-ID: <a7fa2172-c00f-4997-a554-f0932bf850d7@acm.org>
Date: Mon, 7 Dec 2026 11:03:26 -0800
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
Subject: Re: [PATCH v2 4/4] block: add context annotations for
 update_nr_hwq_lock
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, hch@lst.de,
 kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
 mkhalfella@purestorage.com, josef@toxicpanda.com, tom.leiming@gmail.com,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261207093421.2548886-6-nilay@linux.ibm.com>
 <20261207093421.2548886-10-nilay@linux.ibm.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261207093421.2548886-10-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 1:32 AM, Nilay Shroff wrote:
 > Annotate elevator_set_default(), elevator_set_none(), with
 > __must_hold_shared(). elevator_change() is invoked from multiple code
 > paths where one of those code paths invokes it with
 > set->update_nr_hwq_lock held in exclusive lock context while another
 > code path invokes it with set->update_nr_hwq_lock held in shared lock
 > context. So annotate eleavtor_change() with __must_hold_shared(), as an
 > exclusive lock holder also satisfies a shared lock requirement allowing
 > the context analyzer to validate elevator_change() when called from
 > either the shared-lock or exclusive-lock context.

Please fix these commit message typos:
- "elevator_set_default(), elevator_set_none(), with" ->
   "elevator_set_default() and elevator_set_none() with"
- "eleavtor_change()" -> "elevator_change()"

 > Finally, add_disk() conditionally acquires set->update_nr_hwq_lock in
 > ...
 > blk_unregister_queue() before calling elevator_set_none() for the
 > similar reason.

"add_disk_fwnode()" (and "del_gendisk()" for blk_unregister_queue()),
and "for a similar reason."

 >  void elv_update_nr_hw_queues(struct request_queue *q,
 >  		struct elv_change_ctx *ctx);
 > -void elevator_set_default(struct request_queue *q);
 > -void elevator_set_none(struct request_queue *q);
 > +void elevator_set_default(struct request_queue *q)
 > +	__must_hold_shared(q->tag_set->update_nr_hwq_lock);
 > +void elevator_set_none(struct request_queue *q)
 > +	__must_hold_shared(q->tag_set->update_nr_hwq_lock);

Please add the missing '&' in both annotations so they match
elevator_change() and the rest of the kernel:
__must_hold_shared(&q->tag_set->update_nr_hwq_lock).

Also, please consider annotating the remaining functions that require
update_nr_hwq_lock in this patch:
- elv_update_nr_hw_queues() and blk_mq_elv_switch_back() with
   __must_hold(&q->tag_set->update_nr_hwq_lock)
- blk_mq_update_nr_requests() with
   __must_hold(&q->tag_set->update_nr_hwq_lock)
- elevator_switch() and elevator_change_done() with
   __must_hold_shared(&q->tag_set->update_nr_hwq_lock)

Thanks,

Bart.
