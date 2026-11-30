Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014208;
	b=B5WvdDcdgbdssTUsPpyEu3rs/CL6vZWyMXujC4A5bvG5fzvc1OW4O40f/xa4TA9qN+oU
	 eEPkgRRWJ2jp3PKIhCo59/WInb4Fc7I0yeNHBF1hPncadR97tC0oCdTiTcwSq+kUQktSZ
	 y0WMRj46wfqeme3Co/s1qf1kYnhOEPWSwWqlXM4n79orTZoph+CrQS+UhK+rX8BdfJRtX
	 2H9UDochT1anhgu6NXFaN9NQ3yHKDxAmbZgX6DuZRFmSgt6XJ30d/G1/qUl8+D/0sw9UU
	 gNsE4zpmbPoM83a3XCYn0stpfZVTnJ8l3dpXaGLqKNLewEuEHm04s2sTPM3Def6zXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014208;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mv2GI+UFdZ+XcAnNSVhaBZQ0FxfYCDuPY/udxjH17Zs=;
	b=IfHFM3G4e2j+4dHYujA/2ztRcbWd7obD9PMx8QE7AlqoMJp3vlPrPEtBAfa9C1FVAOOq
	 yhzZosqNQEyHlfeguAZfbqdGhg3jzBMnCDXwy1kZuIzFEZ4WCQcq5u5CPJnuaCh/s7Asg
	 9IzNQs3BR+dxIrfBPJWjU1jJ/yh072FlsT9HSZRAHahPPWbU2M9bI8eaIpplNkaSf/vzK
	 R1y7NNFp79sWqrRzYY2N9mpV2stDK7Q/QMFVXyeIJLB/t95RPR7kgSnP+QKOl0mW8nlvs
	 kwBTuVpLrFeG/8lbzRt45cZtu/OjirD6DjCLZhZuZGWGN/Ko3gAPuuVoXC4iOskN5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQnAA3vV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425B1606A31C;
	Mon, 30 Nov 2026 04:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQnAA3vV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552051F000C1;
	Mon, 30 Nov 2026 04:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796014207;
	bh=mv2GI+UFdZ+XcAnNSVhaBZQ0FxfYCDuPY/udxjH17Zs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HQnAA3vVfeMdcAHkWeMUVgFaYDTAc4OnR2IXF2lxAKGaB5vaNlZCwgHhSRAtR9SDZ
	 84ydk3TmEy5xf7lcgDWEtcg0CdlLZO/vi9oSxsQ9kqcm47YbYWxB/6wqmEQCOjtK1c
	 PPl46DNn+gvTIr625fxbuR1lsfhtD8q89a7qFtfuhh7fWE9xcVNM7M2IiRj0BqGBNA
	 0NSyuVNq1Gs0ZVVuJPo0WPiPZI5ZK8bBG0hfFUkZ54b4KRQcFFGw8RVljoW2hjUVOw
	 DbLqcwB0RXG5Zy39iB2Jm79HsZTW7CjjPC3/RLnJmyhpW79BQhHkgU94/Y9Ds5daoN
	 TNhxdb9zpE2Tw==
Message-ID: <8cbaf087-2b36-4063-938f-604ab36d645e@kernel.org>
Date: Mon, 30 Nov 2026 13:50:05 +0900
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
Subject: Re: [PATCH v3 1/4] block: move BLK_DEV_MAX_SECTORS to
 <linux/blkdev.h>
To: Yingjie Wang <x-professor@outlook.com>, "axboe@kernel.dk"
 <axboe@kernel.dk>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261127125738.1654012-1-x-professor@outlook.com>
 <20261127125738.1654012-2-x-professor@outlook.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127125738.1654012-2-x-professor@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 21:58, Yingjie Wang wrote:
> BLK_DEV_MAX_SECTORS is the largest disk capacity the block layer
> supports: set_capacity() truncates larger capacities and add_disk()
> rejects them. It is defined in block/blk.h, so drivers cannot use it to
> validate a capacity they get from the user before calling
> set_capacity().
> 
> Move it to <linux/blkdev.h>. The next patch uses it in null_blk to
> reject a configured device size that is too large. No functional change.
> 
> Cc: stable@vger.kernel.org # 6.14.x
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> ---
>  block/blk.h            | 1 -
>  include/linux/blkdev.h | 6 ++++++
>  2 files changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/block/blk.h b/block/blk.h
> index 105fff157bfb..13fa24aa05ea 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -23,7 +23,6 @@ struct elv_change_ctx;
>   */
>  #define BLK_DEF_MAX_SECTORS_CAP	(SZ_4M >> SECTOR_SHIFT)
>  
> -#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)

Please use SECTOR_SHIFT instead of 9.

-- 
Damien Le Moal
Western Digital Research
