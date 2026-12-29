Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508106;
	b=AoRawVmjVDy3Zh82uUvqvaVRqiA6Mtp5z6VcDTYsE52Fljt8GzKRI9JwTFqlW8IByfnl
	 t1t8oEpNAn14PhRrgBGAvaGrSnNyoGWbCmKXCeNV+fRf8qguArDJdiMstkn4XWKPvJTEg
	 b/9eH4lWFqW+gadptY9rMQpCZKo4nnt4Oq0Mr9opxROW/ldaRQdeXqS0HungYxM1sJgrx
	 Y1YDSXZEMf1boW18XjeX+0So1mjKKKnBWvqffb2h/Bzfjd08oRJU0TPwcoEQzrT1U3nCw
	 LCVxr2vBJplLpVg+7QIkc9m2YYb0rOttUEbt2IcHiycBZk/RjpG0n+Qbt1WNqpVnr5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508106;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=trZYJpbl/XpO5qb0kKDA44FeL9CijrPpptYdXKZ88n8=;
	b=tOCoSUxiAsoTc4APKRyZOajI4igbuER4fid8pNvrzHZDhEBtoHzTrh8ZoLrF7JAtYpMT
	 0cPNZu1FLpjzJdA0gYpUOYYcRTamVRrbUonsQ6gcxrt+X6b9cZP6BxsJOV+HMWkdMorKE
	 XYQ3UrhLF9ykGSeVOC2dmGi84y/S8g9k49vBHQ+uBqmOX142UYYT1Tp5e98npnKr7VMuK
	 BIquhgIwLlJAB+CT/uyrIK27JqhPrU3jybOLmstJGb5mOgAnL7RHkNMkrBEQi/nBllRR5
	 Ox9mpzd+a0TmJrRqEyZ6jrFopSamNYTRj+mFfy5uqjQ6qxy8whu1CDPKnjO6jGGpUXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLNwHgF8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8FD606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 01:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLNwHgF8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1A91F000DB;
	Tue, 29 Dec 2026 01:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798508106;
	bh=trZYJpbl/XpO5qb0kKDA44FeL9CijrPpptYdXKZ88n8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QLNwHgF8LbhV9cYy/qTXHfw9MrwP+oHjo29EFATn/8YiNblw4pE3kLZf/d0ONS2HH
	 9cQgr5Px2LyC3UGke01I3/dVloBd+KbsdCELT3/Ga/YOUVnGRiCVxxo6ghVO3TXUzW
	 FP9++Z1wUalpXZNlCL5rtz0yrrpNcBZc2SCeOxeZkU6cXD8cPzGWl2aCEgVLJmIsBu
	 65GTosmGYnyGk5TArV91SzuS8ocUJI671S71Oix4a5v378U4aDo1VRxujkDVEH4W2n
	 uw3n5d8pQcPkuhBt/XZbp6pHgwD8w61F5oeJ3V/J3/nEWpRC12AuqquyFRYANo6Z++
	 zptM+jZrTBkUw==
Message-ID: <1afd8f36-eb2d-445f-bb7c-8709010ef4c7@kernel.org>
Date: Tue, 29 Dec 2026 10:35:04 +0900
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
Subject: Re: [PATCH 2/4] zloop: do not clear the gfp mask of the zone files on
 removal
To: Naman Singh <namsingh419@gmail.com>
Cc: hch@lst.de, axboe@kernel.dk, linux-block@vger.kernel.org
References: <20261228105350.45173-1-namsingh419@gmail.com>
 <20261228105350.45173-3-namsingh419@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261228105350.45173-3-namsingh419@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 19:53, Naman Singh wrote:
> zloop_free_disk() restores the gfp mask of the page cache mapping of each
> zone file from zone->old_gfp_mask. But this field is never set, and zloop
> never changes the gfp mask of the mapping either. So removing a device
> sets the gfp mask of its zone files to 0, and it stays like this for as
> long as the inodes are in memory.
> 
> Page cache allocations for these files can then not reclaim memory. With
> the zone files on tmpfs and most of the memory used by clean page cache,
> writing to a zone file after removing the device fails with -ENOMEM:
> 
>   dd: page allocation failure: order:0, mode:0x40000(__GFP_COMP)
> 
> while writing the same amount of data to another file of the same file
> system works.
> 
> Remove the field, and do not touch the gfp mask.
> 
> The bug was found, and the fix written and tested, with the help of an AI
> coding assistant (Claude Code).
> 
> Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
> Signed-off-by: Naman Singh <namsingh419@gmail.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research
