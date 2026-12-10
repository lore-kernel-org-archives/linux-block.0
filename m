Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870797;
	b=dAKRVtuuvlFBvkgWYaCZYQQYdG98KkUoZ+Vns1AgQyUYiSLoIqf/XIWR5rd2wNTR4SLf
	 8nU1XFvyUpX/WsekN1EnqsOJY459cddb9DkMDvcBPLozT+Rncr8+VLbbrFzhS7aDyJ5hS
	 NbI1TYi6CIMe8t/ywbmRW2lr2s1r+JpEvgs6feBQAAf9B0EXC9aT26fj0HRwpDFi4KnIE
	 A2D1bKBeQZR3m6gYGznS+lTu/bqarFHs8bdPT2N3we+/B12IPEdMaGaBEiQD9GWRbqOAK
	 QamxP+dTELiGy5z5Cygi/zsmcuQAGPF+1HhJmpwdN181oan6wQPQ7pkQTzKxeyjSfgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870797;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=23bdVO3P+X7ykDTG7Abfc9digmRTTRkUamuutnxZpjk=;
	b=uhyAfVllRCaSrFesKLSLLnPGJpFIjRlFs4JE4ArBnK8kBDSgXuV7WY4O9vtbHjxVaecE
	 kTB7HioFX64kvLxbarH+Epo7eXnG4Bu6nVs+/9aT34l3MVmRmkBQsmTNQr/5sJH3mXC96
	 G/jqDbRfQ7i4rRaP5BCXlYt3yCTRwKkku+fdsBWiOHvzrDTZK4AoyKaDDGXJHmufDhjRY
	 kKOgEbeYzbdOVeX7ETlgH48j5rfL8Tj/lRTY5UZ73aDr8huV0ByKNLc6vmH91FADy5o7J
	 VelcOnA0n7koNyfsj7qTYxa66a8id7p2+miW6h7DuV048+8cDhVY/LEQ7e6eylu/QWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AruZB1YR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C62606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 02:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AruZB1YR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0991F0092B;
	Thu, 10 Dec 2026 02:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870797;
	bh=23bdVO3P+X7ykDTG7Abfc9digmRTTRkUamuutnxZpjk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AruZB1YRt2aI5yzFIKakW6uJ+S36uhHTaaau8LDwTtzk+uOrhLJpXuHf1w8X1vSQ5
	 fGIBSSoVwk/B9ajEDlD1OEqHtfCnuv6lghV9GiDheOD1Xz8rCykGtlJdhlICcbD5qQ
	 u43G5VYtEXBVoaOBNnJ2oYjDzPgaHx6CIKr7SFCJFqPuMfX+rO8qyA7VngCGLQkV3L
	 lzrNU92ymffPpqYSCuojU9DxcIhIyd/NaV/D/2nYIsQYURLfS3iN7lP0OAzvsIz5qu
	 2HrWkpbC4g5cwA2qbvdqOzeyek9Uz4FVPtm7Xvcj1MtgLin18x20whlrcG7L+VHwAH
	 kYYc+PqEfmjdw==
Message-ID: <433a04e8-6fbb-4d5d-a273-243eb2e37222@kernel.org>
Date: Thu, 10 Dec 2026 11:46:35 +0900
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
Subject: Re: [PATCH 2/2] null_blk: lock zones before closing them implicitly
To: Yingjie Wang <flashhhhha@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: Niklas Cassel <cassel@kernel.org>, linux-block@vger.kernel.org
References: <20261209112945.125012-1-flashhhhha@gmail.com>
 <20261209112945.125012-3-flashhhhha@gmail.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261209112945.125012-3-flashhhhha@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 20:29, Yingjie Wang wrote:
> When a zone needs an open zone resource and the open zone limit is
> reached, null_check_open() calls null_close_imp_open_zone() to close an
> implicitly open zone. This is done with the zone of the command locked
> and with zone_res_lock held, but without locking the zone being closed,
> although the zone lock protects the condition and the write pointer of
> that zone. The zone can thus be closed while another command holding its
> lock is changing it.
> 
> For example, a write to an implicitly open zone keeps the zone locked
> while it processes the data and advances the write pointer. If the zone
> is closed in the meantime, its condition becomes CLOSED and
> nr_zones_closed is incremented. If the write then fills the zone, the
> zone becomes FULL without nr_zones_closed being decremented, and the
> count stays elevated after the zone is reset. With zone_max_active set,
> writes to empty zones then fail with BLK_STS_ZONE_ACTIVE_RESOURCE.
> Similar double accounting is possible when the zone is being reset,
> finished, closed, or set read-only or offline. KCSAN reports this race on
> zone->cond (null_close_imp_open_zone() and null_zone_mgmt() are inlined):
> 
>   BUG: KCSAN: data-race in null_check_zone_resources.isra.0 / null_process_zoned_cmd
>   write to 0xffff888009a0aa84 of 4 bytes by task 144 on cpu 2:
>    null_check_zone_resources.isra.0+0x2e4/0x350
>    null_zone_write+0x671/0x840
>    null_process_zoned_cmd+0x76/0xe50
>    null_queue_rq+0x4c5/0x780
>   read to 0xffff888009a0aa84 of 4 bytes by task 145 on cpu 3:
>    null_process_zoned_cmd+0x1e4/0xe50
>    null_queue_rq+0x4c5/0x780
> 
> The zone to close cannot be locked from null_check_open(): its lock is a
> mutex for memory backed devices, and its holder may be waiting for
> zone_res_lock. Instead, have null_check_open() return BLK_STS_AGAIN, and
> have null_zone_write() and null_zone_mgmt() unlock their zone, call
> null_close_imp_open_zone() and retry. null_close_imp_open_zone() now
> selects an implicitly open zone with zone_res_lock held, then locks that
> zone and closes it if it is still implicitly open and an open zone
> resource is still needed.
> 
> Also set the condition of a zone that becomes implicitly open while
> holding zone_res_lock, together with the counters, so that an implicitly
> open zone can be found whenever nr_zones_imp_open is not zero. Changes
> from the implicitly open condition are still made after zone_res_lock is
> released, so the selected zone may no longer be implicitly open once it
> is locked, in which case the caller just retries. If no implicitly open
> zone can be found, fail the command with BLK_STS_ZONE_OPEN_RESOURCE
> instead of exceeding the open zone limit.
> 
> Fixes: aa1c09cb65e2 ("null_blk: Fix locking in zoned mode")
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>

[...]

> +	null_lock_zone(dev, zone);
> +	spin_lock(&dev->zone_res_lock);
> +	/*
> +	 * Close the zone only if it is still implicitly open and if an open
> +	 * zone resource is still needed.
> +	 */
> +	if (zone->cond == BLK_ZONE_COND_IMP_OPEN &&
> +	    null_check_open(dev) == BLK_STS_AGAIN) {
> +		dev->nr_zones_imp_open--;
> +		if (zone->wp == zone->start) {
> +			zone->cond = BLK_ZONE_COND_EMPTY;
> +		} else {
> +			zone->cond = BLK_ZONE_COND_CLOSED;
> +			dev->nr_zones_closed++;
> +		}
> +	}
> +	spin_unlock(&dev->zone_res_lock);
> +	null_unlock_zone(dev, zone);

Hmm... your commit message rightly explains the race with writes that make a
zone full. So here, if the zone became full exactly between the zone_res_unlock
and the null_lock_zone(), this will change the full zone to closed, which is
incorrect. So we need to check for the FULL condition.

More generally, the unlock and lock introduce a tiny time window that create a
race with concurrent open/close/finish/reset operations as well, so this is all
still very fragile.

I am not sure how to best remove that race though. One way this could be fixed
is to have an atomic counter of inflight writes for the zone so that the search
for an implicit close zone can skip zones that are busy with write operations
or any other operation. Not entirely sure that would be enough though and we
may also need to serialize the zone management operations with a work queue.

-- 
Damien Le Moal
Western Digital Research
