Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037199;
	b=YQ8Bc8Fa08LVNbPo3GBF8QyqJ3msnRK1RITsNhiQPZCra2pd4dpg/B9gcd4zcazLBAxD
	 r2BSKd1PwxudSj1M1qQb8VrTZNsVw5mt41um2EmGIDBnDYEmqF8l3e2567QisAVPKQkoK
	 jkmnusjdAfiaQLSq4uifvyKnKTnpk2WaPhTIzyOMqUW5lXAOBOoVu/E2p5G3ti4DGVsI6
	 YdyHYXTHXqSk0aX/v+wh+Bcr7iWlIZ1cb3CTR+T5dYEQMQxJ4EMNBk7dMPlywMeGdMuIe
	 GcGhuVOxAfRsp87f1yJKjH43mfWgmDLHf2YqVg7t1WfV1iPXbXuI/PPKeXMV48b3Vxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037199;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GkR3/aFIsOR8OERARnkx9kqaupMga1GSdc5zWKpwyyE=;
	b=Ki8zZbe4YNPH+ILXVlgc/sZxiBVP1JhPm41O7aGvJ0E5lMSbVNm6kXZ7mX8Mic46KMnB
	 diZhMtplHVEGmup5iFGVWgWQqjeUXb86QQdeDHBdsmQ84v+7uKY1lmcbGMlotFlMtT+KC
	 xDWacJJNNeuQtBb82f38W21KAXPN3EnPfDNRpKGi6naFuwI/JGU8Xd10h63wNfoR1Rha/
	 gh7MS27o9NFG0n7nx+EWshMEFbRL6reO7QCOJwaLMsbOMsEfPJsSiehLIjm6qEmrxroxs
	 y9K0hYqwmpIInhZ8VxiRKEjbY4zH7xh7Ax8OtmKsJ74s0Oz6zBKQBDXzLw2uNpFCifw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WGZI52sR;
	arc=none smtp.remote-ip=91.218.175.59
Received: from mta0.migadu.com (out-59.mta0.migadu.com [91.218.175.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFCE606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 00:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WGZI52sR
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GbrPI0dOXg5vL33dB4FjEiy7+InXGhelEbMDB2Nk6nA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797037196; v=1; x=1797641996;
 b=WGZI52sRc0ZxOplXooVKKfb9OGrlyIlIB8WIMF01y/PPkmB3FfIJkCpMpqJth1hm/4sFZB9G
 nHzOWsWy/Fgruuz7O4qHvQqIw4yW3SnuJ26ePPcHbYp/hRgJ71MQxqF04yvjhXo3a3TP8HURIMy
 P1JfDrr7w5TUfKB6yFz6Bjcc=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 716cc5b9bc07e24b;
	Sat, 12 Dec 2026 00:59:56 +0000
X-Mizu-Trace-ID: 716cc5b9bc07e24b
X-Migadu-Flow: FLOW_OUT
Message-ID: <74c897e4-bf6b-492e-9fec-e106473b50a5@linux.dev>
Date: Sat, 12 Dec 2026 01:59:51 +0100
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
Subject: Re: [PATCH] block: test GD_DEAD after a bio enters the queue
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>
Cc: Sashiko <sashiko-bot@kernel.org>, linux-block@vger.kernel.org
References: <20261212003904.92498-1-haris.iqbal@linux.dev>
Content-Language: en-US
From: Haris Iqbal <haris.iqbal@linux.dev>
In-Reply-To: <20261212003904.92498-1-haris.iqbal@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/26 01:39, Md Haris Iqbal wrote:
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
>    BUG: kernel NULL pointer dereference, address: 00000000000000c0
>    #PF: supervisor read access in kernel mode
>    #PF: error_code(0x0000) - not-present page
>    Oops: Oops: 0000 [#1] SMP NOPTI
>    CPU: 0 UID: 0 PID: 65 Comm: kworker/0:1H Not tainted 7.4.0-rc5-00271-g297435931699 #8 PREEMPT(lazy)
>    Workqueue: kblockd blk_mq_requeue_work
>    RIP: 0010:scsi_queue_rq+0x5b2/0xb80
>    Call Trace:
>     <TASK>
>     blk_mq_dispatch_rq_list+0x119/0x6f0
>     __blk_mq_sched_dispatch_requests+0xb1/0x600
>     blk_mq_sched_dispatch_requests+0x28/0x70
>     blk_mq_run_hw_queue+0x281/0x2f0
>     blk_mq_run_hw_queues+0x44/0x100
>     blk_mq_requeue_work+0x157/0x190
>     process_one_work+0x19b/0x370
>     worker_thread+0x172/0x2e0
>     kthread+0xdf/0x110
>     ret_from_fork+0x179/0x240
>     ret_from_fork_asm+0x1a/0x30
>     </TASK>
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
>   block/blk-core.c | 9 +++++++--
>   block/blk.h      | 5 +++++
>   2 files changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/block/blk-core.c b/block/blk-core.c
> index 7f74d76ce0c7..a17e5a9b4e09 100644
> --- a/block/blk-core.c
> +++ b/block/blk-core.c
> @@ -375,9 +375,9 @@ int blk_queue_enter(struct request_queue *q, blk_mq_req_flags_t flags)
>   
>   int __bio_queue_enter(struct request_queue *q, struct bio *bio)
>   {
> -	while (!blk_try_enter_queue(q, false)) {
> -		struct gendisk *disk = bio->bi_bdev->bd_disk;
> +	struct gendisk *disk = bio->bi_bdev->bd_disk;
>   
> +	while (!blk_try_enter_queue(q, false)) {
>   		if (bio->bi_opf & REQ_NOWAIT) {
>   			if (test_bit(GD_DEAD, &disk->state))
>   				goto dead;
> @@ -401,6 +401,11 @@ int __bio_queue_enter(struct request_queue *q, struct bio *bio)
>   			goto dead;
>   	}
>   
> +	if (test_bit(GD_DEAD, &disk->state)) {
> +		blk_queue_exit(q);
> +		goto dead;
> +	}
> +
>   	rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>   	rwsem_release(&q->io_lockdep_map, _RET_IP_);
>   	return 0;
> diff --git a/block/blk.h b/block/blk.h
> index a6bc24c83135..ae1c49a6940f 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -91,6 +91,11 @@ static inline int bio_queue_enter(struct bio *bio)
>   	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
>   
>   	if (blk_try_enter_queue(q, false)) {
> +		if (test_bit(GD_DEAD, &bio->bi_bdev->bd_disk->state)) {
> +			blk_queue_exit(q);
> +			bio_io_error(bio);
> +			return -ENODEV;
> +		}
>   		rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>   		rwsem_release(&q->io_lockdep_map, _RET_IP_);
>   		return 0;

The sashiko review comment is right,
https://sashiko.dev/#/patchset/20261212003904.92498-1-haris.iqbal%40linux.dev

But I think the fix for this should be a separate patch.
I haven't tested it yet, but we can add the GD_DEAD bit test in 
blk_mq_get_cached_request(). I will test and send a separate patch for 
this later.

