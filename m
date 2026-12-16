Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452701;
	b=V6u3wm9WsV0lbsoI3GjlKlmXxy7zfFu2iQwra6X5WkJ8nDd/E+fslM30srY/1sRrGgmU
	 Z1ClLEWWpAaYvjHnyCPb99KsUdME8sL/q2pdG9mgkon0cNY1P0p6s4szPT43N8HWQXXsP
	 zMpkufPNkK8Bsa0XqM5WoljwF7Ge1PSTNyMlCvCyNQKubOmg9x5nkmxyWp1AD8l6SAH9A
	 2rhFE+pGZayWGx6hMn4Ah+pXZUh9TdiPsVSulBaAiWZp116AbK/FuZzCK0WAuLZhbzGdA
	 BzMzeRWZcX+YcN8PyI6f0QDO7f3+zUF2b0xsxG98UT62gbQdUDunuMIpGZNzLaXYcjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452701;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=54PBSMhOkGp+B9fbRhQ4V8qCLBlnmgQK3546ojNlYMI=;
	b=y0wKHw+3azJmOP1PihEIev1DJF2xedyh/6kZqedk8I+uGgaXRU0EfjlItcgq0BxAV/jN
	 qLlhGIUmGPMdOEs0plsMMcfVDnt3bQmUpc5VQujLHIpl6e85Z0OeMh4nS+rC11w1bWse+
	 YJSjq+na9nMTaW3A56TZhyOsV1QxLbiajGZcW98B5swKVgW5u6f5wuFdSZONy7/jH9k/+
	 LvlcaC8DHZBC/OWXgaPmln6F9mbel7Zai2tgxIxNYgBBHXrXCc9Xt5FiOmF8PIWbwBb+3
	 5yriOFIO7gP3CTKcd2xc+3v8jBGwBHAzGc9DKhVyXG3MOO0oZeJPnXNpAFTLcYwZ6Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IX389pDQ;
	arc=none smtp.remote-ip=95.215.58.24
Received: from mta1.migadu.com (out-24.mta1.migadu.com [95.215.58.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E422606A680
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 20:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E422606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IX389pDQ
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NpY+NFQft8n3WZb/pPtwxwT3+CfGtzF/i8aoSDQOkc4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797452697; v=1; x=1798057497;
 b=IX389pDQ2G5XuoZuua/FM5ymKcGDqP2WUY4r3/WxGVjH8DP+3TRDkJicqvf+ljyrdYhjjG5s
 eJ7goL377hmFtUsCa5k9XXkcK8geTPOSFX+C/6EX2hS8VwbfYFcDXsu9GHSsgdQXKhpsCObRRTd
 H30zSduCR2w50k/ubQg1aYfk=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9d8eebf1912f647d;
	Wed, 16 Dec 2026 20:24:57 +0000
X-Mizu-Trace-ID: 9d8eebf1912f647d
X-Migadu-Flow: FLOW_OUT
Message-ID: <96d0a194-ca2d-47d5-91bd-79b06d21a327@linux.dev>
Date: Wed, 16 Dec 2026 21:24:56 +0100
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
To: Christoph Hellwig <hch@lst.de>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261212003904.92498-1-haris.iqbal@linux.dev>
 <20261216130731.GA3279@lst.de>
Content-Language: en-US
From: Haris Iqbal <haris.iqbal@linux.dev>
In-Reply-To: <20261216130731.GA3279@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/26 14:07, Christoph Hellwig wrote:
> As Sashiko points out this has a hole for cached requests.

Yes, a request from the plug cache skips bio_queue_enter(), and the
cache can be refilled after del_gendisk() through blk_queue_enter() for
passthrough. I planned to fix that in a separate patch.

> 
> But is adding more checks to the fast path really the right way
> instead of draining the delayed bios on a quiesce / freeze?

The delayed bios are only how this was found. The oops in the commit
message is without error injection: fsync() on an sd fd opened before
the unbind sends its empty flush after del_gendisk() has returned, so
there is nothing left to drain. The test has to come after the queue
reference is taken to be ordered against the freeze in del_gendisk();
a test before it, e.g. in submit_bio_noacct(), has the same window.

> 
> On Sat, Dec 12, 2026 at 01:39:04AM +0100, Md Haris Iqbal wrote:
>> For disks that don't own their queue, such as sd and sr, del_gendisk()
>> sets GD_DEAD and then unfreezes the queue, so that passthrough requests
>> keep working.  bio_queue_enter() only tests GD_DEAD when
>> blk_try_enter_queue() fails, so a bio that enters after the unfreeze,
>> through the fast path or a retry in __bio_queue_enter(), is not failed.
>>
>> bio_check_eod() does not catch all of them: zero-length bios and bios to
>> a partition pass it.  For example, fsync() on an sd disk with a write
>> cache, opened before sd was unbound, sends an empty flush that reaches
>> scsi_queue_rq() with the driver gone:
>>
>>    BUG: kernel NULL pointer dereference, address: 00000000000000c0
>>    #PF: supervisor read access in kernel mode
>>    #PF: error_code(0x0000) - not-present page
>>    Oops: Oops: 0000 [#1] SMP NOPTI
>>    CPU: 0 UID: 0 PID: 65 Comm: kworker/0:1H Not tainted 7.4.0-rc5-00271-g297435931699 #8 PREEMPT(lazy)
>>    Workqueue: kblockd blk_mq_requeue_work
>>    RIP: 0010:scsi_queue_rq+0x5b2/0xb80
>>    Call Trace:
>>     <TASK>
>>     blk_mq_dispatch_rq_list+0x119/0x6f0
>>     __blk_mq_sched_dispatch_requests+0xb1/0x600
>>     blk_mq_sched_dispatch_requests+0x28/0x70
>>     blk_mq_run_hw_queue+0x281/0x2f0
>>     blk_mq_run_hw_queues+0x44/0x100
>>     blk_mq_requeue_work+0x157/0x190
>>     process_one_work+0x19b/0x370
>>     worker_thread+0x172/0x2e0
>>     kthread+0xdf/0x110
>>     ret_from_fork+0x179/0x240
>>     ret_from_fork_asm+0x1a/0x30
>>     </TASK>
>>
>> Test GD_DEAD after blk_try_enter_queue() succeeds, on both paths.
>> blk_queue_enter() is not changed, so passthrough requests to sd and sr
>> still work.
>>
>> Fixes: 8e141f9eb803 ("block: drain file system I/O on del_gendisk")
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Link: https://sashiko.dev/#/patchset/20261205141912.37608-1-haris.iqbal%40linux.dev?part=1
>> Signed-off-by: Md Haris Iqbal <haris.iqbal@linux.dev>
>> ---
>>   block/blk-core.c | 9 +++++++--
>>   block/blk.h      | 5 +++++
>>   2 files changed, 12 insertions(+), 2 deletions(-)
>>
>> diff --git a/block/blk-core.c b/block/blk-core.c
>> index 7f74d76ce0c7..a17e5a9b4e09 100644
>> --- a/block/blk-core.c
>> +++ b/block/blk-core.c
>> @@ -375,9 +375,9 @@ int blk_queue_enter(struct request_queue *q, blk_mq_req_flags_t flags)
>>   
>>   int __bio_queue_enter(struct request_queue *q, struct bio *bio)
>>   {
>> -	while (!blk_try_enter_queue(q, false)) {
>> -		struct gendisk *disk = bio->bi_bdev->bd_disk;
>> +	struct gendisk *disk = bio->bi_bdev->bd_disk;
>>   
>> +	while (!blk_try_enter_queue(q, false)) {
>>   		if (bio->bi_opf & REQ_NOWAIT) {
>>   			if (test_bit(GD_DEAD, &disk->state))
>>   				goto dead;
>> @@ -401,6 +401,11 @@ int __bio_queue_enter(struct request_queue *q, struct bio *bio)
>>   			goto dead;
>>   	}
>>   
>> +	if (test_bit(GD_DEAD, &disk->state)) {
>> +		blk_queue_exit(q);
>> +		goto dead;
>> +	}
>> +
>>   	rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>>   	rwsem_release(&q->io_lockdep_map, _RET_IP_);
>>   	return 0;
>> diff --git a/block/blk.h b/block/blk.h
>> index a6bc24c83135..ae1c49a6940f 100644
>> --- a/block/blk.h
>> +++ b/block/blk.h
>> @@ -91,6 +91,11 @@ static inline int bio_queue_enter(struct bio *bio)
>>   	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
>>   
>>   	if (blk_try_enter_queue(q, false)) {
>> +		if (test_bit(GD_DEAD, &bio->bi_bdev->bd_disk->state)) {
>> +			blk_queue_exit(q);
>> +			bio_io_error(bio);
>> +			return -ENODEV;
>> +		}
>>   		rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>>   		rwsem_release(&q->io_lockdep_map, _RET_IP_);
>>   		return 0;
>> -- 
>> 2.53.0
> ---end quoted text---

