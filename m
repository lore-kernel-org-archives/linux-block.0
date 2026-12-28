Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438725;
	b=HYfkpDp6+V9L/hQjfYKvIPk5PBFi0Iw+yibO213m6IhJxRH3B9jZTNin2tgOjQDerifl
	 oOZW+OJU9Ym4O1EOoHUs/1BQyxUnln5brG43UkeAyJHxBFptXj0n8aRGfkHNv/nFruvpq
	 QDr2SWSE7fEb9q7UgbaZ6ihkyTDoc551/IlMcMMqlNeJPDnBWJ+Yv2HrHoteJsVtj4Vnx
	 xjfuOwk8sHVDjfU3Rk7KJTP52EWEXrZ5+jameol3djR3sD7+JttSJN2tkq4/3cdiqekfP
	 J22k5Ognl25q7nro/syHqsDcC8Hnr4PpvuzDgYxhh1efWzVQiR/d18giHK3azK7yhRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438725;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xrqqNxy0FA2Hy3kIeV4M7j+xE29nqYOtVqkuSqYcr8g=;
	b=rNNqrYGXeAPxc95ZTKV1qFnLgL4pQNIH1JlXZDLlok+sfFAUm8mIXO3TdFFFmPD/EEwZ
	 z88bsFimVt6Toh75y9+meBXKfMdg+Bxn/6eWsyPiRVn6zRHAlkCRKs6DmW8locS7XMUPX
	 GxhbccybcwS9b4+0sa/ZDPCDWG3fblDTZ8CXLpo6P5e9GPS7bWdHAF4qtkTGqyn4YPC3n
	 QXM9mVol9LjehY99k/XYVADuB+AqDvpfF8156Za7DkIM8LShgfe9Wg/KBhAeofmHnhbpo
	 WIvibfOFjaC7CltH0MNtbUbugKLEn1gZfsYgOBNT6AwJk48JKihFYsRXYIy0ZTp5anQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c66V9l2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED97606A31F;
	Mon, 28 Dec 2026 06:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c66V9l2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2DD1F000D9;
	Mon, 28 Dec 2026 06:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438724;
	bh=xrqqNxy0FA2Hy3kIeV4M7j+xE29nqYOtVqkuSqYcr8g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c66V9l2+VlUUjM3TccjLr0nZMeZkRl/S5pQyW/pmyuETWePpeiEAdkFntes+XMLhq
	 /1W0qmPcvssHn2PPKLj+1Rae9GNCiu7vCJDdli1rVwDI49z4tEn04qc4M9cZ5vvdy9
	 QYkchwDsz0yjXIg6LxteEgVDuowbwX93r4FbxIy7/AR0wHbL4VSIoXP3LneiET1gSG
	 bmUcITPHFn4sZhRgnEu7qZwKgsIMzFmp3oRnUjHhXI5YInrw14hzWt8OC4kkIZRa3f
	 g1EJZNYBYKhO0vsR2KehPpt/qqJbbBpWiPjYZiUQhKVAxFwNo6p6C2J0yYp6I3V0MN
	 B2Dv6RnIscTzQ==
Message-ID: <2ccd164a-a488-483e-8fee-f5311db00922@kernel.org>
Date: Mon, 28 Dec 2026 15:18:42 +0900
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
Subject: Re: [PATCH v2] null_blk: reject invalid blocksize in configfs
To: chenliming <chenliming@kaihong.com>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org
References: <20261225103813.1913953-1-chenliming@kaihong.com>
 <8f7d5ad6-4c52-43e1-b7a6-50faa1d1eaa7@kernel.dk>
 <20261228061038.1944650-1-chenliming@kaihong.com>
 <20261228061038.1944650-2-chenliming@kaihong.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261228061038.1944650-2-chenliming@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 15:10, chenliming wrote:
> From: Chen Liming <chenliming@kaihong.com>
> 
> null_validate_conf() never validated dev->blocksize.  configfs accepts
> any unsigned value, including 0.  With memory_backed enabled, powering
> on such a device can spin forever in copy_from_nullb() or
> null_handle_discard(): the block layer may present logical_block_size as
> 512 when the limit is zero, but the driver still uses dev->blocksize in
> min3()/min_t() progress calculations, so a step size of 0 never advances
> the loop while nullb->lock is held with interrupts disabled.
> 
> Reject invalid values with blk_validate_block_size() in
> null_validate_conf() so power-on fails before add_disk(), consistent with
> the debugfs behaviour.
> 
> Fixes: addc3a68de85 ("null_blk: Don't bother validating blocksize")
> Cc: stable@vger.kernel.org
> Tested-by: Chen Liming <chenliming@kaihong.com>
> Signed-off-by: Chen Liming <chenliming@kaihong.com>

Looks good to me.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research
