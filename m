Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819721;
	b=3HF9ENatq8dd6CmjXDj3+MB2rTOwPK/evnvF1TFlVasplM37ifV+SttM7NCHhyG9Gl3V
	 eNWRzFUpfPv2XXBjZUor3teZ2SBEMuFU5iXCD9TbRClagMs8/pe/f+w6IRJun/kJ9eYbQ
	 wz6/x2m+2hl/aAYLNUXTX2+HLP9C72jn5K3i65B+ogAO0W2wmX+a3PYuu8ml4+5/U75ME
	 J8IJ/v01ESSV1FN95WqkC4d3hOeTk07GCobE+OxPoj1RxMDkFiYvKDDINO9/go73Pofl6
	 h7ILLSWWp1c4Nk8XnUUCtSDo0mkO3l9sn7ggl9yTZKod3G8ElfDRZbWwv19HxJ/qezA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819721;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=qaQr8LzUWZE/COkmOTtiLZGF5Zxqft6SgkY9AFYey40=;
	b=5Lxle7Aai1xhwCPAzRDNZrUXgnnY99RpwCJiNXV4PVKVwwB0zJF3Q+VJUlrHF7v+9AJN
	 vmLkXn8M/XzuwHORhEmMLdf2eQsMdFItuqIFRV7tRSWcE2lPhS94fDwcXdGOyhPzcZWXz
	 fDCymY929k5l4fZRV++GzgLB1lrLxZGojnSNI6lnTbpFHBtU9w19T3GodttFZOHofOTAT
	 RoZnVcOLA2czNu41wYRVlbOmnmet/qpYDFIoCqMBRQDAnBZu5uMyg4oQa1dFPGHsHUUZZ
	 1wUmbocYbGb2c8v1n5BMS8BxGKqYUmZkBqN/rpAm067kB2yA0E3yOIviHH5AYCWAtgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TwdfpWRv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC862606A31A
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 02:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC862606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TwdfpWRv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797819718;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qaQr8LzUWZE/COkmOTtiLZGF5Zxqft6SgkY9AFYey40=;
	b=TwdfpWRvijw6sW6FTSKMP6ukQPYH6aUF/BVTCjs1xJIhxB3Ju82fsevULUkNmDuC413A2h
	j+LXLxSyYB2dOGctNv7rlQRZiMcyxHxFHiyIXZFIoj+kAvjd4flG/+MuMjJ6vhHd+mCpTk
	4U41vurXnr2XDt9pIhBpAMW4xQkzaVs=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-115-DU9T8Oq8PsixYvrfgd__dg-1; Mon,
 21 Dec 2026 02:21:56 +0000
X-MC-Unique: DU9T8Oq8PsixYvrfgd__dg-1
X-Mimecast-MFC-AGG-ID: DU9T8Oq8PsixYvrfgd__dg_1797819714
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2E183195608C;
	Mon, 21 Dec 2026 02:21:54 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 20E33180034C;
	Mon, 21 Dec 2026 02:21:53 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BL2LprF2929298
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 21:21:52 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BL2LoIW2929263;
	Sun, 20 Dec 2026 21:21:50 -0500
Date: Sun, 20 Dec 2026 21:21:50 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
        Tejun Heo <tj@kernel.org>, Christoph Hellwig <hch@infradead.org>,
        John Garry <john.garry@linux.dev>, Alasdair Kergon <agk@redhat.com>,
        Mike Snitzer <snitzer@kernel.org>,
        Mikulas Patocka <mpatocka@redhat.com>, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH 3/8] dm mpath: Offline GD_DEAD path disks on clone and
 activation
Message-ID: <ayiNPjBIg5HWa_L2@redhat.com>
References: <cover.1797540420.git.bvanassche@acm.org>
 <2527a09d26b1346145ed0e55dcc30a7b78e3bbce.1797540420.git.bvanassche@acm.org>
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
In-Reply-To: <2527a09d26b1346145ed0e55dcc30a7b78e3bbce.1797540420.git.bvanassche@acm.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Thu, Dec 17, 2026 at 12:53:15PM -0800, Bart Van Assche wrote:
> For shared request_queues whose dead gendisk has not been released yet
> because an opener keeps the path device alive, __del_gendisk() unfreezes
> the shared queue for passthrough requests.  Request-based dm-multipath
> can allocate and dispatch cloned requests on that path when GD_DEAD is
> already set, because dm-mpath only checks blk_queue_dying(q) which
> remains false for a shared queue.
> 
> Check GD_DEAD on the path's bdev->bd_disk in multipath_clone_and_map()
> (both before and after blk_mq_alloc_request()) and in
> activate_or_offline_path(), offlining and delaying requeue instead of
> dispatching cloned requests to dead path disks.
> 
> Fixes: 6f8191fdf41d ("block: simplify disk shutdown")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> ---
>  drivers/md/dm-mpath.c | 25 ++++++++++++++++++-------
>  1 file changed, 18 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
> index d2e94b96d2e4..6f8e381169c4 100644
> --- a/drivers/md/dm-mpath.c
> +++ b/drivers/md/dm-mpath.c
> @@ -535,15 +535,15 @@ static int multipath_clone_and_map(struct dm_target *ti, struct request *rq,
>  
>  	bdev = pgpath->path.dev->bdev;
>  	q = bdev_get_queue(bdev);
> +	if (unlikely(test_bit(GD_DEAD, &bdev->bd_disk->state)))
> +		goto offline_path;

I don't really understand why this check is necessary. It keeps us from
allocating the request instead of doing the work and finding out
afterwards that the gendisk is dead. But whenever we find out, we fail
the path, so this won't keep happening over and over. It seems wrong to
have unnecssary checks in the fast path, to speed up the failure case.
Or am I missing something here?

-Ben

>  	clone = blk_mq_alloc_request(q, rq->cmd_flags | REQ_NOMERGE,
>  			BLK_MQ_REQ_NOWAIT);
>  	if (IS_ERR(clone)) {
>  		/* EBUSY, ENODEV or EWOULDBLOCK: requeue */
> -		if (blk_queue_dying(q)) {
> -			atomic_inc(&m->pg_init_in_progress);
> -			activate_or_offline_path(pgpath);
> -			return DM_MAPIO_DELAY_REQUEUE;
> -		}
> +		if (blk_queue_dying(q) ||
> +		    unlikely(test_bit(GD_DEAD, &bdev->bd_disk->state)))
> +			goto offline_path;
>  
>  		/*
>  		 * blk-mq's SCHED_RESTART can cover this requeue, so we
> @@ -554,6 +554,10 @@ static int multipath_clone_and_map(struct dm_target *ti, struct request *rq,
>  		 */
>  		return DM_MAPIO_REQUEUE;
>  	}
> +	if (unlikely(test_bit(GD_DEAD, &bdev->bd_disk->state))) {
> +		blk_mq_free_request(clone);
> +		goto offline_path;
> +	}
>  	clone->bio = clone->biotail = NULL;
>  	clone->cmd_flags |= REQ_FAILFAST_TRANSPORT;
>  	*__clone = clone;
> @@ -563,6 +567,11 @@ static int multipath_clone_and_map(struct dm_target *ti, struct request *rq,
>  					      &pgpath->path,
>  					      nr_bytes);
>  	return DM_MAPIO_REMAPPED;
> +
> +offline_path:
> +	atomic_inc(&m->pg_init_in_progress);
> +	activate_or_offline_path(pgpath);
> +	return DM_MAPIO_DELAY_REQUEUE;
>  }
>  
>  static void multipath_release_clone(struct request *clone,
> @@ -1626,9 +1635,11 @@ static void pg_init_done(void *data, int errors)
>  
>  static void activate_or_offline_path(struct pgpath *pgpath)
>  {
> -	struct request_queue *q = bdev_get_queue(pgpath->path.dev->bdev);
> +	struct block_device *bdev = pgpath->path.dev->bdev;
> +	struct request_queue *q = bdev_get_queue(bdev);
>  
> -	if (pgpath->is_active && !blk_queue_dying(q))
> +	if (pgpath->is_active && !blk_queue_dying(q) &&
> +	    !test_bit(GD_DEAD, &bdev->bd_disk->state))
>  		scsi_dh_activate(q, pg_init_done, pgpath);
>  	else
>  		pg_init_done(pgpath, SCSI_DH_DEV_OFFLINED);

