Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092788;
	b=4wCjl2ZSNc+OfieFBl/H8LNUUbFGfaTVWddwqSs7NugzWXGCwe0+zDSmS633nCYDVOH3
	 4QgHiGeRU1rmSYCXsGxJbQwp11GyiL+xUaZOJ7WfIOFqu7oa6CZi3afHbqiOfRcJk5i4w
	 +cM5qjJ9Qug3js9zXqKTzkQufRBmK3NBzO28tHryUJxyVhwXZ+yyag0Qb002/TUx8KMaG
	 dR0EwANafX8L36BhWLVJQqmskV3ePEWOViQj1gIswCtyISCzM34DYDSGbD2gr55sdpuOk
	 ce3ql9taEyMx4xe9iZ4rcN0WZd7DXvTPk8JAgw801lmuGGkzm2XOSFcekTlX5+kQTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092788;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ldg0BVYJSvRCeFwrrTDGHeCBBOzsUb5vwKPXKZ0cgnQ=;
	b=sEkPS9W4vme5G/Bem0VqYyntJnu/CN3ABWGeU2v4yt7xdqiSns4eB2pIFYiVx6eTijbQ
	 KzPy11TF3d6kD7ZrCN3PqdNcG4NMV0kIXUMdh0QTdCNCuYVj849XSeshqMA/UkngwZXiV
	 WEwLJukoDIQ2R+dakxPs6kFmAtly9e60tQ17shD38yd/7W5QkDn2Pga6LqFLrHf+dqBjF
	 V7uMyNkwEgZfwCHZM+i2wDvbvRqKOtfCMcXUi+qHPhsJUNVPMJQS3iqXcLRjGrm7KElCz
	 tfKQh/WghmOfRcSd9B67DAEPBivtUH6l9rLqxklpqBnA5cD8YJ2s7xxN+H4L9oUN7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V4/Y4Mbj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41C4606A31F;
	Thu, 24 Dec 2026 06:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4/Y4Mbj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50EFA1F000D9;
	Thu, 24 Dec 2026 06:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092788;
	bh=Ldg0BVYJSvRCeFwrrTDGHeCBBOzsUb5vwKPXKZ0cgnQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=V4/Y4MbjowsQwqQMKKZcKKAXh5b2CzPzGBPWlQNoqJRBbW9Yb2XUTRsbjmwxaXsN9
	 GI8x5hTMF9CGat4pcLGxmHt52YZ7ygmNLbJnpm9nrLWBbm7m6H+SwR+K8VVUB+8PVP
	 PhiR0VhGr86SsW+aYHHNgwq2tTMYIpTD6V/ihqWTMjcbVdOvk1Y1SNL/j5r6HIDKX3
	 tp3x+jPdd5xq+ltJFZikDmDDXj1QxdXwik2zw9FRQfElEjZutIli44xRX5oHt1qWII
	 oyzoUwicnnjF4vWfs6UVDV73mueCTZ7O1MUBqoE2sSPBWk+iI5oN0oeVRSvz1TXudz
	 37NHkGIeYUH4Q==
Message-ID: <f0d79ab0-0a6e-4652-8fcd-0c6e75afa387@kernel.org>
Date: Thu, 24 Dec 2026 15:13:05 +0900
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
Subject: Re: [PATCH v5 1/2] block: reject writes past the zone capacity before
 plugging the zone
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>
Cc: "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>,
 Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223211516.2422186-1-mc@raidlab.org>
 <20261223211516.2422186-2-mc@raidlab.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261223211516.2422186-2-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/24/26 06:15, Miroslav Cimerman wrote:
> A new zone write plug takes its write pointer offset from the first
> write to the zone. If this write starts past the zone capacity, the plug
> gets a wrong offset and the zone looks full. This write and all later
> writes to the zone fail.
> 
> If zoned_qd1_writes is enabled, a report zones does not correct the
> offset, because the rejected write does not set
> BLK_ZONE_WPLUG_NEED_WP_UPDATE. The zone then stays unusable until it is
> reset. The same happens if the zone only gets REQ_NOWAIT writes.
> 
> A write past the zone capacity always fails. Reject it before getting a
> zone write plug.
> 
> Fixes: fe0418eb9bd6 ("block: Prevent potential deadlocks in zone write plug error recovery")
> Suggested-by: Damien Le Moal <dlemoal@kernel.org>
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
> ---
>  block/blk-zoned.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/block/blk-zoned.c b/block/blk-zoned.c
> index 587b07997585..df5eb3ec26d1 100644
> --- a/block/blk-zoned.c
> +++ b/block/blk-zoned.c
> @@ -1609,6 +1609,7 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
>  {
>  	struct gendisk *disk = bio->bi_bdev->bd_disk;
>  	sector_t sector = bio->bi_iter.bi_sector;
> +	sector_t offset = bio_offset_from_zone_start(bio);
>  	struct blk_zone_wplug *zwplug;
>  	gfp_t gfp_mask = GFP_NOIO;
>  	unsigned long flags;
> @@ -1636,6 +1637,16 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
>  		return false;
>  	}
>  
> +	/*
> +	 * A new zone write plug takes its write pointer offset from the first
> +	 * BIO. So fail a BIO that starts past the zone capacity before getting
> +	 * a plug.
> +	 */
> +	if (offset >= disk_zone_capacity(disk, sector - offset)) {

The "- offset" is not needed here.

With that removed, looks good to me.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

> +		bio_io_error(bio);
> +		return true;
> +	}
> +
>  	if (bio->bi_opf & REQ_NOWAIT)
>  		gfp_mask = GFP_NOWAIT;
>  


-- 
Damien Le Moal
Western Digital Research
