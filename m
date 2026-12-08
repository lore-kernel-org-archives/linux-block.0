Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716981;
	b=KlbBuH2rluRdnH+EDuzfsZo0txuBJpC96Ah7oLcmN8cGAr2Mf01CH1as2LfVJPOuD6z5
	 UuNwsknpdFyuzXO7ushx0POp8DSUaPUPXSQsq4nK1tWzTndATJqTxmXQJGefsWuy6Z0HC
	 UYvYCJ6nd++THn3Y0KgwLc8xOKOXk+nZ6BlsQdCEWRSIdPf8w+O0UKQ+d8mVj/olgnuLN
	 vbKqMb7bMsUihNpU6ShxmLW2r4GebsJHqU02yCJTFK1/FUQVhywWAjaZwy+Me8NlfXZE8
	 TjbiHsLETgf9xixJPzOt1FhCKoPyTK8P5oS2w938ZaXFIaMpyKHkeBFqkjw4X2vGILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716981;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=2J5SjeoOIkJn3P3lGUXbrbxQzcHcMTSIwEKgPTA3JRU=;
	b=SE8GPLzOe5gjrDsCozmmybJOb5Mn7CGMurOTV85QUykaM2OBCHQfJzUfSjYjIA4OEPn/
	 lqG/pTMoezeLK4mIlMYOx9/5zzdjcAF8tf7eL6W+iapD9KxuKk0uixOe/4iQbJY/N3SyI
	 7Ks2ScyU84Cu7RVbIehSqqYZvN9ozeEK2MZiTyRNVrCiGdfhulMKp5nhoGZDJxsR3xEdE
	 kpFZE+VSX/NbV3hbBiGI8a3VIu6wFRc+WsTq1aRHgjWIvi0JJzAtm3opdPobjfuDIfwr9
	 vvznLnbTGxp5RGhG7H42/nj3+Y1Yk5doN7gdk2wm/xCVQeCZgFXSCvByXcur6dewF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vbhyuYI2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fjy3aRx0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vbhyuYI2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fjy3aRx0;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92506606A32F
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 08:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92506606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vbhyuYI2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fjy3aRx0;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vbhyuYI2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fjy3aRx0
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E483420025;
	Tue,  8 Dec 2026 08:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796716977; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2J5SjeoOIkJn3P3lGUXbrbxQzcHcMTSIwEKgPTA3JRU=;
	b=vbhyuYI2dkzo+sdy6a4GzBSUdpkYiYqhlRoJG0MzRLRX28dgDu7q7ZIlFIDH6olsSjIUC0
	swQLU8xIG5cbbgW048U+WUksOaIrsN1UOglJLe0deP6JCrSovV4CW8Xu6a0mcosfBSQd3G
	ym/x8MJ5euori0hjPjC0qvnirlgPkJk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796716977;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2J5SjeoOIkJn3P3lGUXbrbxQzcHcMTSIwEKgPTA3JRU=;
	b=fjy3aRx0TJFb6sE3UpqGQsuy6XZgAZ31sauOcnSNSxfZ4MmeGlpDdG4A3AnyED2so1rEMc
	cKrCKsItAuACq3AQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=vbhyuYI2;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=fjy3aRx0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796716977; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2J5SjeoOIkJn3P3lGUXbrbxQzcHcMTSIwEKgPTA3JRU=;
	b=vbhyuYI2dkzo+sdy6a4GzBSUdpkYiYqhlRoJG0MzRLRX28dgDu7q7ZIlFIDH6olsSjIUC0
	swQLU8xIG5cbbgW048U+WUksOaIrsN1UOglJLe0deP6JCrSovV4CW8Xu6a0mcosfBSQd3G
	ym/x8MJ5euori0hjPjC0qvnirlgPkJk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796716977;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2J5SjeoOIkJn3P3lGUXbrbxQzcHcMTSIwEKgPTA3JRU=;
	b=fjy3aRx0TJFb6sE3UpqGQsuy6XZgAZ31sauOcnSNSxfZ4MmeGlpDdG4A3AnyED2so1rEMc
	cKrCKsItAuACq3AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6A817134C6;
	Tue,  8 Dec 2026 08:02:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EIKTELC5F2sLCwAAD6G6ig
	(envelope-from <hare@suse.de>); Tue, 08 Dec 2026 08:02:56 +0000
Message-ID: <f7d18d38-68ad-4280-adf0-8b1a386911ac@suse.de>
Date: Tue, 8 Dec 2026 09:02:55 +0100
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
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, bvanassche@acm.org,
 hch@lst.de, kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
 mkhalfella@purestorage.com, josef@toxicpanda.com, tom.leiming@gmail.com,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <20261208072646.3132859-10-nilay@linux.ibm.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261208072646.3132859-10-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[12];
	FREEMAIL_TO(0.00)[linux.ibm.com,kernel.dk,acm.org,lst.de,kernel.org,columbia.edu,purestorage.com,toxicpanda.com,gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.00
X-Spam-Level: 
X-Rspamd-Queue-Id: E483420025

On 12/8/26 8:26 AM, Nilay Shroff wrote:
> set->update_nr_hwq_lock is a read-write semaphore. Annotate functions
> that require this lock to be held by the caller, distinguishing between
> exclusive and shared ownership using __must_hold() and
> __must_hold_shared(), respectively.
> 
> Annotate __blk_mq_update_nr_hw_queues(), blk_mq_elv_switch_none(),
> blk_mq_alloc_sched_res_batch(), blk_mq_alloc_sched_ctx_batch(),
> blk_mq_elv_switch_back(), blk_mq_update_nr_requests() and
> elv_update_nr_hw_queues() with __must_hold() since they require
> exclusive ownership of set->update_nr_hwq_lock.
> 
> Annotate elevator_set_default(), elevator_set_none(), elevator_switch(),
> elevator_change_done(), and elevator_change() with __must_hold_shared().
> The elevator switching functions are invoked from multiple code paths,
> some holding set->update_nr_hwq_lock exclusively and others holding it
> in shared mode. An exclusive lock holder also satisfies a shared lock
> requirement, allowing the context analyzer to validate these functions
> when called from either locking context.
> 
> Additionally, add missing lockdep_assert_xxx() checks to relevant
> functions that require exclusive or shared ownership of
> set->update_nr_hwq_lock. These assertions verify the locking
> requirements at runtime and complement the context annotations.
> 
> The context analyzer cannot determine that set->update_nr_hwq_lock and
> q->tag_set->update_nr_hwq_lock refer to the same lock. Pass
> struct blk_mq_tag_set * explicitly to blk_mq_elv_switch_none() and
> blk_mq_elv_switch_back() so its locking requirement can be expressed
> using __must_hold(&set->update_nr_hwq_lock).
> 
> Finally, add_disk_fwnode() conditionally acquires
> set->update_nr_hwq_lock in shared mode for blk-mq queues before calling
> blk_register_queue(). Since blk_register_queue() invokes
> elevator_set_default(), which requires the set->update_nr_hwq_lock to
> be held in shared mode, add lockdep_assert_held_read() before
> blk_register_queue() invokes elevator_set_default(). A
> __must_hold_shared(&set->update_nr_hwq_lock) annotation on
> blk_register_queue() cannot express this conditional locking
> requirement, as the lock is only held for blk-mq queues. Besides
> checking the lock at runtime, lockdep_assert_held_read() also invokes
> __assume_shared_ctx_lock(), informing the context analyzer that the lock
> is held in shared mode. Similarly, del_gendisk() conditionally acquires
> set->update_nr_hwq_lock in shared mode for blk-mq queues before calling
> blk_unregister_queue(). Add the same assertion in blk_unregister_queue()
> before calling elevator_set_none() for a similar reason.
> 
> Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
> ---
>   block/blk-mq-sched.h |  2 ++
>   block/blk-mq.c       | 20 ++++++++++++++------
>   block/blk-mq.h       |  3 ++-
>   block/blk-sysfs.c    |  8 ++++++--
>   block/blk.h          |  9 ++++++---
>   block/elevator.c     | 11 +++++++++++
>   6 files changed, 41 insertions(+), 12 deletions(-)
> 
> diff --git a/block/blk-mq-sched.h b/block/blk-mq-sched.h
> index 5f3583fdfd47..530706a0d732 100644
> --- a/block/blk-mq-sched.h
> +++ b/block/blk-mq-sched.h
> @@ -31,9 +31,11 @@ int blk_mq_alloc_sched_res(struct request_queue *q,
>   		unsigned int nr_hw_queues);
>   int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
>   		struct blk_mq_tag_set *set, unsigned int nr_hw_queues)
> +	__must_hold(&set->update_nr_hwq_lock)
>   	__must_hold(&set->tag_list_lock);
>   int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
>   		struct blk_mq_tag_set *set)
> +	__must_hold(&set->update_nr_hwq_lock)
>   	__must_hold(&set->tag_list_lock);
>   void blk_mq_free_sched_ctx_batch(struct xarray *elv_tbl);
>   void blk_mq_free_sched_tags(struct elevator_tags *et,
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index b7c124f7b7bc..430c45603ea4 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -5064,6 +5064,8 @@ struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
>   	struct blk_mq_hw_ctx *hctx;
>   	unsigned long i;
>   
> +	lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
> +
>   	blk_mq_quiesce_queue(q);
>   
>   	if (blk_mq_is_shared_tags(set->flags)) {
> @@ -5118,11 +5120,14 @@ struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
>   /*
>    * Switch back to the elevator type stored in the xarray.
>    */
> -static void blk_mq_elv_switch_back(struct request_queue *q,
> -		struct xarray *elv_tbl)
> +static void blk_mq_elv_switch_back(struct blk_mq_tag_set *set,
> +		struct request_queue *q, struct xarray *elv_tbl)
> +	__must_hold(&set->update_nr_hwq_lock)
>   {
>   	struct elv_change_ctx *ctx = xa_load(elv_tbl, q->id);
>   
> +	lockdep_assert_held_write(&q->tag_set->update_nr_hwq_lock);
> +

Hmm? Why did you introduce a new parametere 'set' here, while
keep on referencing 'q->tag_set' ?

The remaining bits look okay.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
