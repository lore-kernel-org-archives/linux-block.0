Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615268;
	b=M9sOP4BpMyf2G7e4+Ou7FUlbF0m8nmDGhcP0Y8WbT+ATEE6UnwQh3Z+zpuYKcEUldNBX
	 uapOcfNxgnSeHtiHt63F3YfuP0V5No3IvmNodObt7qoka5K7IaO0JJHvCrq9aIfqSAiJg
	 58XW6miWMOvc+e7TvLzg75eJiQ5kbq88tPiKsQKZ+rpEIKT11F453ddJEz0KEW+FZFqw0
	 /JhNWF3D6F+logiwEbB4D5kUG5SjKJS3xiMnfOpNKjoTjANt7JwKGRHtu3kshcA/SL6nT
	 Hm7ZuzYSEi+ZZphmCCk/4h0r2pw1vV4+9YHVknzAVcE/bGgqzQLO8u3WLlMDC4y42hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lFxZsUXh7tUN2Dq2BxD3Ow8bUFFnOpIr2cXAT4e6UUk=;
	b=ZJ/YNfRFXVdjuSA60LDWK9Oe/9Cws8G+M4fAjIFfLWdR4VPd8iAahEj5ljGgGZsXe9jG
	 Yz9+KL7mVoEFImOO8Bhymi3Rx487/p7ydCOnxJZ5ei1P7/shNqolsOvPtKh++Czb9BKF+
	 4OZJ+DD8xxo6eVvukUD9DJvzH1EUzrBj1qUDbLp3ZPIiOzvPzFZxuOVAP4OKVWJIrvxYZ
	 HfBmhr21+MP+cBSluo8wmoj4cEMA/uG+skhk9y38Nn4nTpgxm74qBADNITn1Sp61M5M/I
	 7TcilGft9kQ3cAdLonRytGvO33qPe/VbvJREZNCjb/YMBGz5kRQqso7/YyRxxYVdI2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tLoCZ9ZD;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507E5606A32E
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 17:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507E5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tLoCZ9ZD
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jrZXM4ywDz1XLwXT;
	Fri, 18 Dec 2026 17:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797615265; x=1800207266; bh=lFxZsUXh7tUN2Dq2BxD3Ow8b
	UFFnOpIr2cXAT4e6UUk=; b=tLoCZ9ZD9zmdqTV5H23mAvU4gdb2LmxRG7986+ct
	SiKKstECaU+p5MaBIYxBCBG3qCAQviDAW0JnOXzNu+jiEMHOgm+0PLB2aERifZ0N
	SOMoF/cTosraaJDWZitsrvkTNw2Yzi3V5vEn3pz2m2e1BgupFZPZ2HLcBh4+tyQ6
	VKMWoW1dE1sGmhdgVOA9iQEmE1qZ9C4nnaZQ+Gae3807wR25Q1aOJzMAPxpPM3t8
	2cOSXNQoh5q0uqtr3VlWqPuEuXmvY7jTszMS4V7+OkuYluJl8U1yy+R9dMIdEESj
	4ThyaZLwgkxon0W1FN+yO3iRszkGhWMzOhakHdUlVlXRFg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id KnD5zMMwJmjj; Fri, 18 Dec 2026 17:34:25 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:21bb:48b4:f48f:575b] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jrZXJ6FxKz1XM0nl;
	Fri, 18 Dec 2026 17:34:24 +0000 (UTC)
Message-ID: <9051d66e-0eaa-48fd-8cf9-8d6b7cb03b52@acm.org>
Date: Fri, 18 Dec 2026 09:34:23 -0800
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
Subject: Re: [PATCH] block, bfq: don't take queue_lock under bfqd->lock in
 bfq_schedule_dispatch()
To: Sasha Levin <sashal@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <ming.lei@redhat.com>, Muchun Song <muchun.song@linux.dev>,
 linux-block@vger.kernel.org
References: <20261218164733.3543882-1-sashal@kernel.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261218164733.3543882-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 8:47 AM, Sasha Levin wrote:
> diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
> index b21ddba30df16..de31c883605c4 100644
> --- a/block/bfq-iosched.c
> +++ b/block/bfq-iosched.c
> @@ -470,7 +470,7 @@ void bfq_schedule_dispatch(struct bfq_data *bfqd)
>   
>   	if (bfqd->queued != 0) {
>   		bfq_log(bfqd, "schedule dispatch");
> -		blk_mq_run_hw_queues(bfqd->queue, true);
> +		blk_mq_delay_run_hw_queues(bfqd->queue, 0);
>   	}
>   }
>   
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index 54ccfc43c27c2..5e393b2f01995 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -2450,9 +2450,10 @@ void blk_mq_delay_run_hw_queues(struct request_queue *q, unsigned long msecs)
>   		 * If there is already a run_work pending, leave the
>   		 * pending delay untouched. Otherwise, a hctx can stall
>   		 * if another hctx is re-delaying the other's work
> -		 * before the work executes.
> +		 * before the work executes. A run without delay can't
> +		 * extend a pending delay, so let it through.
>   		 */
> -		if (delayed_work_pending(&hctx->run_work))
> +		if (msecs && delayed_work_pending(&hctx->run_work))
>   			continue;
>   		/*
>   		 * Dispatch from this hctx either if there's no hctx preferred

This patch should be split since it modifies two different kernel
modules.

Thanks,

Bart.
