Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190712;
	b=nLDVrZmcPnkkoenZGpz1LQoErhwJvo/743CRy3b6kHYU40humA0oDfU3SFiPYLrN/fpg
	 tx7cS18L/RqcgbM8tFuxPZawlycbNxOQasK1JNFImLtOIMX3zFiZvEZmgvHCsvKEpAfKJ
	 NOEVzfJhCqczK/tu7fR1201eaMiiJHuL4SibwuYnufs+1yKZqdEhiKtH2tg/tXMw9s+gZ
	 g3ctC+Ps+SE3by02SfxGEBjDX1nad2ctuUOYgss2ysygq4k86UQ6heiI7UKDVecnp+7HB
	 aDUx3xWcQl70wpBkjUuS1TsvDgqOtCYZHCErag7b/d1NfMHtiguvRt2ijodyPOHledQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190712;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dF6GUKn/TKUIPfdulGluNyo1p4GxSSyDCZ1KzIm+QE8=;
	b=Qqf9AUbRrYEYb8J3qUKDHtFDI+rV4TDozXFJ4kVpPNRuX3elTnYcZD/0b4gzYwbz1h6h
	 IAWeOUxzLsCbjdhKFKRFzHWf88p09O+ncVjdgxTO7/GJjTbm9qz9rUEzx/YUtSPJ3RI12
	 Si68ad2MPjeUkhGGniJjMFm9Re5i3LPkzJI1RctesWIfCCdmwpwAVNy6J+g9lvdFZOmGx
	 39HUqWb1fcGKWxyDyIhNyIy4zVuoG4UFyNFf1us8bLLd7g/QjQ9lvIguaFubgdUcJk9lb
	 QsWAy2u1CsQPQd4VnHWVD1+Y+oBZ5C9nxuXxRKeiIgSYKX/jXRqhQOcY5DINxRusdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q018OPy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20182606A31A;
	Wed,  2 Dec 2026 05:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q018OPy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAC191F000C1;
	Wed,  2 Dec 2026 05:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796190711;
	bh=dF6GUKn/TKUIPfdulGluNyo1p4GxSSyDCZ1KzIm+QE8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Q018OPy/RHoObGh7ir4BnoruX1H6AIZAG4gHJEBII6leifKUYW8WpX5qtjA2qo6UG
	 vwCEZsYbZtGm7CE8eZt+PvpM1mw88VnCUL5rZqLhkxV7pCsxPqFobV1jJgwvtZuX2K
	 sIUcfGcesOlY+f2LAMl6QW+qq4V8OeC07MMlpeqPcaz60VOnFJUeRGHflh+ARHtGbo
	 xG2uwVq517bObG/J8jtwi6kJocycLlPIEbnA6FaC1r92NLEmLEHKIDhLO4rWAprsJA
	 BYrQLmQJSRftf8paKYVye5G/SVwTHMHq3OPVuO0IhwFqt4KRWS6EmOjNjgKispX/8r
	 e1y4cdF8/9t+Q==
Message-ID: <dfaf582d-d7b5-4bb4-a76c-573255132a7c@kernel.org>
Date: Wed, 2 Dec 2026 14:51:49 +0900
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
Subject: Re: [PATCH v4 1/4] block: move BLK_DEV_MAX_SECTORS to
 <linux/blkdev.h>
To: Yingjie Wang <x-professor@outlook.com>, "axboe@kernel.dk"
 <axboe@kernel.dk>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261201140157.345892-1-x-professor@outlook.com>
 <20261201140206.345975-1-x-professor@outlook.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261201140206.345975-1-x-professor@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 23:02, Yingjie Wang wrote:
> BLK_DEV_MAX_SECTORS is the largest disk capacity the block layer
> supports: set_capacity() truncates larger capacities and add_disk()
> rejects them. It is defined in block/blk.h, so drivers cannot use it to
> validate a capacity they get from the user before calling
> set_capacity().
> 
> Move it to <linux/blkdev.h>, using SECTOR_SHIFT instead of 9 while at
> it. The next patch uses it in null_blk to reject a configured device
> size that is too large. No functional change.
> 
> Cc: stable@vger.kernel.org # 6.14.x
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
