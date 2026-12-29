Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531460;
	b=qT0OjmUWtvCYDnWb9GqLOC1G+k8sqQTQUYZy2+xnHULIm+kj9kI81RSAPgKFT0S7CHp+
	 YwLOHuskPZS9GIivc1+6DJLYADnVEdgWTIp9j2foTDKFA67D00RSQNib0AcM54P0XZsDo
	 2+j7BZg9yOHYDR2ESRcKo7Vv+fOUQA8Hdl5H6VUz2uGODYoNp3iroI3NoE9ukd0RkHqSN
	 YSFVaT+jWv2kxLGuKUKjnXLWjLCzNJJ4u4Kr5u0L8W35XkNHS37ExgihWmbqM81I+pJf+
	 JeT0TxATqQuzXbnDiMT93p15wpv93Ypd/RHOIA5+1XG2KVM+QtvRFkL9+CCjTIBgiMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531460;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CFOkh1L/xY2bOUJpbMt8QK7r3m3sRYtS+EpoMweEuTs=;
	b=rf30WwVXCeeHEz5pE1esWGHLQDFETbV3AHZqchQB2/gkh8a6gsY8XSDL0Mplaai5Q+vo
	 waGyzhP4hDmPNrZ6vTBVCGkh73ksKs6bI1TC76f7nDFZOPa/P4cr81TNBeqMzGewHe5kt
	 Hepgjpa+6HT3itzj9dvyz5DSz99W+0EaSQt3ZabM1atkZPF/61Og93gMl5aOssV0H4VaV
	 82GJ/F34YJcklslKnfv7i/YDpQUwHhRc4bXMCfVdFhf8ADDhERPJyfs8QJqNmTiRLdeCU
	 wkAhtVlyHqhRtnpcYDoB+DsirriPI7HEGmA+vn+nGuihxLPSogIYphUODRdDSAegAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="H/UdLx/z";
	arc=none smtp.remote-ip=95.215.58.174
Received: from out-174.mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC940606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 08:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC940606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H/UdLx/z
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iaclfrf1qo7Mvk1YNlmejYEpuI5LE1l7HQnzbjbVRak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798531456; v=1; x=1799136256;
 b=H/UdLx/z8BHKui7kEUJiiNB6BPYOMLT7Ub/JeG8TPGbew47MikawmFdDKJWckd0c38gHd652
 oMplN+3oQUZSz1+y+y5zDjEA8SDsK4/r4+50knHfQAqLk0hqt9tYnsoVW8OXAP2sMNYObIvs87v
 btQ/f/E8U5PqXkPaGT7Pwdic=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 734549d43ab52f29;
	Tue, 29 Dec 2026 08:04:16 +0000
X-Mizu-Trace-ID: 734549d43ab52f29
X-Migadu-Flow: FLOW_OUT
Message-ID: <a7187db1-3ca5-40b1-8a40-d771a684ac0f@linux.dev>
Date: Tue, 29 Dec 2026 16:04:07 +0800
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
Cc: cui.tao@linux.dev, linux-block@vger.kernel.org,
 Christoph Hellwig <hch@infradead.org>, Tejun Heo <tj@kernel.org>,
 Josef Bacik <josef@bacik.io>, Yu Kuai <yukuai3@huawei.com>
Subject: Re: [PATCH] blk-cgroup: Unlock bdev->bd_queue->rq_qos_mutex before
 put
To: Bart Van Assche <bvanassche@acm.org>, Jens Axboe <axboe@kernel.dk>
References: <3ec64dfd2c5d9c705e6d35459400c39c19fdcd1c.1798405031.git.bvanassche@acm.org>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <3ec64dfd2c5d9c705e6d35459400c39c19fdcd1c.1798405031.git.bvanassche@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/28 04:58, Bart Van Assche 写道:
> Unlock bdev->bd_queue->rq_qos_mutex before calling
> blkdev_put_no_open(bdev) on the !disk_live() error path in
> blkg_conf_open_bdev().
> 
> Because bdev is a whole-disk device (!bdev_is_partition(bdev)),
> blkdev_put_no_open() can drop the last device reference on a dead disk
> and trigger disk_release() -> blk_put_queue(disk->queue), freeing the
> request_queue before mutex_unlock() runs. Unlock the mutex first to avoid
> this use-after-free.
> 
> Fixes: a13bd91be223 ("block/rq_qos: protect rq_qos apis with a new lock")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> ---
>  block/blk-cgroup.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
> index 7c84c42a0fd4..891c122c3b5b 100644
> --- a/block/blk-cgroup.c
> +++ b/block/blk-cgroup.c
> @@ -828,8 +828,8 @@ int blkg_conf_open_bdev(struct blkg_conf_ctx *ctx)
>  
>  	mutex_lock(&bdev->bd_queue->rq_qos_mutex);
>  	if (!disk_live(bdev->bd_disk)) {
> -		blkdev_put_no_open(bdev);
>  		mutex_unlock(&bdev->bd_queue->rq_qos_mutex);
> +		blkdev_put_no_open(bdev);
>  		return -ENODEV;
>  	}
>  
Reviewed-by: Tao Cui <cuitao@kylinos.cn>

