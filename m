Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716742;
	b=BSBBKlQ53Y2x4lk26F6BBwz+afWwAm9RcdtJRfSSOj85Zeb0Nec3vqsS8XrOZmsi3b2d
	 Htmfnoy/1MTKw9TNJK44CIEszaBrBqgrxMJrMGPrJ/lKdGmsbheFdNGT+Id0nnW9lDtTi
	 TTbrki/v3dZPi4Pow+nee0P9F5irsaYaeaQMgzN3cr8AkU42/JPL//lHhepW0QrAjYRdA
	 Wj3nhwUa/d/0+scLCLpvHYmyJNoCrzRI7T68dCBAWLezGk0dPGRT0+jQmvd79j/PBe3vv
	 xMD+yTkW7WpNuoGKtpAImK3nbcjMIy9VaT6u0Ks0mfe8rqu8zWjfkEk3okn0IWaMz+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716742;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:
	 X-Spamd-Result:X-Spam-Score;
	bh=QjHK3iHAHsF2cBRmrtX6Cq11sWrH7xS+UqPuu/prOlc=;
	b=ILjpO7gSCNIbWgHmCU7xM+KtWIttrrRSng5+DR5XeHnCkJH4O/TC/I/GXGmlCv6zQ0lq
	 kJZROliAM9Eehx0zUSkpWpmQ1wCS3IuqyDjVw1SgGFv/e8ZSoE1MPjYwjV6J6h+3LgTKv
	 cU1duE3LT3v87OzsFinsWBdNxTkjn5InpW0MNSV/J3N9fFEFhcv5VFv7MYWTqViHjqBGc
	 zidGcCOXDlMloNaU70Gidgmcg9lwGkkwvYugesqKWTwhq53yfbxmdQJWdX++t5jWTC8HD
	 ff2oThDY5lT+e4L4gKKzivdp9IGKJTtfUT27lIKWGox0j7H1p8rtZ79AWAe0bBdYgXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rKdXaOba;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ag99ZT34;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rKdXaOba;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ag99ZT34;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592F5606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 07:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rKdXaOba;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ag99ZT34;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rKdXaOba;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ag99ZT34
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5083A33A5D;
	Tue,  8 Dec 2026 07:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796716739; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QjHK3iHAHsF2cBRmrtX6Cq11sWrH7xS+UqPuu/prOlc=;
	b=rKdXaObaT4nMYt/RZohu7UrkZHvOoKjODgeMHGg4gINrTVNOr3YR/OWPrXG6wrPrxdcm/B
	gvFRloRTE6eSLpCkSOp0nemAs4r8zOS3Ui7UiLgP24gRP77dkLNlofQk6GiYnzPm1jgC0M
	a8muEDnHtILlog4Yhf0cCPiZeHOOC8Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796716739;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QjHK3iHAHsF2cBRmrtX6Cq11sWrH7xS+UqPuu/prOlc=;
	b=Ag99ZT34e6LPOrLumk1RXN5x4FB044Lbw7ZSJrS6LQFys/GUhmaDsLv7Om/PZkZo9TyEtr
	zFB6IE5G0nuvvvCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796716739; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QjHK3iHAHsF2cBRmrtX6Cq11sWrH7xS+UqPuu/prOlc=;
	b=rKdXaObaT4nMYt/RZohu7UrkZHvOoKjODgeMHGg4gINrTVNOr3YR/OWPrXG6wrPrxdcm/B
	gvFRloRTE6eSLpCkSOp0nemAs4r8zOS3Ui7UiLgP24gRP77dkLNlofQk6GiYnzPm1jgC0M
	a8muEDnHtILlog4Yhf0cCPiZeHOOC8Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796716739;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QjHK3iHAHsF2cBRmrtX6Cq11sWrH7xS+UqPuu/prOlc=;
	b=Ag99ZT34e6LPOrLumk1RXN5x4FB044Lbw7ZSJrS6LQFys/GUhmaDsLv7Om/PZkZo9TyEtr
	zFB6IE5G0nuvvvCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A63B3134C6;
	Tue,  8 Dec 2026 07:58:58 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0gRYGsK4F2vdBgAAD6G6ig
	(envelope-from <hare@suse.de>); Tue, 08 Dec 2026 07:58:58 +0000
Message-ID: <518b1a80-ee21-4b88-a2d4-db2108da27a1@suse.de>
Date: Tue, 8 Dec 2026 08:58:58 +0100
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
Subject: Re: [PATCH v3 3/4] block: add context annotations for tag_list_lock
 and quiesce_lock
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, bvanassche@acm.org,
 hch@lst.de, kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
 mkhalfella@purestorage.com, josef@toxicpanda.com, tom.leiming@gmail.com,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <20261208072646.3132859-9-nilay@linux.ibm.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261208072646.3132859-9-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	FREEMAIL_TO(0.00)[linux.ibm.com,kernel.dk,acm.org,lst.de,kernel.org,columbia.edu,purestorage.com,toxicpanda.com,gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[acm.org:email,suse.de:email]
X-Spam-Score: -11.79

On 12/8/26 8:26 AM, Nilay Shroff wrote:
> Access to ->tag_list is protected by either tag_list_lock or
> quiesce_lock for reads, and by both locks for writes. Annotate
> ->tag_list with __guarded_by(&tag_list_lock, &quiesce_lock)
> to document this locking requirement. However, note that the context
> analyzer cannot enforce the requirement to hold both locks
> when ->tag_list is passed to list_xxx() APIs. Since these APIs take
> &set->tag_list as an argument, the analyzer treats the operation as a
> read access. Moreover, when removing a queue from ->tag_list using
> list_del(&q->tag_set_list), the operation does not directly reference
> set->tag_list. Consequently, the context analyzer cannot validate
> the locking requirements associated with ->tag_list for this operation
> either.
> 
> Similarly, all accesses to ->quiesce_depth are protected by
> quiesce_lock, so annotate it using __guarded_by(&quiesce_lock).
> 
> Additionally, annotate blk_mq_alloc_sched_ctx_batch(),
> blk_mq_alloc_sched_res_batch(), blk_mq_update_tag_set_shared(),
> blk_mq_del_queue_tag_set(), blk_mq_add_queue_tag_set(), and
> __blk_mq_update_nr_hw_queues() with __must_hold(&tag_list_lock)
> to document that tag_list_lock must be held when these functions
> are called.
> 
> Add lockdep_assert_held() checks to blk_mq_alloc_sched_ctx_batch() and
> blk_mq_alloc_sched_res_batch() to verify that tag_list_lock is held at
> runtime.
> 
> Finally, use context_unsafe() when initializing ->tag_list and
> ->quiesce_depth in blk_mq_alloc_tag_set(). These fields are lock-
> guarded but are initialized before the tag set is published and
> accessed by other contexts. This avoids false-positive warnings from
> the context analyzer during initialization.
> 
> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
> Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
> ---
>   block/blk-mq-sched.c   |  2 ++
>   block/blk-mq-sched.h   |  6 ++++--
>   block/blk-mq.c         | 14 ++++++++++++--
>   include/linux/blk-mq.h | 15 +++++++++++----
>   4 files changed, 29 insertions(+), 8 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
