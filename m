Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595581;
	b=CRbrUA8QB+r0vUfWLm0rYzNbgmIljLj0EQN7fge6/C3RMyn9hUw9xMd13T/9Op0Bh5dd
	 AE4IJAaV6ux+Bc3UGMEZ6qyh5EnSIuJgXhGqXJMCHHYp/xLU2DyYeZhMwIIoZK6YXkaxP
	 2zvgBoxZVLHYEfQXBb0Ktzv4SIs4PcC+Qpf3hCSn7GjJ1m95Ttiw38QHbyuDbdz0DJEF/
	 aoBcBMNo95L0XDQESRxeracjDKz7O2f42NajF/KonjRgyUXCNe989Uf4hMlWeY9pjJ9RG
	 MgCmeeBvnyXBpAiYx/oukri3nLWvqia3f5TPz+2lRxWnEfYBsqVSTkgBL+2vKdRaKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595581;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=F1qzpb7J6ZO7EFVZpQnpyd1yfEOOLmmYCqolBQisf1M=;
	b=Ii0QiOE/uZW70jECNIJ8YZG+sB52E49Iq6huTJvVgQNuQVcfcJJsNDODVHqLOoKx4kvU
	 pDV73b0/CTqd72iLeczvmQIixAL1QXnnPCYOPXjHiqdKBa8eKGnmppCkENGWLJZV3Se53
	 dk0bl+9HcoRqYAlDn0vorHNgxpruMTAsrBVAAupq4n6wSePFb7oQTcqxUjjmedUhvdpkL
	 byJASW2BYuxwmeEYWsZ3EPQnfEZAvvova3tnMAwOsfsXWoQRrfZNsyTtHodDfZnwAftzh
	 rRkZrhMV/4mhnHd3N23PFHXQfb22REwNBYcXnqfK456dtkMo/pvG4UU6ptDW7fPmvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPfs3UCx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E46D606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 01:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPfs3UCx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1522A1F000D9;
	Wed, 30 Dec 2026 01:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595580;
	bh=F1qzpb7J6ZO7EFVZpQnpyd1yfEOOLmmYCqolBQisf1M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FPfs3UCxZq7NdAgAS5RfL6XlMymjmnzXKpfrVNFWHrzAZcyEDlM9McgwlOCQyDvpv
	 puGIc1jVscOfoV3Q77HTLV66tv16fFRFnE9CIpWY3zkLt02mfzvatu1F1Zio1VGg16
	 LYQp9K0oDIuDtpxI/UQI20Q/YvI6CDeCEbRsEppo1oYAC53YUohqGppS+iSXJSxnXz
	 fy5R6VG8sJBw+HQDXQvsk9we4hwLZ4XuQlOuFRAVEqGrXIaxnD52u4DzBlGic+uasF
	 E5/LpMoUlxCu5jEM0J7D25XhTHlGKdVxWcuZZxg83thct4QaWTcB0eZ1EOT0fZ78RJ
	 zaju9L9DVtXmg==
Message-ID: <ef228dc2-1511-4e7e-b9fa-7869e55834c2@kernel.org>
Date: Wed, 30 Dec 2026 10:52:58 +0900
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
Subject: Re: [PATCH v2 3/4] zloop: check the zone condition under
 open_zones_lock
To: Naman Singh <namsingh419@gmail.com>
Cc: hch@lst.de, axboe@kernel.dk, bvanassche@acm.org,
 linux-block@vger.kernel.org
References: <20261229144228.43177-1-namsingh419@gmail.com>
 <20261229144228.43177-4-namsingh419@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261229144228.43177-4-namsingh419@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 23:42, Naman Singh wrote:
> When the max_open_zones limit is reached, zloop_close_imp_open_zone()
> closes another zone, holding open_zones_lock but not the locks of that
> zone. zloop_lru_remove_open_zone() and zloop_do_open_zone() however check
> the condition of their zone before taking open_zones_lock. If the zone is
> implicitly closed in between:
> 
> - zloop_lru_remove_open_zone() decrements nr_open_zones for a zone that is
>   not open anymore. As the counter is unsigned, it can wrap around. From
>   then on the limit always seems to be reached, and opening or writing to
>   an empty or closed zone fails, even after a reset of all zones.
> 
> - zloop_do_open_zone() puts a closed zone back on the list of open zones,
>   or sets it to explicitly open without counting it. The next write to the
>   closed zone adds it to the list a second time, which corrupts the list.
> 
> This is easy to trigger: with three threads that write and reset one zone
> each on a device with max_open_zones=2, CONFIG_DEBUG_LIST reports within a
> second
> 
>   list_add double add: new=..., prev=..., next=...
> 
> or "list_del corruption", and then the writes hang. The wrong counter was
> seen with 8 threads that write to, close and reset one zone each, and with
> a udelay(200) added before the lock is taken in
> zloop_lru_remove_open_zone().
> 
> Check the zone condition with open_zones_lock held. Without a limit, zones
> are never implicitly closed. So do not take the lock and do not track the
> open zones in that case.
> 
> Fixes: b2a78fec344e ("zloop: add max_open_zones option")
> Signed-off-by: Naman Singh <namsingh419@gmail.com>
> ---
> Changes in v2:
> - Without a limit, do not take the lock and do not track the open zones.
> - Update the description: the bug can be reproduced without a delay.
> 
> I also tested the proposal to use mutex_trylock() on the zone to close, and
> to return an error if that fails. As the zone lock is held while a write is
> submitted, the trylock fails very often. With 8 threads that write to one
> zone each and max_open_zones=2, more than 95 % of the write attempts failed
> with EIO. With 3 threads it was more than 85 %. So this patch only uses
> open_zones_lock.

Well, with such extreme limit and heavy workload, that is kind of expected.

[...]

>  static bool zloop_do_open_zone(struct zloop_device *zlo,
>  			       struct zloop_zone *zone, bool explicit)
>  {
> +	bool ret = false;
> +
> +	if (!zlo->max_open_zones)
> +		return zloop_set_zone_open(zone, explicit);
> +
> +	/*
> +	 * Opening another zone may implicitly close this one with only
> +	 * open_zones_lock held. So check the zone condition with this lock
> +	 * held.
> +	 */
> +	spin_lock(&zlo->open_zones_lock);
> +
>  	switch (zone->cond) {
>  	case BLK_ZONE_COND_IMP_OPEN:
>  	case BLK_ZONE_COND_EXP_OPEN:
> -		if (explicit)
> -			zone->cond = BLK_ZONE_COND_EXP_OPEN;
> -		zloop_lru_rotate_open_zone(zlo, zone);
> -		return true;
> +		/*
> +		 * Move the zone to the tail of the list, so that zones are
> +		 * implicitly closed in LRU order.
> +		 */
> +		list_move_tail(&zone->open_zone_entry,
> +			       &zlo->open_zones_lru_list);
> +		break;
>  	case BLK_ZONE_COND_EMPTY:
>  	case BLK_ZONE_COND_CLOSED:
> -		return zloop_open_closed_or_empty_zone(zlo, zone, explicit);
> +		/*
> +		 * An explicit open fails if the maximum open zones limit is
> +		 * reached. For an implicit open, try to close an implicitly
> +		 * open zone first.
> +		 */
> +		if (explicit) {
> +			if (!zloop_can_open_zone(zlo))
> +				goto unlock;
> +		} else {
> +			if (!zloop_close_imp_open_zone(zlo))
> +				goto unlock;

This one is still likely a problem because it will close one zone without ever
locking it, so there is a race with a write to that implicitly closed zone. I am
not yet convinced that this patch fixes that as it addresses only the case where
we do not have an open zone limit. If there is a limit, the issue is still here, no?

I think we need to use the wp_lock spinlock to modify the zone condition, and
track the number of in-flight operation for the open zones so that we do not
implicitly close a zone that has on-going ops. The latter alone may actually be
enough.

> +		}
> +		zlo->nr_open_zones++;
> +		list_add_tail(&zone->open_zone_entry,
> +			      &zlo->open_zones_lru_list);
> +		break;
>  	default:
> -		return false;
> +		goto unlock;
>  	}
> +
> +	ret = zloop_set_zone_open(zone, explicit);
> +
> +unlock:
> +	spin_unlock(&zlo->open_zones_lock);
> +
> +	return ret;
>  }
>  
>  static void zloop_set_zone_cond(struct zloop_device *zlo,


-- 
Damien Le Moal
Western Digital Research
