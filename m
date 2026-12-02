Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190634;
	b=ZGnMv2sdSr4xq86L0ss2JCt41d6PulJr7EoJqXs5HBVU1vVCgosYRx0jrx9heJqbwbW8
	 0/InYt5gucIj4w8WCpdMXyjZCVQQurSkWUFdqV6/gPDiyNDoznGRaEe9lmLJJ0QFBn+er
	 kEwbXw9VtlUVuKv/Rr3wd9x+Hye05Fzc3F8UDT0mwycG66LI0RPauIuixXoR9/eOIvoac
	 noTCWCxxsu6ItJ9l1LR7rLON3Q5w6tGaFBl6LSwqvzzG5+teCe1X7KMgMC4PMtYuhAPXU
	 /JRksXhyOOgjyqj/BH76ForsAsEMWRFOtaIekdw2Ix+ZntutRnBL+1fCRacrmNPPNOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190634;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LQOm/6q0BAF2W8sTDA9ghy3CHv6CSuqUGxXtXx1S8bo=;
	b=j4lzlwN11TpucsIUz9aiHapjDeJtjMFognzz2PpZijyB0UtDKDSfCpS2xqjXFe3JaokP
	 9QQ+hzpUHNQz+q/qg3PvK5DAyNfsRw6lFuMvSvDtz8pLZ4gqA+5S2bEoZDl9iU5L6kmZW
	 w4GTsw0LXSYbs3I5hOcgXmNLuXyeN/zu0vgsL3SsovdgcSnRQezmE+RzNQnbsM8Z3H5Mz
	 4YHkOcwgCsDd1XDCiRSId2EtnGqIP8oL0Cziyd//KvKE67sUBa5LOCtdyLfMCMHhxSXt3
	 SYz4OlRlWO5DBrYyouRjBsD5KiQdjuN4byzdcbHuLRYzERjHrkBF4MOLZw3l7grxm5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfJHqkG9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195A5606A33A;
	Wed,  2 Dec 2026 05:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfJHqkG9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1556C1F000C1;
	Wed,  2 Dec 2026 05:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796190633;
	bh=LQOm/6q0BAF2W8sTDA9ghy3CHv6CSuqUGxXtXx1S8bo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZfJHqkG9ycVIS/2PhXQajqxrwXi6BD2/dgoQb/kEo/Iw1f4JaBLrRYFmUmH4ZIQGP
	 gZ1tDsS3Jm591tiTLc3jbPsqMw8QR0MLAxnX4NCmpBw9/XJlQxS0OLMy15nhKayGyy
	 +gaHcpjrsZrT7jdLJpuMJ5ZtYQC98imPuqq8ySznYnkH7sHqy7/jBX7XjNtR+EHld/
	 9ivi2T8OcGm2BodzQI+nOh7ocxqQ6OiqhpDFlR6dqe8TnCfQ62a39NMERlEndq0D9m
	 orX/FjCkXlSBrqNH7C8FvvpEpWGPzIpyr0aCgE58Q2jckklih4+eKWfeLgM3T4dOYC
	 mJXHiM680Pw2w==
Message-ID: <0d74aa02-9f93-43b7-bad3-fef36bccb10d@kernel.org>
Date: Wed, 2 Dec 2026 14:50:31 +0900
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
Subject: Re: [PATCH v2] zloop: log new device before marking it live
To: Bilal Hashim <AeeSec@126.com>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179615132148.19728.4925137631421296369@126.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <179615132148.19728.4925137631421296369@126.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 03:55, Bilal Hashim wrote:
> In zloop_ctl_add(), zlo->state is transitioned to Zlo_live and
> zloop_ctl_mutex is unlocked before logging zlo fields with pr_info().
> 
> Once zlo->state becomes Zlo_live, a concurrent zloop_ctl_remove() can
> remove the device and free zlo via put_disk() -> zloop_free_disk() before
> pr_info() reads zlo->id, zlo->nr_zones, zlo->zone_size, zlo->block_size,
> zlo->ordered_zone_append, and zlo->zone_append, resulting in a
> slab-use-after-free read.
> 
> Move the two pr_info() calls before transitioning zlo->state to Zlo_live.
> 
> Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
> Signed-off-by: Bilal Hashim <AeeSec@126.com>

Looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
