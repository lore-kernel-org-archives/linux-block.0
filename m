Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047236;
	b=pOTFqhGMhdpwJOkL7TmngdD1E4tEAi3IinJ8QINEF69zhID6EkNAKJPY0aD0s/yThyAG
	 qVxbUouAqM6aJa+ODf48kWLA7iqFjyL25nD20fgllzaDybZor6l1EYZ6wkpsZLsopPfJB
	 3lst5PvM4gpYw/jGmjrSt7RGIla4XGbA/uySFVgzDCxfbkVPOOl4LZUTui6PZzOamFOfA
	 qWyw62RiBEXRqIW7aO7BQeO/6+75nilu34Jp3rlFy84/KYDJhhgcLKNWhsyV5T0CgZPaK
	 E6Yt2Oq8YBUfJSDBZ6vcouNiXi/eWjX7Px3+w/VgMFt+4a9m6BevzKCFsoFg/9uMGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047236;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=dx6TrCsO2Bvl2OjeVyF2hGKhrjCusqlVciiSYmXofR8=;
	b=S327gNVEZsUTTJcQZiuupB0Y+YmOot0PDKi1NKD2PpSTVex6fgkyOqwa65gHkOReY0/l
	 97uFXCrDooZrHpHePEQAU9LF/NYtcaiUF9TZjjdd6AKnSKwg4gLDQr+zV3vV0ZpbghttF
	 IVWk+sy8vXFwYUmAYFjQQLa500P0Kx0QOHWDkmHwHAB2lgz6WaeTym+Dttrxrn+4gzuiB
	 MspWFPgQmcmUnNM6myZC+Xxs7m8PVu8QuIzNLTks3RZIDBs+SFmENUbqm/cHEDDBiwvAY
	 yvxevgmbhi0Ol/ue3jNK1UflQufrj3C3w8bHtvwwQbgK3whE65yrCMeVs7/EeWZy7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EhBRzGBU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gxAxPRoF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EhBRzGBU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gxAxPRoF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E05606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EhBRzGBU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gxAxPRoF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EhBRzGBU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gxAxPRoF
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A944D21FFF;
	Sat, 12 Dec 2026 03:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797047233; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx6TrCsO2Bvl2OjeVyF2hGKhrjCusqlVciiSYmXofR8=;
	b=EhBRzGBUQQE+56Qz8dPVo3u063LcqFfdVCftTW1qXPZvXKuo1EkGjc0p5TEwnl10e6Jd+b
	+1g8VVCQMHIDPooUvvuAqI0D2TqFzz1pssI6wHNMDFTm2UzsIfIXvPJO18sPy+3IQ2Yq4Y
	6eauCTbmJx8tKUTKjlfEEsTu0eKZ134=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797047233;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx6TrCsO2Bvl2OjeVyF2hGKhrjCusqlVciiSYmXofR8=;
	b=gxAxPRoFTpBya8VVyn0iKudMekCyV3/bSKm4UvNx3rDT1ZGEabDk7sQAJoOnGkjOTCK8bV
	L0Y21MO68CbzQWCA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=EhBRzGBU;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=gxAxPRoF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797047233; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx6TrCsO2Bvl2OjeVyF2hGKhrjCusqlVciiSYmXofR8=;
	b=EhBRzGBUQQE+56Qz8dPVo3u063LcqFfdVCftTW1qXPZvXKuo1EkGjc0p5TEwnl10e6Jd+b
	+1g8VVCQMHIDPooUvvuAqI0D2TqFzz1pssI6wHNMDFTm2UzsIfIXvPJO18sPy+3IQ2Yq4Y
	6eauCTbmJx8tKUTKjlfEEsTu0eKZ134=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797047233;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx6TrCsO2Bvl2OjeVyF2hGKhrjCusqlVciiSYmXofR8=;
	b=gxAxPRoFTpBya8VVyn0iKudMekCyV3/bSKm4UvNx3rDT1ZGEabDk7sQAJoOnGkjOTCK8bV
	L0Y21MO68CbzQWCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C6455134C1;
	Sat, 12 Dec 2026 03:47:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id zuBiFsDDHGvjbQAAD6G6ig
	(envelope-from <bdas@suse.de>); Sat, 12 Dec 2026 03:47:12 +0000
Date: Sat, 12 Dec 2026 09:17:09 +0530
From: Brahmajit Das <bdas@suse.de>
To: axboe@kernel.dk, linux-block@vger.kernel.org
Subject: Re: [PATCH v3] block: release freeze lockdep maps before the freeze
 state can change
Message-ID: <axzDnsBtksNuR3YA@suse.de>
References: <1a109b2a-e5d0-45a2-bb9c-d8afde33b9c5@kernel.dk>
 <20261211185623.994444-1-listout@listout.xyz>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211185623.994444-1-listout@listout.xyz>
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: A944D21FFF
X-Spam-Flag: NO

On Sat, Dec 12, 2026 at 00:26:23 +0530, Brahmajit Das wrote:
> From: Brahmajit Das <bdas@suse.de>
> 
> blk_unfreeze_release_lock() decides which lockdep maps to release from
> q->mq_freeze_disk_dead and q->mq_freeze_queue_dying. They are recorded
> by blk_freeze_set_owner() when a freeze starts at depth zero.
> 
> blk_mq_unfreeze_queue_nomemrestore() reads them after
> __blk_mq_unfreeze_queue() has dropped mq_freeze_lock, when the freeze
> depth may already be zero. A concurrent freezer can then start a new
> freeze and overwrite both fields, so the release no longer matches the
> acquire. syzbot hit this with device-mapper: TABLE_LOAD froze the queue
> of a not yet registered disk (only q_lockdep_map is acquired), and a
> concurrent DEV_REMOVE ran blk_mark_disk_dead(), which set
> QUEUE_FLAG_DYING and started a new freeze before TABLE_LOAD released
> q_lockdep_map:
> 
>   TABLE_LOAD                           DEV_REMOVE
>   blk_mq_freeze_queue()
>     depth 0 -> 1, queue_dying = false
>     acquire q_lockdep_map
>   blk_mq_unfreeze_queue()
>     depth 1 -> 0, owner cleared
>     mutex_unlock(mq_freeze_lock)
>                                        blk_mark_disk_dead()
>                                          set QUEUE_FLAG_DYING
>                                          depth 0 -> 1, queue_dying = true
>     blk_unfreeze_release_lock()
>       queue_dying, skip release
>   return to user space holding q_lockdep_map
> 
> Release the lockdep maps in blk_mq_unfreeze_queue_nomemrestore() while
> still holding mq_freeze_lock. In del_gendisk(), release them before the
> queue can be unfrozen. With that, no caller uses the return value of
> __blk_mq_unfreeze_queue() anymore, so make it return void.
> 
> The race for ->mq_freeze_disk_dead started with
> commit 6f491a8d4b92 ("block: track disk DEAD state automatically for
> modeling queue freeze lockdep"), and
> commit f6661b1d0525 ("block: track queue dying state automatically for
> modeling queue freeze lockdep") extended it to ->mq_freeze_queue_dying.
> 
> Reported-by: syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0c1cc7a4dd90af186bc8
> Fixes: 6f491a8d4b92 ("block: track disk DEAD state automatically for modeling queue freeze lockdep")
> Fixes: f6661b1d0525 ("block: track queue dying state automatically for modeling queue freeze lockdep")
> Signed-off-by: Brahmajit Das <bdas@suse.de>
> ---
> 
> Notes:
>     This patch was prepared with AI assistance (Claude).
>     
>     Changes in v3:
>      - rebase onto for-7.5/block (v2 was based on v7.4-rc6 and didn't apply
>        because of the tag_to_blk_status() prototype change in block/blk.h);
>        no code changes
>     
>     Changes in v2 (Bart Van Assche):
>      - add Fixes: 6f491a8d4b92, where the race on ->mq_freeze_disk_dead began
>      - make blk_mq_do_unfreeze_queue() and __blk_mq_unfreeze_queue() return
>        void, since no caller uses the return value anymore
>      - __del_gendisk(): release the lockdep maps once, before the
>        GD_OWNS_QUEUE check, instead of in both branches
>      - fix the misplaced Signed-off-by (v1 had it below the --- line)
>     
>     v2: https://lore.kernel.org/all/20261211082547.447493-1-listout@listout.xyz/
>     v1: https://lore.kernel.org/all/20261209011211.670741-1-listout@listout.xyz/
>     
>     Testing: syzbot's reproducer did not trigger the warning locally in
>     ~47 minutes, because its device names leak after the first iterations,
>     so I used a small C program that races DM_TABLE_LOAD (empty multipath
>     table) against DM_DEV_REMOVE in a loop. To make the window reliably
>     hittable, both test kernels add msleep(20) for dm queues on the owner
>     unfreeze path: between the unfreeze and the lockdep release before this
>     patch, and after mutex_unlock() with it. With syzbot's config (v1):
>     
>      - unpatched (822ba3a89c78 + delay): "lock held when returning to user
>        space" within seconds; a debug check showed queue_dying changing
>        0->1 under the release, with the remover thread as the new freeze
>        owner, 287 times
>      - patched (+ same delay): ~16000 iterations over ~10 minutes, the race
>        path was hit at least 2313 times, no lockdep warnings, debug_locks
>        still 1
>     
>     v2 and v3 are build-tested only; the blk-mq.c change from v1 is
>     functionally the same. The del_gendisk() hunk is build-tested only; this
>     reproducer doesn't exercise a disk that doesn't own its queue.
> 
>  block/blk-mq.c | 22 +++++++++++++++-------
>  block/blk.h    |  2 +-
>  block/genhd.c  | 10 +++++++---
>  3 files changed, 23 insertions(+), 11 deletions(-)
> 
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index b6b5012a644b..570ac53cae40 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -208,10 +208,9 @@ void blk_mq_freeze_queue_nomemsave(struct request_queue *q)
>  }
>  EXPORT_SYMBOL_GPL(blk_mq_freeze_queue_nomemsave);
>  
> -bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
> +static void blk_mq_do_unfreeze_queue(struct request_queue *q,
> +				     bool force_atomic, bool release_lock)
>  {
> -	bool unfreeze;
> -
>  	mutex_lock(&q->mq_freeze_lock);
>  	if (force_atomic)
>  		q->q_usage_counter.data->force_atomic = true;
> @@ -221,16 +220,25 @@ bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
>  		percpu_ref_resurrect(&q->q_usage_counter);
>  		wake_up_all(&q->mq_freeze_wq);
>  	}
> -	unfreeze = blk_unfreeze_check_owner(q);
> +	/*
> +	 * Release the lockdep maps before dropping mq_freeze_lock. Once the
> +	 * lock is dropped, the freeze depth may already be zero and a new
> +	 * freezer can overwrite ->mq_freeze_disk_dead and
> +	 * ->mq_freeze_queue_dying, which decide what has to be released.
> +	 */
> +	if (blk_unfreeze_check_owner(q) && release_lock)
> +		blk_unfreeze_release_lock(q);
>  	mutex_unlock(&q->mq_freeze_lock);
> +}
>  
> -	return unfreeze;
> +void __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
> +{
> +	blk_mq_do_unfreeze_queue(q, force_atomic, false);
>  }
>  
>  void blk_mq_unfreeze_queue_nomemrestore(struct request_queue *q)
>  {
> -	if (__blk_mq_unfreeze_queue(q, false))
> -		blk_unfreeze_release_lock(q);
> +	blk_mq_do_unfreeze_queue(q, false, true);
>  }
>  EXPORT_SYMBOL_GPL(blk_mq_unfreeze_queue_nomemrestore);
>  
> diff --git a/block/blk.h b/block/blk.h
> index 851a1baf902b..8239e3f194f5 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -54,7 +54,7 @@ const char *blk_status_to_tag(blk_status_t status);
>  blk_status_t tag_to_blk_status(const char *tag);
>  enum req_op str_to_blk_op(const char *op);
>  
> -bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic);
> +void __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic);
>  bool blk_queue_start_drain(struct request_queue *q);
>  bool __blk_freeze_queue_start(struct request_queue *q,
>  			      struct task_struct *owner);
> diff --git a/block/genhd.c b/block/genhd.c
> index 251a5b07baff..490942020bee 100644
> --- a/block/genhd.c
> +++ b/block/genhd.c
> @@ -772,6 +772,13 @@ static void __del_gendisk(struct gendisk *disk)
>  
>  	rq_qos_exit(q);
>  
> +	/*
> +	 * Release before the queue can be unfrozen: once it is, a new freezer
> +	 * may overwrite the state blk_unfreeze_release_lock() depends on.
> +	 */
> +	if (start_drain)
> +		blk_unfreeze_release_lock(q);
> +
>  	/*
>  	 * If the disk does not own the queue, allow using passthrough requests
>  	 * again.  Else leave the queue frozen to fail all I/O.
> @@ -780,9 +787,6 @@ static void __del_gendisk(struct gendisk *disk)
>  		__blk_mq_unfreeze_queue(q, true);
>  	else if (queue_is_mq(q))
>  		blk_mq_exit_queue(q);
> -
> -	if (start_drain)
> -		blk_unfreeze_release_lock(q);
>  }
>  
>  static void disable_elv_switch(struct request_queue *q)
> 
> base-commit: ac7f407c599c188600caccd98ea2c22233bfd7b0
> -- 
> 2.56.1
> 

And I forgot Bart's Reviewed-by tag.
Sorry this was a mess.

-- 
Brahmajit Das
SUSE L3
