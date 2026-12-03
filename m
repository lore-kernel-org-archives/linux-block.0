Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283837;
	b=aLTCsiLB37bSJuarm92PKerUFIiwwaRYNbph2IkT6y6PAbzjGyK4wXjjYTrP2JPHRpI1
	 3h/A8OwaJxqY/zs0G3uocDq0ZKrItb7rbuaZrkluzOhEN6T4X+N7gVHJ4aibgRvkC23cq
	 o9zlWvdQzrfSA8WO6cBp/Kwr6rzLwubWJRj5n6X2YeygV1kT7yipe1m6fgY4MjVX+3uUC
	 3U5/zpnU01kuv6lWbAXw+6Py7T4N16PxPD+WPvFV9sMb/y1ujL6F2HGshYtQEsJUuGaeZ
	 9HTF7VA61oTY7o5lhkDno7VF4mOD8YNYJWy9e0uHalmuo47MftHlLw3s9DCu2V3ILnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283837;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gpkKIS+LxeWozK3Cpm6zAWwA29Mc+e9uBA22Y+NBvxE=;
	b=kWidLkTXW1rQvp77QmgaoUIFeBNnk9N8hr6zeYtMF3KOIt25mEtVW2gUncf8dVOisw40
	 y6AuezvTv9PKN5A3Z6Enm/H+tniBNrwLQPXGC/Xwru4cJfDiN5W9eoEpJpoUnQUsJ2sJH
	 1Xm9XhCzBy+oaMFIiaiVd0lWIYXWQcDPNR+yebKZMBSjXDGOD9W72GETyTMqvgKRIxo0y
	 jRtE9LJJ+28XoRakyjlgRpAdb3YHhhpODEP0deDXdNHi2RFP+ubeUgE9ztZQF4oWcf5Z8
	 nBmT/nhMDRTRCeV6rxD5di32wjrHQk/WgSH9sKw6tWKIOGpygeP0OSb7r8dXb8+ffzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWMlHUnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB29606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 07:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWMlHUnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4491F000C1;
	Thu,  3 Dec 2026 07:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796283837;
	bh=gpkKIS+LxeWozK3Cpm6zAWwA29Mc+e9uBA22Y+NBvxE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NWMlHUnHXEB8d8MJYplxe3j4bnB+niVyB+IIHQNxiGpXOGk7d3C5E/8kig8Lkclp7
	 uRU4G6ec1qrhXFO2LmMBXJamVWqF6a2vs8SeBezALMNwP8JjMJn0aT2i4aVgGq4NKv
	 Ix3WaIX5KJ/F3xSFuOBLTuHsMRzTb1oMZGKbGG0R/YKQys1CZC9DacLKpsN7EOX53l
	 bd7o7UTSUkSyh6wjQJcZ3923L5qerMYRnjq2IYJTGrqM3ZMtfMjJEpSqKk6wA49qnl
	 xr5GoJaxruRyIwySH/93eRZdGuZqTpuME3IZ4zK3qRsStFBVkORI6xSf1TUHOpXnQ/
	 UacxsrV3tJvMw==
Message-ID: <cab8ed83-3874-4214-8575-1bfd85bccd99@kernel.org>
Date: Thu, 3 Dec 2026 16:43:55 +0900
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
Subject: Re: [PATCH 29/52] blk-zoned: Add lock context annotations
To: Bart Van Assche <bvanassche@acm.org>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@infradead.org>
References: <cover.1796261587.git.bvanassche@acm.org>
 <700c5117bd2401b4c60fc1f9293dca58550498e3.1796261587.git.bvanassche@acm.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <700c5117bd2401b4c60fc1f9293dca58550498e3.1796261587.git.bvanassche@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/03 10:59, Bart Van Assche wrote:
> Annotate the zone write plug functions that are called with
> zwplug->lock held with __must_hold(&zwplug->lock):
> - disk_zone_wplug_abort()
> - disk_mark_zone_wplug_dead()
> - disk_check_zone_wplug_dead()
> - disk_zone_wplug_update_cond()
> - disk_zone_wplug_set_wp_offset()
> - disk_zone_wplug_schedule_work()
> - disk_zone_wplug_add_bio()
> - blk_zone_wplug_prepare_bio()
> 
> Annotate the zone revalidation functions that are called with
> disk->zone_revalidate_mutex held with
> __must_hold(&disk->zone_revalidate_mutex):
> - disk_revalidate_capacity()
> - disk_alloc_zone_resources()
> - disk_init_revalidate_args()
> - disk_revalidate_zone_resources()
> - disk_revalidate_zones()
> 
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>

[...]

> @@ -826,6 +827,7 @@ static void disk_zone_wplug_abort(struct blk_zone_wplug *zwplug)
>   * unhashed when its last reference is dropped.
>   */
>  static void disk_mark_zone_wplug_dead(struct blk_zone_wplug *zwplug)
> +	__must_hold(&zwplug->lock)
>  {
>  	lockdep_assert_held(&zwplug->lock);

Since we already have this assert, what does the __must_hold() do exactly?

-- 
Damien Le Moal
Western Digital Research
