Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835024;
	b=ong56UzHiMVUKHKAS6f5KhUoJaD3bT/7ZJINFfiVJ3R4zbpo4t3WT8WXDXyp3kMEc9aX
	 U0Awdn9MzmDcCLQRW9dYsZIeljFAOjEyC/GaLtnqKg+qsATIu7I9ayBHhHSdyCdolO4BG
	 ckDyjX6R23qoHTRoVaQPXICtK32Zg/nFy9kEhDFWdy6QHcfAeGy7BUsFs0hlqWniyBW5X
	 j2xJTaLmOf4aKZ9s08idWmgo6RU+6HyFFf3NRBGAYNnGYrxooALdkAjwKwmn47CZ97lXQ
	 XGGcsNMxAMa0fT+ZPSit2hV/x9Rby+OudofdNlD/kOstBCck3AgTP/PYKJD8DmiOS8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835024;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QIMZM0aNvCtCH51k6zJVqQV2moFlA53gr0U21pg2e8k=;
	b=kl+2jII/xB00HBjQh+Xc8nFSZ+zEsIxDXTK0RXU8cIb+CHC3iPoryeYKoeJmkp2YyXa+
	 Y7fojfyWizzZEsFXPECxVPtBfDGOO/iUQidNlt33hVKp9N9k2ieUf6YW4VwXdQhYMfB1Z
	 5+MaTygRV/nCrFMxh4RFgLhalxKf8ZOxuOjq6nD3DoC23F6D+H9Hw97C6hlNKmPuQyRlm
	 NKIVP0fm6ADptzcK2qzzd5BLuhDbGAWybI6awUm04YgrwdAcCReR/JSaTg4j98Usg+iOg
	 AQvptq3x9c61SFyBQ6kspkdXLvvEeAgjLfR4tbVY0u/Flg6B964SAkp1S0y9hq/lffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LULG/yKg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAEE606A32D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 16:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LULG/yKg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD5D1F00A06;
	Wed,  9 Dec 2026 16:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835024;
	bh=QIMZM0aNvCtCH51k6zJVqQV2moFlA53gr0U21pg2e8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LULG/yKgd7dUeetT71Em0hwseYPOFr4rqW2tzjktoWu3dIFJkX+CPk1070GUtuyZf
	 FSJpXJ84x6YeMfAVwxMMCpj3o/f9HvmWE9a0oOl9U+HB230lK5ITXSqpJOiZ7QGqlr
	 TuVNj/DNM6tAj4vAP3RdNxDsJWGflNaAxlN7gYekrFIakrXGpER6ba7/evzJh0QYND
	 BeT7QOfAu8zmgf5oUZqcw4jRtCRzabYrU/r9J+qD664Ik1UFrfYx8zbDevQ20Esgkl
	 hMMBvyLog8WnXPB5y4QQe2gCHvq8aVnMaV5OgiHmkOvodGsa4U6VKJsIyOr3xAA+7T
	 +bLKC6QQI7zKw==
Date: Wed, 9 Dec 2026 17:50:20 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Damien Le Moal <dlemoal@kernel.org>,
	linux-block@vger.kernel.org
Subject: Re: [PATCH 1/2] null_blk: reset zone resource counters before device
 setup
Message-ID: <axmGzLWUAF6DMbag@ryzen>
References: <20261209112945.125012-1-flashhhhha@gmail.com>
 <20261209112945.125012-2-flashhhhha@gmail.com>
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
In-Reply-To: <20261209112945.125012-2-flashhhhha@gmail.com>

On Wed, Dec 09, 2026 at 07:29:44PM +0800, Yingjie Wang wrote:
> The nr_zones_imp_open, nr_zones_exp_open and nr_zones_closed counters
> belong to nullb_device, which outlives each powered-on nullb instance.
> Powering off a zoned device frees its zones but leaves these counters
> unchanged, and the next power-on recreates all zones as empty (or full)
> while keeping the old counts. Zones that were open or closed at power-off
> therefore stay counted. With zone_max_active set, writes to empty zones
> can then fail with BLK_STS_ZONE_ACTIVE_RESOURCE even though no zone is
> active.
> 
> Reset the counters in null_init_zoned_dev(), next to the other zone
> resource management state.
> 
> Fixes: dc4d137ee3b7 ("null_blk: add support for max open/active zone limit for zoned devices")
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
> ---
>  drivers/block/null_blk/zoned.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
> index b271d0a88ff..1d0b04d22b0 100644
> --- a/drivers/block/null_blk/zoned.c
> +++ b/drivers/block/null_blk/zoned.c
> @@ -132,6 +132,9 @@ int null_init_zoned_dev(struct nullb_device *dev,
>  	}
>  	dev->need_zone_res_mgmt = dev->zone_max_active || dev->zone_max_open;
>  	dev->imp_close_zone_no = dev->zone_nr_conv;
> +	dev->nr_zones_imp_open = 0;
> +	dev->nr_zones_exp_open = 0;
> +	dev->nr_zones_closed = 0;
>  
>  	for (i = 0; i <  dev->zone_nr_conv; i++) {
>  		zone = &dev->zones[i];
> -- 
> 2.43.0
> 

Reviewed-by: Niklas Cassel <cassel@kernel.org>
