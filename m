Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721503;
	b=5VzqBkLkmyErE8hNMGt0UIiA2U3QT367sO2thSKOrsEzA7QLwkedR9kM/NC4+ZMTqml5
	 vmyJeeGpElG0MJnjkBWw9ct0mDSlaJxFb4LNlrA69u32yO/yJz9eDWqB84thq1gXTtt2E
	 uJDfLwsncUtHaQPoM7qF1dALEcRCO3I6/dzbsUo9QITSelD5rHWjIeK10R2RbnFuHZWA7
	 G4qmV2U/kFP7/bAOHvaHhjCPyJ4FR/iCeRDPxU/gMekH/VvD1VyIuMIlXiYM3K37IcI53
	 C5BBQ03LJhLep71MvYHlk19aONrrpFBxNmyadiZ3vKbl1iF5o8z4R5bZ5rDoSg1ZpMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721503;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=R4BX1c0i7Zd8vEyVcrzaM28ytY3ca0IBrzKjfmiSHYI=;
	b=VvFdl6UdlLAoVlzPs1wC+hMVJtLsOYa1ydAmB1kzSHra8Xg+gw4Eu8xMedAYeUAvSkWH
	 /MeIY/v3qexv/u2S/l9Uosac2kLkmYiOo4S5POjIx0vY9Sp6kzCgxo/UGENyz7f5bBn4X
	 MZWPyGquLRYfP2ryYKYUkHAsCT0eiLVoDLTN2aqD9kpMqDAPt1YOOoh89gPkySDHTW2Qj
	 F/vUfzEzz2GmWHYvGzYxX4BN5kSaWomlFQX7Tnqzphjw27+htzFefWHlsuT8Yboy2jYxd
	 JkqU2bLS7WnkjdjSAIGQxSkaN36PBvSmsEmDrLOUPL2BiybTpH7V+yBRupf/PcdgmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZpWsgKFQ;
	arc=none smtp.remote-ip=91.218.175.212
Received: from mta0.migadu.com (out-212.mta0.migadu.com [91.218.175.212])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C17606A32D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 09:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C17606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZpWsgKFQ
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GaG6i7R0UIgsIRprl8vZ+jN2EoacPaCNhTlk8rDreFQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721500; v=1; x=1797326300;
 b=ZpWsgKFQQi/qn2F3eg+qChqfoltzLAM9YZgTwdH8TJr/9Dwt3eg+PL3pYXYtJHvPNkXF+8CG
 QxfmGE0USHF/XCtkZ60IxUDOHpOB0Sf3n0d+FjgC1J3rdpJqQD3o7cLS3pls7vb2bxme+RKxz70
 9Ay3kERZAxMopSjtZq6XeWww=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6e1680693f2bfd5c;
	Tue, 08 Dec 2026 09:18:20 +0000
X-Mizu-Trace-ID: 6e1680693f2bfd5c
X-Migadu-Flow: FLOW_OUT
Message-ID: <02a688a0-e9f4-48b0-944f-74709c656caf@linux.dev>
Date: Tue, 8 Dec 2026 17:18:11 +0800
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
Cc: cui.tao@linux.dev, hch@lst.de,
 Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, cuitao@kylinos.cn,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: Re: [PATCH v11 1/2] loop: defer the queue limits clear to a workqueue
To: Bart Van Assche <bvanassche@acm.org>, axboe@kernel.dk
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261207095341.479013-1-cui.tao@linux.dev>
 <20261207095341.479013-2-cui.tao@linux.dev>
 <01066314-66f7-4f78-a611-bea97eacde77@acm.org>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <01066314-66f7-4f78-a611-bea97eacde77@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Bart,

Thanks for the review.  The rework is quite a bit simpler now.

在 2026/12/8 02:37, Bart Van Assche 写道:
> On 12/7/26 1:53 AM, Tao Cui wrote:
>> +struct loop_clear_limits_work {
>> +    struct work_struct    clear_limits_work;
>> +    struct loop_device    *lo;
>> +    struct request_queue    *q;
>> +    struct device        *disk_dev;
>> +    struct file        *lo_backing_file;
>> +    int            mode;
>> +};
> 
> disk_release() is what calls both blk_put_queue(disk->queue) and
> lo_free_disk(disk), and neither lo->lo_disk nor lo->lo_queue changes
> after loop_add(). Holding a reference on lo->lo_disk via
> get_device(disk_to_dev(lo->lo_disk)) and releasing it with
> put_disk(lo->lo_disk) already keeps lo, lo->lo_disk, and lo->lo_queue
> alive, so w->q (with blk_get_queue()/blk_put_queue()) and w->disk_dev
> are redundant.
Agreed.  The work item now holds a single disk reference, released
with put_disk(w->lo->lo_disk) after the update.  w->q and w->disk_dev
are gone.
> 
>> +    /* Fast skip without holding lo_mutex across the freeze below. */
>> +    if (data_race(READ_ONCE(lo->lo_state)) != Lo_bound ||    /* unlocked */
>> +        data_race(READ_ONCE(lo->lo_backing_file)) != w->lo_backing_file)
>> +        goto out;
> [...]
>> +    memflags = blk_mq_freeze_queue(w->q);
>> +
>> +    /*
>> +     * Re-validate after the freeze: the device may have been unbound
>> +     * or rebound while the drain was running.  The pinned reference
>> +     * keeps the comparison stable.
>> +     */
>> +    if (data_race(READ_ONCE(lo->lo_state)) != Lo_bound ||    /* unlocked */
>> +        data_race(READ_ONCE(lo->lo_backing_file)) != w->lo_backing_file) {
> 
> There are two issues with skipping lo->lo_mutex here:
> 
> - lo->lo_backing_file is read lockless with READ_ONCE(), while
>   loop_assign_backing_file() and __loop_clr_fd() write it without
>   WRITE_ONCE().
> - Because re-validation happens after blk_mq_freeze_queue(), an unbind
>   followed by a rebind or LOOP_CTL_REMOVE between the fast check and
>   queue_limits_start_update() causes this work item to freeze a newly
>   rebound queue or a dying/removed queue (__loop_clr_fd() leaves
>   max_write_zeroes_sectors and max_hw_discard_sectors non-zero), only to
>   cancel the update afterward.
> 
> Why not acquire lo->lo_mutex around the update and release it before
> put_disk() and fput()? loop_set_dio() and loop_set_block_size() already
> use the same lo_mutex -> limits_lock -> blk_mq_freeze_queue() lock
> order. Holding lo->lo_mutex prevents concurrent unbind, rebind, and
> removal, removes the data_race(READ_ONCE(...)) checks and double
> validation, and lets the freeze/commit/unfreeze sequence collapse to
> queue_limits_commit_update_frozen().
> 
Done.  lo->lo_mutex is held across the binding check and the update,
and released before put_disk() and fput().  The lockless reads and
second validation are gone, and the freeze/commit/unfreeze sequence is
replaced with a single queue_limits_commit_update_frozen() call.
>> + * Hence defer the queue limits update to a work item.  The work item pins
>> + * the backing file and the request queue so that both stay alive if the
>> + * device is unbound or removed while the work item is pending, and
>> + * lo_free_disk() drains the clear workqueue before freeing the
>> + * loop_device.
> 
> This comment is stale after switching to the shared loop_clear_wq:
> lo_free_disk() no longer drains a clear workqueue; the disk device
> reference is what keeps loop_device alive.
> 
>> +    /* Works on lo->workqueue can queue more clear work. */
>>      if (lo->workqueue)
>>          destroy_workqueue(lo->workqueue);
> 
> This comment is also a leftover from v10 when lo_free_disk() destroyed
> lo->clear_wq. Please drop this hunk.
> 
>> +    destroy_workqueue(loop_clear_wq);
>>      unregister_blkdev(LOOP_MAJOR, "loop");
>>      misc_deregister(&loop_misc);
> 
> Since loop_init() allocates loop_clear_wq first, please move
> destroy_workqueue(loop_clear_wq) to the end of loop_exit() (after
> idr_destroy()) to keep teardown in reverse order of initialization.
> 
All fixed.

Thanks，
Tao

> Thanks,
> 
> Bart.

