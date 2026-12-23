Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997928;
	b=P6O3SW95y/X0W7SsPn2gjnGCqVqdJsJAXahWLaUIizxh9AwwqB1CPSPqcpFOXZMBw5Uw
	 Gna/XyzFJczpVbJ5bWVRKAhYrw1MRcEIYc3IlAVPcIMBvg2GbNh2Rv6QjGbOzbkQFUZVg
	 XG5qUBts/Mm8BjzGNCjC/dO5u9FCmvjC/F4+16nL1GfB/cSzUEvHTq8ZsjL2vxA3VoUfs
	 X1RWmtXYzeTwTC+k8Sg8IsZzCNitPRDwkEAq1snDWKmC7/T1NBlw2hOsrSy7muTiwBYDe
	 FHS3v3BdBfGap18B7UOztJ1JvGo9H9xkxY8k+bW1QwsnZUt9BwT/Yqh90ph4rxR5E9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=shU6xYCZQvsk59EVbuATVMlEn5OSV30YBaH7IEBmwWw=;
	b=jxQc9odAW7CjrrsGzvHpRTtatCC5+rHR+BGoI1Nh03ARmWCq4Hoh0Y5nHNh5Ty/sYR0J
	 Gc4y586wfGbkAzI3fWFyzA6ZzoomHFrHH6KbMjLEoUWXh3TkCDVnUaH0OPTwOS/pR0908
	 4NdRjQKiBvGGM/OHrV5pA4nTswaToz8a7RpJ04/nmMnYnL0Ij5EAyDvdyFnarYaEPboj5
	 tyoNCypuWpWC4mnO/8pntsILjrZWWNvjjr/K6OqQ76WfaKMlU44M0TiRduuw5tZ17Fy0Q
	 VHRW6Sp5Ek0YCE0ZMJ8btYXpvVFd0gLDkhIY+0GgXb7NJndopWecUMM9bosyuQ3raQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gcoOrnnN;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F0D606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 03:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gcoOrnnN
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2589145eec.1
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 19:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997927; x=1798602727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=shU6xYCZQvsk59EVbuATVMlEn5OSV30YBaH7IEBmwWw=;
        b=gcoOrnnNwQvhVP6Nh2IxRMC/O7UoGVi018OSFXAFYmirlVFe74M70w6a/maIzNuhIv
         5G+J1OXIfiVQh0LS/oHGSjAzBaE7694WwdRCmh6fUzCYJblIO+p/C8hy1gWijVjo2vKa
         a+r7T6VRwzfvcK0/ceoP7Wai7y3feTeElzlqbyrwgGyvAVhOvhzNNwM/fNCT3hjhzssg
         ywFk7gypUdD80bSMC4CEtGNJsuYl3XuwgjNjeh4j6Vc43W5K9yJqXdxN3SnUy9vsr1pX
         O9CAM6vTY657S5SyPk+Pxv4Fz8C8bmlbpcyNlAPefcI1/kmzcqsF/yeSneZFgdp6CYn1
         /s+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997927; x=1798602727;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shU6xYCZQvsk59EVbuATVMlEn5OSV30YBaH7IEBmwWw=;
        b=XIn+RZBraf416LiJCMRIJPb7W48VzqEf44i3QCZsQy9WTmwf5LijEOJwsOXkEveWzP
         k8TF3Vbphx9Z4JCjqmNRwrcgSHxDIfVKOavD3I8ADuayf9vX1ElrwD8dbaYWIsTo3PVK
         x+xamr/FauLsIAsbcPM6WKInW3B91qFlDD1AS0qnETLpESn8fohSwBEOR9iW8V/0F3B/
         ViVgDP9inp3st8GLBumarezv4bmqiVFsM/KbdLZlWg16lXcDK2yaqX9D0g4R3mx1l/28
         Bv3ioI+/kPUq8LcUdTKZS44sK5OkSLRLabVveLr9Rf7VVYvIDBSK+PuI5Ge4K7BuwYP+
         Yu0Q==
X-Gm-Message-State: AB4q+uEFZVuDCIRhdS5ljYAuwZrzPUhZp6laLMjipbWI/dxuhVYjcpNX
	PZtID1hFgcM5TboyZA3rySPg1ZuOvLuxxlcHuxQolTXRhIu2UNcpapaCNNIPNRtRyu4=
X-Gm-Gg: AZFdTZfc+XvnNGoG5bxnXjYhCO8ucoFsZ7Zb1HHcvlxb1tDfmWS9aZlWUnZGZtRABEP
	fGVmmE7Sr0ewyzBHDx+bH/F3pKAkEO4XNsaDPEFvb0rGDkV5GkVa3uXiZr7wV52+znRqLYWKOdZ
	GKtCW5V3ejKOl6dIPf1CWx7lcj86i5E0qe6aWW1XM2Sa4Es2yjGP8yFF+hO2ELEqmFI07lUosrd
	trgE5R5DbgIo5zq0pLVTT209KXlWGAYF4wMNqAyPGkhir2GPO1SuBCkK+hL/0ZmjUy/DQOvQhh9
	yunP/sDO75wMm6hlVqpxRkQ1p/yM9tL7z/CoYNaXYfUgWK/MCNo2C9wMxUxfjo1pyzjoBDISZ5w
	T7oOiXlK9qdHN8btH9h19mWO/4aB4E+0r0mLyTXPqtMdSE14tFmAVRz0Pox4/oaI4mWARboWX1I
	gyNGX/6FFm6Isc3/LVQUXku4Gc2aBCJ1tWlSUco2+fRytBxILyU/r0cG8lkLKLihHHVEb4mKlkJ
	tS/JrUFwcJUfOXo6ncon/UOvB6rT4bTO4gc07OfBwQxvkDjhnbvLFIJqEVNHVacsyimUMmYVTOZ
	iVCNv8f+5/wyT+Dz6r2Nr96sNhirGPKbGCsFN9ikBjeaInBecNL0fRiPxvanXONkxIoWTaKUmg/
	vyKvxhCoOEc8laDdyfV5+/NecTrHQIdnJudC4rx2bKFhGeMRTGevnkHxCOi+ZJX7vCA5OhdqC
X-Received: by 2002:a05:693c:239d:20b0:387:435c:c223 with SMTP id 5a478bee46e88-38b279592d3mr3682023eec.32.1797997926592;
        Tue, 22 Dec 2026 19:52:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm11365261eec.3.2026.12.22.19.52.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:52:06 -0800 (PST)
Message-ID: <b69d1cb0-5bc7-4e00-a367-d23b8b7c2382@kernel.dk>
Date: Tue, 22 Dec 2026 20:52:05 -0700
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
To: muness@gmail.com
Cc: linux-block@vger.kernel.org, nilay@linux.ibm.com, yukuai3@huawei.com,
 ming.lei@redhat.com
References: <20261222-preserve-nr-requests-v1-1-12e7943c7635@gmail.com>
Subject: Re: [PATCH] blk-mq-sched: preserve nr_requests across nr_hw_queues
 updates
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222-preserve-nr-requests-v1-1-12e7943c7635@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> Pass nr_requests into blk_mq_alloc_sched_res(). Keep
> blk_mq_default_nr_requests(set) for explicit scheduler switches in
> elevator_change(), and pass q->nr_requests from
> blk_mq_alloc_sched_res_batch() so the existing queue depth is preserved
> across nr_hw_queues updates.

The nr_requests side looks correct to me. The read of q->nr_requests
is before blk_mq_elv_switch_none() sets it to the tag set depth, and
update_nr_hwq_lock held for write keeps queue_requests_store() and
elevator switches out, as the commit message says.

> @@ -595,7 +595,8 @@ int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
>  			}
>  
>  			ret = blk_mq_alloc_sched_res(q, q->elevator->type,
> -					&ctx->res, nr_hw_queues);
> +					&ctx->res, nr_hw_queues,
> +					q->nr_requests);

This keeps nr_requests, but a queue/async_depth that was written by
the user is still lost. The reattach goes through ->init_sched(), and
dd_init_sched(), kyber_init_sched() and bfq_init_queue() all set
q->async_depth again from q->nr_requests. With null_blk
(hw_queue_depth=64, mq-deadline, nr_requests=1024, async_depth=64) and
submit_queues going 1 -> 2:

                 nr_requests  async_depth
  before patch       128          128
  with patch        1024         1024

Same for kyber with nr_requests=512, async_depth=100: 512/384 after
the update. So the tuning named in the commit message is still
reverted for the one knob, and for mq-deadline the result is a queue
with no async throttling at all on top of a large nr_requests.

Since the point of the patch is to keep the user's settings across
the update, I think async_depth should be kept as well. Something
like the below on top does it for me: save q->async_depth in the
elv_change_ctx before the switch to none, and put it back after the
reattach.

diff --git a/block/blk-mq.c b/block/blk-mq.c
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -5224,6 +5224,7 @@ static int blk_mq_elv_switch_none(struct request_queue *q,
 		 * taken above later.
 		 */
 		ctx->type = q->elevator->type;
+		ctx->async_depth = q->async_depth;
 		elevator_set_none(q);
 	}
 	return 0;
diff --git a/block/elevator.c b/block/elevator.c
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -726,6 +726,15 @@ void elv_update_nr_hw_queues(struct request_queue *q,
 		mutex_lock(&q->elevator_lock);
 		/* force to reattach elevator after nr_hw_queue is updated */
 		ret = elevator_switch(q, ctx);
+		if (!ret) {
+			/*
+			 * ->init_sched() set the default async_depth for
+			 * q->nr_requests, put back what the queue had.
+			 */
+			q->async_depth = min(ctx->async_depth, q->nr_requests);
+			if (ctx->type->ops.depth_updated)
+				ctx->type->ops.depth_updated(q);
+		}
 		mutex_unlock(&q->elevator_lock);
 	}
 	blk_mq_unfreeze_queue_nomemrestore(q);
diff --git a/block/elevator.h b/block/elevator.h
--- a/block/elevator.h
+++ b/block/elevator.h
@@ -54,6 +54,8 @@ struct elv_change_ctx {
 	struct elevator_type *type;
 	/* store elevator resources */
 	struct elevator_resources res;
+	/* async_depth to restore after an nr_hw_queues update */
+	unsigned int async_depth;
 };
 
 struct elevator_mq_ops {

With that, the same test gives 1024/64 for mq-deadline and 512/100
for kyber after the update, for both shared and non-shared tag sets.

-- 
Jens Axboe

