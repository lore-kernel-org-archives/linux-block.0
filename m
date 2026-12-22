Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939354;
	b=FeAPUFlKJ2W9u1LB3DS0SLjKLmei2Ojy57AxSECdb5F9AdgHPw10VnmyCfCnzmj1txll
	 OMjZMV6ty55APH1iw6E77jRl2QvPrGczeVCiytIgUqAVGYbahbBiMHOiXZfwXENiQCvnK
	 kitxP2QCkY2Xqyba2DKO7n+lJSbhEttV9Yolkx8ReGQppDhojyYL5UtZyH9YHDqBTemtn
	 P/pxllDjst4muaKfDKP1sP7gDZMBHHsStdz90ey0u5VHBZP1Yty8tV1arDMFtDjTZz76M
	 QBiTM8SByFbyykhZY/K1l96KGG0cucdAbS3pMxsNaVxVDetFeprF5kUWJHhmM3w0w5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939354;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=tuvfIMqfSLhhb3u6+jeksDS+D8+lzpkEKBCXipSd9Tk=;
	b=vOyGWIl4Yoy4i8TTOtbPn7naXSE92RKIcdMRC1e1mmtQRJb7nynaNq0izaNmgPmCrvRC
	 mZBX04ZXDV1kpmNKb33DfjmUWHDUuSke4voWBOovPCWLn8YYyP7gnGoDOXKS3Hy6thsKz
	 wyzwABE9MwGyhVj5FAPXybOnb+QlJ4Y64wtPnuIf025bbalfJ9aCsIrnp5LdgEFlmKaUl
	 dgvWsrp/CgcLouOUgf0BkEJ8rq/+axLBVECvDGvMpctyr6AqmgTXl6m+3ebFnzsZz/2PP
	 mNqTkLy2l+me9RwtxI+38JMe13sTByCKcM+NVn11pc6zGSah0WTuYRg3GBgnhRlOLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="Ozm/6/Kp";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="3P/6/e9S";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="Ozm/6/Kp";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="3P/6/e9S";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D2F606A68E;
	Tue, 22 Dec 2026 11:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D2F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Ozm/6/Kp;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3P/6/e9S;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Ozm/6/Kp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3P/6/e9S
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B7E361F455;
	Tue, 22 Dec 2026 11:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797939350; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tuvfIMqfSLhhb3u6+jeksDS+D8+lzpkEKBCXipSd9Tk=;
	b=Ozm/6/KpKkKNM/XSblQWDG0LckYNZIUteF856HRao2iFSDivpG8DNB+jpOFtH6g42W3VB2
	bJe8Z79U0uSd7PYtfQFAee8dKK1/m/RiIjPSdblAF5VRm9BRV4kAYjcAhZaSne2u7vDb0t
	Tf7p7Isj0io1ashvTf/J12c+kDA+ay8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797939350;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tuvfIMqfSLhhb3u6+jeksDS+D8+lzpkEKBCXipSd9Tk=;
	b=3P/6/e9SuL/x+ZIsk6u6ggQAb3cShNVdSneoRgf4Q9m8OhGJtT2+WRrfHZjQqdWKKrupEP
	totmbXlVZMBKReDg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="Ozm/6/Kp";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="3P/6/e9S"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797939350; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tuvfIMqfSLhhb3u6+jeksDS+D8+lzpkEKBCXipSd9Tk=;
	b=Ozm/6/KpKkKNM/XSblQWDG0LckYNZIUteF856HRao2iFSDivpG8DNB+jpOFtH6g42W3VB2
	bJe8Z79U0uSd7PYtfQFAee8dKK1/m/RiIjPSdblAF5VRm9BRV4kAYjcAhZaSne2u7vDb0t
	Tf7p7Isj0io1ashvTf/J12c+kDA+ay8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797939350;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tuvfIMqfSLhhb3u6+jeksDS+D8+lzpkEKBCXipSd9Tk=;
	b=3P/6/e9SuL/x+ZIsk6u6ggQAb3cShNVdSneoRgf4Q9m8OhGJtT2+WRrfHZjQqdWKKrupEP
	totmbXlVZMBKReDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 93E8A13637;
	Tue, 22 Dec 2026 11:35:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VG6bIJZgKmuhFQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 22 Dec 2026 11:35:50 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 24B271C0F23; Tue, 22 Dec 2026 12:35:50 +0100 (CET)
Date: Tue, 22 Dec 2026 12:35:50 +0100
From: Jan Kara <jack@suse.cz>
To: Xing Ma <maxing.lan@bytedance.com>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Yu Kuai <yukuai@fygo.io>, Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
	Jan Kara <jack@suse.cz>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] blk-wbt: cap wb_recent_wait() boost to wb_normal
 under close_io()
Message-ID: <jcm7wiif6fanc7lm7ewnt4rolsafo2hnr6cnacyxbbozncxoer@y453ray2gkls>
References: <20261222112038.1308046-1-maxing.lan@bytedance.com>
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
In-Reply-To: <20261222112038.1308046-1-maxing.lan@bytedance.com>
X-Rspamd-Queue-Id: B7E361F455
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-9.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -9.21

On Tue 22-12-26 11:20:38, Xing Ma wrote:
> In get_limit(), wb_recent_wait() currently shares the REQ_HIPRIO branch
> and unconditionally raises the writeback depth limit to max_depth.
> Under sustained buffered writes, foreground writers regularly sleep in
> balance_dirty_pages(), keeping wb_recent_wait() (last_bdp_sleep + HZ)
> true almost continuously.
> 
> When recent read activity is present (close_io(), within 100ms of a
> read bio submission or completion), non-REQ_HIPRIO buffered writeback
> therefore bypasses close_io() and receives max_depth (~2x wb_normal and
> 4x wb_background) whenever max_depth > 2 -- for default_depth=16 and
> blk_queue_depth() == 1023, that is 767 vs 384 at step -6, 31 vs 16 at
> step -1, 16 vs 8 at step 0, 8 vs 4 at step 1, and 4 vs 2 at step 2.
> 
> Split wb_recent_wait() out of the REQ_HIPRIO branch in get_limit():
> 
> - Keep REQ_HIPRIO (REQ_SYNC | REQ_META | REQ_PRIO | REQ_SWAP) at
>   max_depth.  As in the existing !wb_recent_wait() path, non-swap
>   REQ_HIPRIO shares WBT_RWQ_BG with lower-limit async writeback (only
>   REQ_SWAP uses WBT_RWQ_SWAP), so capping async writeback at wb_normal
>   extends that wait-queue sharing to dirty-throttled writeback; giving
>   REQ_HIPRIO its own wait queue is orthogonal.
> - When wb_recent_wait() and close_io() are both true, cap the limit at
>   wb_normal instead of max_depth.  Dirty-throttled writers retain ~2x
>   wb_background depth while roughly halving async writeback depth
>   competing with reads when max_depth > 2 (for default_depth=16,
>   step 0..4 gives 8->4->2->2->1 since calc_wb_limits() sets
>   wb_normal == max_depth for max_depth <= 2).  When reads stay within
>   min_lat_nsec, LAT_OK still scales scale_step negative (up to
>   wb_normal = 3/8 of queue_depth).
> - When wb_recent_wait() is true and !close_io(), retain max_depth so
>   buffered writeback without recent read activity is unchanged.
> 
> Leave wbt_rqw_done() unchanged: under wb_recent_wait(), it continues to
> use limit = wb_normal (regardless of blk_queue_write_cache()) and wakes
> waiters once inflight < wb_normal and wb_normal - inflight >=
> wb_background / 2 (or !inflight).
> 
> Tested in KVM (8 vCPU, 8 GiB RAM, ext4 on virtual NVMe with
> nr_requests=1023, wbt_lat_usec=2000, vm.dirty_background_bytes=128M,
> vm.dirty_bytes=512M; strictly interleaved A/B pairs; paired delta is
> median of per-pair ratios):
> 
> - 6000 MiB write-to-drain (2x 3000 MiB 512KB buffered psync over
>   separate 1500 MiB files + end_fsync + sync) with concurrent 15 IOPS
>   4KB direct randread (QD=1) and 20 IOPS 4KB fsync (5 pairs; 99-100%
>   of wbt_timer windows in step <= 2):
>   * write-cache=on: read mean 16.67 -> 9.08ms (paired -39.5%, 5/5),
>     read P95 65.80 -> 42.73ms (-38.2%, 5/5); fsync P95 168.8 -> 135.3ms
>     (-17.4%, 5/5), mean 43.3 -> 45.3ms (+4.9%); drain 5.36 -> 5.11s
>     (paired 0.0%, range -4.6%..+4.7%), write P99 17.2 -> 16.9ms (-1.7%);
>     wbt_timer inflight avg step -1: 19.9 -> 13.9, step 0: 10.2 -> 7.1.
>   * write-cache=off: read mean 18.04 -> 11.21ms (paired -26.6%, 5/5),
>     read P95 68.68 -> 57.93ms (-37.0%, 5/5); fsync P95 179.3 -> 141.6ms
>     (-31.3%, 4/5), mean 46.7 -> 45.3ms (-2.7%); drain 5.36 -> 5.18s
>     (paired +1.4%, range -23.0%..+5.3%), write P99 17.2 -> 17.8ms
>     (+1.2%); inflight avg step -1: 18.4 -> 13.2, step 0: 11.9 -> 7.4.
> - 15s-overlap write-burst then read (2x 512KB writers 0..23s, 4KB direct
>   randread QD=8 rate_iops=400 8..23s, write-cache=on, 3 pairs):
>   read mean 13.25 -> 10.83ms (-18.3%, 3/3), P95 78.12 -> 58.98ms
>   (-24.5%, 3/3); device writes paired +1.2% (-4.7%..+7.8%).
> - 30s trickle-read (15 IOPS) and 20s 4x 4KB random buffered writes +
>   15 IOPS reads (write-cache=on, 3 pairs each):
>   read mean 17.99 -> 10.96ms (-25.0%, 3/3) and 1.28 -> 0.93ms (-24.3%,
>   3/3), P95 66.85 -> 47.97ms and 4.29 -> 2.80ms, at the cost of paired
>   median device writes -6.1% (-8.8%..+0.7%) and -5.7% (-9.2%..+8.6%).
> 
> Signed-off-by: Xing Ma <maxing.lan@bytedance.com>

This makes some sense. But I'm wondering: Are you using blk-wbt somewhere
in production? Because I thought it's mostly replaced by other finer
grained IO controllers these days... Anyway feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes since v1:
> - Drop the wbt_rqw_done() change so write-cache devices do not fall back
>   to limit = 0 drain-to-zero stalls while wb_recent_wait() is active.
> - Drop the scale_step > 0 gate (rq_depth_throttled()) and blk-rq-qos.{c,h}
>   changes; cap wb_recent_wait() at wb_normal whenever close_io() is true
>   instead of introducing a cliff at scale_step 0 <-> 1.
> - Re-measure with strictly interleaved A/B pairs across write-cache=on
>   and write-cache=off, write-to-drain, fsync, write-burst, and random
>   write workloads.
> - Expand Cc list to active block/writeback reviewers.
> 
> v1: https://lore.kernel.org/linux-block/20261202003837.3486664-1-maxing.lan@bytedance.com/
> 
>  block/blk-wbt.c | 26 +++++++++++++-------------
>  1 file changed, 13 insertions(+), 13 deletions(-)
> 
> diff --git a/block/blk-wbt.c b/block/blk-wbt.c
> index 953d400fd0137..2d7e97c48b7df 100644
> --- a/block/blk-wbt.c
> +++ b/block/blk-wbt.c
> @@ -542,22 +542,22 @@ static inline unsigned int get_limit(struct rq_wb *rwb, blk_opf_t opf)
>  		return rwb->wb_background;
>  
>  	/*
> -	 * At this point we know it's a buffered write. If this is
> -	 * swap trying to free memory, or REQ_SYNC is set, then
> -	 * it's WB_SYNC_ALL writeback, and we'll use the max limit for
> -	 * that. If the write is marked as a background write, then use
> -	 * the idle limit, or go to normal if we haven't had competing
> -	 * IO for a bit.
> +	 * At this point we know it's a buffered write. Allow REQ_HIPRIO
> +	 * (sync, metadata, prio, or swap writes) up to max_depth.
> +	 * When a task recently waited in balance_dirty_pages(), cap
> +	 * non-hiprio writeback at wb_normal while close_io() sees recent
> +	 * read activity so sustained buffered writes do not bypass read
> +	 * protection, and keep max_depth otherwise.  For other writes,
> +	 * use wb_background if marked REQ_BACKGROUND or under close_io(),
> +	 * and wb_normal otherwise.
>  	 */
> -	if ((opf & REQ_HIPRIO) || wb_recent_wait(rwb))
> +	if (opf & REQ_HIPRIO)
>  		limit = rwb->rq_depth.max_depth;
> -	else if ((opf & REQ_BACKGROUND) || close_io(rwb)) {
> -		/*
> -		 * If less than 100ms since we completed unrelated IO,
> -		 * limit us to half the depth for background writeback.
> -		 */
> +	else if (wb_recent_wait(rwb))
> +		limit = close_io(rwb) ? rwb->wb_normal : rwb->rq_depth.max_depth;
> +	else if ((opf & REQ_BACKGROUND) || close_io(rwb))
>  		limit = rwb->wb_background;
> -	} else
> +	else
>  		limit = rwb->wb_normal;
>  
>  	return limit;
> 
> base-commit: 84b1d659bedade0187d08a00c316bd05a29a33e2
> -- 
> 2.39.5
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
