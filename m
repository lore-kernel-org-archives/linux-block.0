Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905819;
	b=OgTcucaxMpeKQ6aw/3rN8I0gfWR461i4Z0Y61vsvx1K4LuGbNzGohNSXWB14KLj6MbSH
	 6cYEIVm7K+1riIOQumSOZCYx/6iarVkrbFzUahPPqjUPGnbYP2lJLl1i0ZLyNaarjeau5
	 ayvSziXgjkPkItMPbeZR7FJcunEffi69Pq/vZQOl1cjOH8MLKVMPKpUCCoWfjqj6Gn7Ef
	 g4K0MudAbNLW82RwUPx3mziduxvWhRptH2h1MH88tgLrqXhiZNOTC3RS7eji5KjYN51pN
	 hB8Lpr3pPxW3Aswh40uwkgbpzD+B75ZtBy+LjmoRawhppTYGlAUPfdbZAErsnz8M2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905819;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4R4C73T5v4oWSz0gEzOM1eBHEvDKKw3oD18W+q95m00=;
	b=QzytU+yGzw/vvn1G+1wTqwdiG+45GhvDTkP6LJKiyh7Yck045l0KMogi2Gs4ru+EkUav
	 17sUADg8NKo1cmvuYL8yla/3E6TulEozsJhl7HRjzHOL1riQQK0o1oxNx8fvHpAP/bvyq
	 wRmqFw67e8p13LY7PzttLQEpQI5DhPGPRW1XD5xySpvYGK/er7Wzf4H/O8voc4ryRp6vE
	 MS4EwLDlfcz+JvT2JWF7164WlT94O6JhILidOKjATh2bLWIm0qCxJdYHM+i7hHApJS2cg
	 S5GSm1C1O8d572xowNSvLTpzLU/TyuFmANoI1MN9dwh72q62cfO8NKOGWwcY53F0Djw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTrYa+78;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0A3606A31A;
	Tue, 22 Dec 2026 02:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTrYa+78
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC2A1F000D9;
	Tue, 22 Dec 2026 02:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905819;
	bh=4R4C73T5v4oWSz0gEzOM1eBHEvDKKw3oD18W+q95m00=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=XTrYa+78Ucrr6jjEInNXN9do392ZHVOW1UbTgv9Ql6Otn4vkVszk4dl0fnzyb+NcU
	 0A+GkcXQEGXy9HNXn8qlQkUup22E4aXDBVe3ZXLCZInE4Pn39bZ9WNhGOpngy42yZp
	 WrTDeEaFnl6d8wcWHETaFOwXY00oHCCvtT/pSIphyTpVe9LF+568zL2Jnla2qbEch4
	 +H3x8bDZkbpLgKwb8LeAhMFUsGGe23SMIHRzSTRiw/fBo+hGY4nSurXPKlMxW8iUQG
	 BvD/LiW+N6E9QQqmK22gFug3XoPBEvzZ5zKzah/gmH1h5vnyk9N1WtOqKrtTgEahC7
	 sImXOfqK5iJwA==
Message-ID: <4d077789-ccc2-4f87-b0be-a527aa57ab0f@kernel.org>
Date: Tue, 22 Dec 2026 11:16:56 +0900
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
Subject: Re: [PATCH v4] block: handle zone write plug errors when the bio
 fails
From: Damien Le Moal <dlemoal@kernel.org>
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>
Cc: "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>,
 Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005327.375214-1-mc@raidlab.org>
 <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 10:44, Damien Le Moal wrote:
>>  /*
>>   * Set a zone write plug write pointer offset to the specified value.
>>   * This aborts all plugged BIOs, which is fine as this function is called for
>> @@ -1687,7 +1699,15 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
>>  		goto queue_bio;
>>  
>>  	if (!blk_zone_wplug_prepare_bio(zwplug, bio)) {
>> +		/*
>> +		 * The BIO may end late, after a recovery of the write pointer.
>> +		 * Handle the failure now. The BIO did not plug the zone, so
>> +		 * detach it from the zone write plug.
>> +		 */
>> +		disk_mark_zone_wplug_need_wp_update(zwplug);
> 
> Why the abort? The BIOs already plugged are *before* the newly received one
> being handled. So I do not see why everything already plugged needs to be
> aborted. The original code was actually doing an abort in
> blk_zone_write_plug_bio_endio() but that function is used for BIOs that were
> issued too, and in that case abort is needed. But it should not be needed for a
> BIO that has not been issued yet.
> 
> Marking the zone as needing a wp update is fine I think as that will force the
> user to do recovery to correct its view of the wp.

Note that marking the zone write plug as needing an update here will actually
also fail *all* plugged BIOs since blk_zone_wplug_prepare_bio() checks that
flag. So that is not great either since that would fail all these plugged BIOs
that would likely be just fine otherwise. Though I like the idea of processing
the failure directly here as that avoids the already existing abort.

Since you are able to recreate this issue, can you see if simply clearing the
plugging flag and doing the zone write plug put is enough?

> 
>> +		bio_clear_flag(bio, BIO_ZONE_WRITE_PLUGGING);
>>  		spin_unlock_irqrestore(&zwplug->lock, flags);
>> +		disk_put_zone_wplug(zwplug);
>>  		bio_io_error(bio);
>>  		return true;
>>  	}


-- 
Damien Le Moal
Western Digital Research
