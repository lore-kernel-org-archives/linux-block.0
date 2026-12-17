Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532769;
	b=zMD4rZHCaaq3FTRko8oVcOP/Ozkd59tvb4euir6wBxaDOgY6RtAgvz8Dp0E6Jbz/a2pQ
	 K7SblAjvvZPwJKhpbZ7btsqIsuX9+8ih21BGj1+ZBJwuh2PjzrwMHpzbBYus+nEXxtQWq
	 owzhPGJ33eTyctd5FOpL1yN4TVkKC9lo/uVTZfEdPxgz3MO2UXX6Kpkqpk7FtPK/ttePj
	 /V1xPDEDr/bilZNfErvDLE6jeoWVwP1AQXf9aQEERGOV3xSvrGVxTHD+fkB9NzGqKh6l5
	 ZE1LxjJ8DqJCqeQZrUwWtFQxzKEzO8h4dqDJoz6JGv52pjtCm2ykmL4IfyzyzVOe1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kcRL/FlOwE73q9QztSpNXzKk0WaNMgy3X0JMIeV2K4Q=;
	b=1/jQYCSt9g2bWmJh+OGobDKaPEiCM7YVwqNF+8l0Icm6SfLCLLqGENaNwW+ML7WLPYHJ
	 BsLZyJ6kin4fVxwMsu2y+VSQ9bKts6zwJX3IqSSVQOacsWCB0Oytnxu2lm5tWjDZT6MvE
	 6GEPs0lYQQfEdFLI0/pgImzXfaNfkVotWLgfmeNHHnfK6O0GGbA0CN/lr5q6ukWgXud/b
	 n4Au3Db0QuxVUIUX5jH15DVhj5DQ+zwmfB78kYnbeRQQHxnI3H9SqpYq89H65B5bJ9g2E
	 GBQcFTGSOAcHZo2fzFcXCSHP+0SoLf2LYHuZEwcUrBLAc8PqzCGuOvcCs+gqV0q9/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=iGSI++xT;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94D9606A323;
	Thu, 17 Dec 2026 18:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94D9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=iGSI++xT
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr01r1Y7Wzlfvq0;
	Thu, 17 Dec 2026 18:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797532762; x=1800124763; bh=kcRL/FlOwE73q9QztSpNXzKk
	0WaNMgy3X0JMIeV2K4Q=; b=iGSI++xT3TD3ETz5COLSIXMPDAqJXoNpwgo/hBk9
	aRpRURFqPZMIUo4wF9NSGBCHXAxmhHRMYj5HyIo2TmqAS7ERBif84GEnVovFkRSu
	Uom/3OBwmFqs8mnMlNf5bHaT29a/TanJQfsYyeIXNHZO2I8bZ5j/1n9EMWUhMeZq
	8/hI8zsIqicalRUYrWOgz2AlLCibpMJc/Gq8W15mlZVNi7rGVjUF+KjYF1bPThq3
	oR1uzWOU8kb1Zkp0hxAlXTfK8oMt7RduElWE4pku26LKI4f2MxdQLfm6lfCVcut6
	pGo7oZJCGl32c85IodImuXa7zXprgJ+EDFd6Ll9vWyIfuQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Qqh46ixhsEyN; Thu, 17 Dec 2026 18:39:22 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr01k3hcJzlfvpy;
	Thu, 17 Dec 2026 18:39:22 +0000 (UTC)
Message-ID: <d6e8710d-6078-4f04-8715-be08b7833f6b@acm.org>
Date: Thu, 17 Dec 2026 10:39:21 -0800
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
Subject: Re: [PATCH v2] block, bfq: hold queue refs while updating insert
 stats
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>, yukuai@fygo.io,
 axboe@kernel.dk
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com,
 25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
References: <20261217174955.580554-1-26031212468@stu.xidian.edu.cn>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261217174955.580554-1-26031212468@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 9:49 AM, Haoli Zhang wrote:
 > The request can be dispatched and completed after bfq_insert_request()
 > releases bfqd->lock, while bfq_update_insert_stats() still uses bfqq.
 > Completion drops the request's queue reference, allowing queue freezing
 > and elevator teardown to free bfqq and bfqd before the statistics update
 > finishes.
 >
 > Take a temporary reference on both bfqq and the request queue before
 > dropping bfqd->lock. Track the bfqq reference separately so it is not
 > counted as a process reference by bfqq_process_refs(). Drop both
 > references after the statistics update.

Note that bfqq can also be freed without elevator teardown while
bfq_update_insert_stats() runs, e.g. when blk_mq_requeue_work() calls
bfq_insert_request() from a kworker while the submitting task exits via
bfq_exit_icq(), or when CLONE_IO threads share a bic and race with
merge, split, cgroup, or ioprio updates.

That said, instead of adding a new refcount, touching q->q_usage_counter
from BFQ, and taking bfqd->lock twice per inserted request, have you
considered moving both bfq_update_insert_stats() and
bfq_update_dispatch_stats() back under bfqd->lock and dropping
q->queue_lock from them? Commit 24bfd19bb789 split them out when these
stats were gated on CONFIG_BFQ_GROUP_IOSCHED; today they are under the
debug-only, default-off CONFIG_BFQ_CGROUP_DEBUG, and all other debug
stat updaters already run under bfqd->lock (except
bfqg_stats_update_completion(), which is lockless). Both would need to
move together so they do not race on bfqg->stats.flags and start_*_time.
Doing so would also eliminate pre-existing bfqd->lock vs. q->queue_lock
mismatches on bfqq->entity.parent (modified by bfq_bic_update_cgroup()
-> bfq_bfqq_move() without q->queue_lock), bfqg->bfqd->in_service_queue,
and bfqg->stats.flags, including the PREEMPT_RT window where
spin_lock_irq(&q->queue_lock) does not defer RCU callbacks from
blkg_free_workfn() -> bfq_pd_free().

If keeping the stats update outside bfqd->lock is still preferred, an
alternative that avoids stats_ref and the second bfqd->lock acquisition
is to expose and use bfqg_and_blkg_get() / bfqg_and_blkg_put() on bfqg
(along with snapshotting whether bfqq == bfqd->in_service_queue under
bfqd->lock), since bfqg_stats_update_io_add() only uses bfqq for that
comparison and bfqg_stats_set_start_group_wait_time(bfqg,
bfqq_group(bfqq)), which is already a no-op when bfqq has not moved.

 > ---

Since the subject is tagged [PATCH v2], please include a brief changelog
here summarizing what changed since v1.

 > diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
 > --- a/block/bfq-iosched.c
 > +++ b/block/bfq-iosched.c
 > @@ -1201,9 +1201,10 @@
 >  static int bfqq_process_refs(struct bfq_queue *bfqq)
 >  {
 >  	return bfqq->ref - bfqq->entity.allocated -
 >  		bfqq->entity.on_st_or_in_serv -
 > -		(bfqq->weight_counter != NULL) - bfqq->stable_ref;
 > +		!!bfqq->weight_counter - bfqq->stable_ref -
 > +		bfqq->stats_ref;
 >  }

Converting (bfqq->weight_counter != NULL) to !!bfqq->weight_counter is
unrelated to this fix; please drop it.

 > @@ -5600,8 +5601,9 @@
 >  	bfqq->ref = 0;
 > +	bfqq->stats_ref = 0;
 >  	bfqq->bfqd = bfqd;

If stats_ref is kept, this is redundant because bfqq is allocated with
__GFP_ZERO in bfq_get_queue() and oom_bfqq is embedded in
kzalloc_node()-allocated bfqd (stable_ref is not re-zeroed here either).

 > @@ -6283,12 +6285,32 @@
 > +#ifdef CONFIG_BFQ_CGROUP_DEBUG
 > +	if (bfqq) {
 > +		/*
 > +		 * The request may complete as soon as the scheduler lock is
 > +		 * released. Keep the queue and bfqq alive while updating stats.
 > +		 */
 > +		bfqq->ref++;
 > +		bfqq->stats_ref++;
 > +		percpu_ref_get(&q->q_usage_counter);
 > +	}
 > +#endif

I/O schedulers should not manipulate q->q_usage_counter directly.
blk_mq_dispatch_list() already guards ops.insert_requests() with
percpu_ref_get()/percpu_ref_put(&q->q_usage_counter), while
blk_mq_insert_request() does not. Taking the reference here is redundant
on the unplug path and still drops it before returning to
blk_mq_insert_request(), leaving a window where an elevator switch can
release the scheduler module reference before ops.insert_requests()
returns. If a q->q_usage_counter reference is needed across
ops.insert_requests(), it belongs in blk_mq_insert_request() rather than
BFQ.

 >  	spin_unlock_irq(&bfqd->lock);
 >
 >  	bfq_update_insert_stats(q, bfqq, idle_timer_disabled,
 >  				cmd_flags);

Please also update the stale comment inside bfq_update_insert_stats()
claiming that bfqq can only disappear through the current process, if
this call remains outside bfqd->lock.

 > +#ifdef CONFIG_BFQ_CGROUP_DEBUG
 > +	if (bfqq) {
 > +		spin_lock_irq(&bfqd->lock);
 > +		bfqq->stats_ref--;
 > +		bfq_put_queue(bfqq);
 > +		spin_unlock_irq(&bfqd->lock);
 > +		blk_queue_exit(q);

blk_queue_exit() is not exported, so this breaks linking when
CONFIG_IOSCHED_BFQ=m and CONFIG_BFQ_CGROUP_DEBUG=y. It is also
asymmetric with percpu_ref_get(&q->q_usage_counter) above (the matching
helper is percpu_ref_put(&q->q_usage_counter), which is static inline).

Also, re-acquiring bfqd->lock here largely defeats the motivation of
commit 24bfd19bb789.

 > +	}
 > +#endif
 >  }
 > diff --git a/block/bfq-iosched.h b/block/bfq-iosched.h
 > --- a/block/bfq-iosched.h
 > +++ b/block/bfq-iosched.h
 > @@ -247,8 +247,10 @@
 >  	/* reference counter */
 >  	int ref;
 >  	/* counter of references from other queues for delayed stable merge */
 >  	int stable_ref;
 > +	/* counter of temporary references held during stats updates */
 > +	int stats_ref;
 >  	/* parent bfq_data */
 >  	struct bfq_data *bfqd;

If stats_ref is kept, placing it here unconditionally adds 8 bytes (4
bytes plus 4 bytes of padding) to struct bfq_queue on 64-bit even when
CONFIG_BFQ_CGROUP_DEBUG=n. Please guard it (and its use in
bfqq_process_refs()) with #ifdef CONFIG_BFQ_CGROUP_DEBUG.

Thanks,

Bart.
