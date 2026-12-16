Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426463;
	b=FhWEEjrT3cVG4RdzjxpS/r3pyNx8yjN7PDe9g8QgAUx9ggf3eVCx+e+EqMa/PWjNH7YK
	 +ujqMUAXrV0oa6kH/cKwQyC5s3HH0wzkrfFXZi4ConiR+2dobXXJN+Qz8Ouv6FQbBV3AB
	 a0mjZru3Ea1LAViaKGTVnSSmcOy+ziUb0htjIH3+/jqEKRxQRlHfixZijDJzHbkocXpRI
	 EMQ+eK+NWEqL8ck10mRX2p/brBpCkNzaWtaa6DQqihPtBK2dRR58Vf11yNivgJWWB2fUx
	 Zydtveltrzrg/wbGIovS93E9t5HfpKRVm7D8zGe7doeWS2K+9B4lY/7iP/3vmS+xKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426463;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LIX+JZmAFNxa2uSY3HqyCgfAnAc94zDqps0BU0PhT38=;
	b=gEeez6V0mFXZXcLS+LAfuNK77PpVUcnwfn+5ZTj42XMd58180iTKEr7Pj0sCDfxQYoDJ
	 6LsLp2PRKaQsaePgbLJ2Wfn/ouXY2cUbMJqkIIOl5wMD4b5zRrAsrA5DVFp4twPai9cd0
	 auRg3ddCd3nMOEBMJX5XbHmCUaKA78bseImU25m3gXjBxZjHmNfn5o04E1WF5RgJg9cNu
	 JJQuE+x6fCBfyg1e/hyDRiCWl0cU6zD8LT1dYxAsEHiZC7G3up9SL/zoLl26/qFnnpDU3
	 m6xA/9GnWrN2rLG+hkvZLtwA5OVaiSXPbJ1aQHKXaGfAa0qSan9DPt7DXSCO7BdHtBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC31606A320
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 13:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC31606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5C16168D13; Wed, 16 Dec 2026 14:07:31 +0100 (CET)
Date: Wed, 16 Dec 2026 14:07:31 +0100
From: Christoph Hellwig <hch@lst.de>
To: Md Haris Iqbal <haris.iqbal@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] block: test GD_DEAD after a bio enters the queue
Message-ID: <20261216130731.GA3279@lst.de>
References: <20261212003904.92498-1-haris.iqbal@linux.dev>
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
In-Reply-To: <20261212003904.92498-1-haris.iqbal@linux.dev>
User-Agent: Mutt/1.5.17 (2007-11-01)

As Sashiko points out this has a hole for cached requests.

But is adding more checks to the fast path really the right way
instead of draining the delayed bios on a quiesce / freeze?

On Sat, Dec 12, 2026 at 01:39:04AM +0100, Md Haris Iqbal wrote:
> For disks that don't own their queue, such as sd and sr, del_gendisk()
> sets GD_DEAD and then unfreezes the queue, so that passthrough requests
> keep working.  bio_queue_enter() only tests GD_DEAD when
> blk_try_enter_queue() fails, so a bio that enters after the unfreeze,
> through the fast path or a retry in __bio_queue_enter(), is not failed.
> 
> bio_check_eod() does not catch all of them: zero-length bios and bios to
> a partition pass it.  For example, fsync() on an sd disk with a write
> cache, opened before sd was unbound, sends an empty flush that reaches
> scsi_queue_rq() with the driver gone:
> 
>   BUG: kernel NULL pointer dereference, address: 00000000000000c0
>   #PF: supervisor read access in kernel mode
>   #PF: error_code(0x0000) - not-present page
>   Oops: Oops: 0000 [#1] SMP NOPTI
>   CPU: 0 UID: 0 PID: 65 Comm: kworker/0:1H Not tainted 7.4.0-rc5-00271-g297435931699 #8 PREEMPT(lazy)
>   Workqueue: kblockd blk_mq_requeue_work
>   RIP: 0010:scsi_queue_rq+0x5b2/0xb80
>   Call Trace:
>    <TASK>
>    blk_mq_dispatch_rq_list+0x119/0x6f0
>    __blk_mq_sched_dispatch_requests+0xb1/0x600
>    blk_mq_sched_dispatch_requests+0x28/0x70
>    blk_mq_run_hw_queue+0x281/0x2f0
>    blk_mq_run_hw_queues+0x44/0x100
>    blk_mq_requeue_work+0x157/0x190
>    process_one_work+0x19b/0x370
>    worker_thread+0x172/0x2e0
>    kthread+0xdf/0x110
>    ret_from_fork+0x179/0x240
>    ret_from_fork_asm+0x1a/0x30
>    </TASK>
> 
> Test GD_DEAD after blk_try_enter_queue() succeeds, on both paths.
> blk_queue_enter() is not changed, so passthrough requests to sd and sr
> still work.
> 
> Fixes: 8e141f9eb803 ("block: drain file system I/O on del_gendisk")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20261205141912.37608-1-haris.iqbal%40linux.dev?part=1
> Signed-off-by: Md Haris Iqbal <haris.iqbal@linux.dev>
> ---
>  block/blk-core.c | 9 +++++++--
>  block/blk.h      | 5 +++++
>  2 files changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/block/blk-core.c b/block/blk-core.c
> index 7f74d76ce0c7..a17e5a9b4e09 100644
> --- a/block/blk-core.c
> +++ b/block/blk-core.c
> @@ -375,9 +375,9 @@ int blk_queue_enter(struct request_queue *q, blk_mq_req_flags_t flags)
>  
>  int __bio_queue_enter(struct request_queue *q, struct bio *bio)
>  {
> -	while (!blk_try_enter_queue(q, false)) {
> -		struct gendisk *disk = bio->bi_bdev->bd_disk;
> +	struct gendisk *disk = bio->bi_bdev->bd_disk;
>  
> +	while (!blk_try_enter_queue(q, false)) {
>  		if (bio->bi_opf & REQ_NOWAIT) {
>  			if (test_bit(GD_DEAD, &disk->state))
>  				goto dead;
> @@ -401,6 +401,11 @@ int __bio_queue_enter(struct request_queue *q, struct bio *bio)
>  			goto dead;
>  	}
>  
> +	if (test_bit(GD_DEAD, &disk->state)) {
> +		blk_queue_exit(q);
> +		goto dead;
> +	}
> +
>  	rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>  	rwsem_release(&q->io_lockdep_map, _RET_IP_);
>  	return 0;
> diff --git a/block/blk.h b/block/blk.h
> index a6bc24c83135..ae1c49a6940f 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -91,6 +91,11 @@ static inline int bio_queue_enter(struct bio *bio)
>  	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
>  
>  	if (blk_try_enter_queue(q, false)) {
> +		if (test_bit(GD_DEAD, &bio->bi_bdev->bd_disk->state)) {
> +			blk_queue_exit(q);
> +			bio_io_error(bio);
> +			return -ENODEV;
> +		}
>  		rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>  		rwsem_release(&q->io_lockdep_map, _RET_IP_);
>  		return 0;
> -- 
> 2.53.0
---end quoted text---
