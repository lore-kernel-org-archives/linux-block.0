Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752687;
	b=p5z0RbylL3brTv+kqE4GYIZmufdQK77r833Q2jVvGtm201ntigEmhl49ltGe26xzzyaq
	 TkmItYHu06jAOMtkwllI7ymgYCtJgYoc0YkSTUvAYVyDSFSSpVE2YvyRHZXu2A5RTCsOp
	 AEj+vuJ/mmk/Gj0aiqnp9Ykh83M4BUowdreBdrM3AipTZfJF8UusAlNm4WjOi+Wky0PVG
	 nWQR4fQ/GgdZcEWrv6XamZlAnGPH6Cv4CKTg/ZQpc+gGkTQUqE+/UFQlQ2XzQPffT8ieS
	 KIEvcKAhTZF4QFhKjE60aqgU+rYh/CkCIK8RsQmZ2hzpz0XrI5GviXMjBePYwRnoG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ppi7GB4OSbJDE3++12Z/J1vspiXfzREOeITO+rHBQe4=;
	b=y8ZBzX2m0izJuDaPIMX1FbVlhtAk20hqNgrsXgw9Gwr4Vsu29oW05ZEx97cSctzS4yxk
	 S7CZAMA3COP0jzkAPBWU7wlr3e3L9fIIwaOhLffIxHxlC2bdAAPzzP5rf270g8IqdUisO
	 mnzzRXNgFdZavcbINUu8rdHBklqMDNKlbFCBaa3RoPDORwXu/JStXc4owhrWs+nBJLnCw
	 aUXfAjE5rD4jrfkm+T8m3fM3j/Ryk2b6iezfbBCwXQLTgwSWvV8AUv9nMM5RJj9289B0h
	 o2eS7qttiYpjcxyF92Y2lI/ObSE4wJP0XOq1937n14QQd1JX7IQAs2nJYt/Iw0FaYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nF9kyaNs;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15474606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 17:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15474606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nF9kyaNs
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jkRXG35Z5z1XM6JG;
	Tue,  8 Dec 2026 17:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796752682; x=1799344683; bh=ppi7GB4OSbJDE3++12Z/J1vs
	piXfzREOeITO+rHBQe4=; b=nF9kyaNsHl5UxPi0qfTkDdx5bJ5WBueNko48LKF1
	uSjWTNlJ2CJYdi1vrWKWYcNceSLsSDcrOLiuSSyjZoHeNaLHg4m/vS41f/gMGC07
	APOdVs7gnRG+RWq9fMudJ+Q829Y76zTgqeiPhrZPSC6rQjmm0MvN3muxJrajX+yv
	5koomZPn312rZQG0UlBwfVNjqObpC0GhmEwzCSj877iNarpEUaQ1ozwbkj5iub5s
	egM8wAiK3ucF5tLB/0c3LAJkOwNbPxqaQ3bwC6fSJp65IaxRLPKTqbcDiBWVvWnS
	Ze8WOg2GSjPIqS0RPKMoFKGvN6rarrGvxIYdFGUIf1wsSg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id oFGVdU_aROOa; Tue,  8 Dec 2026 17:58:02 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jkRXB0DNrz1XMFxH;
	Tue,  8 Dec 2026 17:58:02 +0000 (UTC)
Message-ID: <5fd3ce1a-27a8-40be-bd76-38b0f62e3b02@acm.org>
Date: Tue, 8 Dec 2026 09:58:01 -0800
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
Subject: Re: [PATCH v3 4/4] block: add context annotations for
 update_nr_hwq_lock
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, hch@lst.de,
 kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
 mkhalfella@purestorage.com, josef@toxicpanda.com, tom.leiming@gmail.com,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <20261208072646.3132859-10-nilay@linux.ibm.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261208072646.3132859-10-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 11:26 PM, Nilay Shroff wrote:
> +static void blk_mq_elv_switch_back(struct blk_mq_tag_set *set,
> +		struct request_queue *q, struct xarray *elv_tbl)
> +	__must_hold(&set->update_nr_hwq_lock)
>   {
>   	struct elv_change_ctx *ctx = xa_load(elv_tbl, q->id);
>   
> +	lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
> +
>   	if (WARN_ON_ONCE(!ctx))
>   		return;

I prefer not to add a lockdep_assert_held_write() statement here because
it is redundant since there is already a __must_hold() annotation on the
function.

>   static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
>   							int nr_hw_queues)
> +	__must_hold(&set->update_nr_hwq_lock)
>   	__must_hold(&set->tag_list_lock)
>   {
>   	struct request_queue *q;
> @@ -5189,6 +5196,7 @@ static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
>   	struct blk_mq_tags **new_tags;
>   	bool queues_frozen = false;
>   
> +	lockdep_assert_held_write(&set->update_nr_hwq_lock);
>   	lockdep_assert_held(&set->tag_list_lock);

Same comment here - the two lockdep_assert_held() statements above
duplicate the __must_hold() annotations and hence should be left out.

>   static int elevator_change_done(struct request_queue *q,
>   				struct elv_change_ctx *ctx)
> +	__must_hold_shared(&q->tag_set->update_nr_hwq_lock)
>   {
>   	int ret = 0;
>   
> +	lockdep_assert_held(&q->tag_set->update_nr_hwq_lock);

There is a mismatch between __must_hold_shared() and 
lockdep_assert_held(): __must_hold_shared() checks for a reader lock
while lockdep_assert_held() checks whether either a reader lock or a
writer lock is held.

Otherwise this patch looks good to me.

Thanks,

Bart.
