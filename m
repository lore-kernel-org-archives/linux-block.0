Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869890;
	b=I7NuExyb9AGToNhpZEyVgKfAV9kJ2A/YBuztMyVyDs/krpBJABNIhDBSmz2pFJqD+dDz
	 JY2N28a7w5Ti8bPPwPLd31x+c+hyDvk0Mf5HV7gFCtIFj/dB3pveSZ9l1TuTrXkqqxubJ
	 1IWEnZqbxAeqDFMBPl5DYS6xhRPyS649kRDlCcqQLwYhkg3zKPAHCzVSpIjiSz8rHPUKJ
	 GjdLm5t9Sq9QMql8LVsVMV5SzPlbZn7ESBJBWEaBSmuLW9yqz/b3REni5bSy+/YK67P4j
	 wXuuDdwOeRRsVAcbiKe7d2wlbHeu4XqAKL+BoVTaEidg6/mHo6H9LSnHy1xW0EKmm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869890;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JirBcGwPE8GmuJDmfcmnHs0WirVNH6XRTjLmbYLMXAQ=;
	b=2VRQue6td8Uu208wostOfu07bg2/RkxP+4w8Ll43QGEVyiWIukbShaybTIohvqUiAvYU
	 Dx6BeygrlXLZ68rTI8QradYnZ/jZ0IdqPEtwtXgc8pGOdbwspkf0SWlTHwktR7hhSZzbR
	 u+9BvUBj93ouWRaRllsCOUXtd5LXM/x0dn+oy0yt5XngSAXex63mRpxmzd61aXyAIvEtt
	 LR7FCmS5hXFUeggqWRru6Ixxd2jvAC9CGK818VtoaxZcOC7LQzaue9kvRDxh61ObUTeCm
	 knS4ZaJGraVN1cGGKW+A8sg+jFG1yjoumPRsiv416xngl1+tqKb7KCjXlIukq2EptkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT9EG6HF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52673606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 02:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT9EG6HF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE3C1F0092B;
	Thu, 10 Dec 2026 02:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869890;
	bh=JirBcGwPE8GmuJDmfcmnHs0WirVNH6XRTjLmbYLMXAQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kT9EG6HF1pvm8QdEgrkv5Uezm2+qY63GUaIq0RzXfi79Xi7qCEXytyTKG1S1NvC9Z
	 fADQuWH7KDHKmbhvJpMzbVWROAVZ5Zhx/LmfGJlGZI6WwY0ZBovTHPjw3I63ZyC23h
	 2zhj1XQ8McvzAn8EL6X5AffIu7UUFafJ9WfEVb0HRVid0k2troUz79VHzuCD4FDtPI
	 0pVHbCNk+oNZAXyCDotzrRZbDv3asz+u6UDGhyexjlX4lxGpgcWidfmouX3V/g0QxZ
	 Gkpl4ZIBKwmKFGJdXu4zcRbfkm2KylAKuM7lSW/XLcSXqzBNPZpwZ5P2HViEceatCO
	 ECHxsKMG+vJhw==
Message-ID: <43e31c6c-0abb-41b9-babb-c2109e65edd7@kernel.org>
Date: Thu, 10 Dec 2026 11:31:28 +0900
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
Subject: Re: [PATCH 1/2] null_blk: reset zone resource counters before device
 setup
To: Yingjie Wang <flashhhhha@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: Niklas Cassel <cassel@kernel.org>, linux-block@vger.kernel.org
References: <20261209112945.125012-1-flashhhhha@gmail.com>
 <20261209112945.125012-2-flashhhhha@gmail.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261209112945.125012-2-flashhhhha@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 20:29, Yingjie Wang wrote:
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

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
