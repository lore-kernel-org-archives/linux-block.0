Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886041;
	b=nusuP6Gn1/ollZD+uJFYHVrrLLJ2Pmf4enGTWMDFLYtsN/Os9oszfWh5hJ2aQNOcyz49
	 7KEmFPxyNuLnRaJ58dgC7VtjXNMQ5XcqOynN/Uf+kgZMxDHYKMOZLQ25aQMI9/E4DPRYF
	 TyVOzFy5pDyfCGC6Bwd6thZB6UGJmCGJbjSDkffneOPGTMc4Ky8q3DqGqqrZ8LpL9XlqJ
	 RtFIfHeuB9NtyTk8My0vNtjxjgvLugUg5Rt6zwq0DvcMhqstxTa/KxtjNgb2HQrND13Ua
	 hWcsCY5xDMSD8ziSYYt6EtglE6yxATT/5iczSVk1PVuXytVvKFTqg2ZQ/nB0wzpA0CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886041;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xjSFyHdPev3Js6RrE7avZw2rbZOX7kOy+xNcwQ0I9A0=;
	b=AK79loDA43qA2AfqYHjZ3qdVc4yJTW4WYVJdxoT8B0SatMUSjpybiHoQGv2MYBMU4I7p
	 9DgLP0g/VcRwgYqQIareTTfwrPa/6kurKUjLi0Zb1vnuRN8BREShf4VfoL4BmRI9pCfJK
	 Uh+jT97c7n2NcSWsSuG1zt3RRC4THmIK/yA5vj3D3LGMyYcWkaecdumQuLiM8M+AkO3Aj
	 D4UvhlOqhlQgJbBKnJFxzs1G0dgZnCHKPslRLgwmg8sJ0NBtG4YIlgCUZ9BmQ4qkX2HzD
	 ALVz+HRUOwLsH6HOTt/InxczgH83jB7hL8wlY0RnyS4UQOfBo5+7Hne/HtWzGYVOdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6CJK9hT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F864606A325
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6CJK9hT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397C71F00A04;
	Thu, 10 Dec 2026 07:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886040;
	bh=xjSFyHdPev3Js6RrE7avZw2rbZOX7kOy+xNcwQ0I9A0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=f6CJK9hTSl1bMeNcR62lmBH0dZ65Y8fOg2RzpwmIBtG5aymES8HL6/azZZ0m0mhNW
	 ycFQ8ue1+H0+XswD78F6YqHBHrTHtGifT7OV6BG4GoOZ823InpGw3rG+q6QdDedv4S
	 drW6PBtAvjckom26fSQWbwo0+F7i1UT0JQKX84NE9CQr+hli9iDcZLiht0TNBlF6lt
	 UJ9gr+ZHYmAe5zzGAD516fJRa50LqYjan4pYaXSb4jYS/BB322CTjWCh/K2ou9U0J1
	 IcNMkoyijJdR+GVsdqsUdKAOUb989C9+enuFcBTJnapsjvcfZlnyjAQRQ5RCAGU5xW
	 FA4JPBn8LjM2g==
Message-ID: <23476ffa-dcb6-43d6-9fa8-1693461c8e2e@kernel.org>
Date: Thu, 10 Dec 2026 16:00:38 +0900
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
Subject: Re: [PATCH] zloop: fix NULL pointer dereference when restoring a
 device
To: Priyanka Mani <priyankamani2100@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@lst.de>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, linux-block@vger.kernel.org
References: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 14:31, Priyanka Mani wrote:
> Commit bdfc6433b2d9 ("zloop: print device that had errors") prefixed the
> error messages in zloop_update_seq_zone() with the disk name, using
> zlo->disk->part0. However, zloop_update_seq_zone() is also called from
> zloop_init_zone() while adding a device, which happens before
> blk_mq_alloc_disk() sets zlo->disk.
> 
> So when an existing sequential zone file is rejected while restoring a
> device, e.g. because it is larger than the zone capacity or its size is
> not aligned to the block size, printing the error message dereferences
> the NULL zlo->disk instead of failing the add operation with -EINVAL:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000080-0x0000000000000087]
>   RIP: 0010:zloop_update_seq_zone+0x4d0/0x5e0
>   Call Trace:
>    zloop_init_zone+0x56b/0x9f0
>    zloop_ctl_add+0x92a/0x16b0
>    zloop_ctl_write+0x234/0x9c0
>    vfs_write+0x1ef/0x10f0
>    ksys_write+0xf9/0x1d0
>    do_syscall_64+0xfc/0x5f0
> 
> This is easily hit by re-adding a device with a smaller zone_capacity_mb
> than the one used when its zones were written.
> 
> The disk name is always "zloop<id>", so print the prefix using zlo->id,
> which is valid at any time. This keeps the messages unchanged.
> 
> Fixes: bdfc6433b2d9 ("zloop: print device that had errors")
> Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>

Looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
