Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967598;
	b=SrCKCYquVVq1y8DjOAb8Lqb11Y0Y7VSTSCZEYuTkMQwSSjwNZqS7D561LsK3rKC3wUga
	 dx1TT/IJzRzwlhs0hJNhHc73wyE5fnlqs8Gq97Ej7ZzTW3J8lg20oBibzc7Z3dPchWNi7
	 6o0DA8tnOIVb9sLWLfyGJ1fdhrGJMMHU6PeBy79s4NlIRF59dNASgd2xBi7LA5oUdEdQW
	 APteNXVUBUgyChBcsxOQ+VyQm6nlq07a8h0k6wmxgw/eTmMMaBXzZ7dEkPkhTAJ5MUbQn
	 28ickxOgEnQOA9Wu5nEL4O1Zf/Au6xOOnjithfKOHhAtMHZ4ygnngjZO3dRQSsJfaJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967598;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1+k/IwYVEeDvEKEuFXwm7CF/O5fwXV4EEOJ3wDaqTSs=;
	b=tzZncKoUCzEFWQcCkAmGzp3d8mGTqFmvZzkimuaU9WedYYhPERV4R/0QGPuIvvOTVhSa
	 5Twqoc5IGg0VUckTmebvzeAg3Cd4X18NBrUB7SYBTBeswmtG3kSgHvyMSndFXu4V4FhSi
	 OtKTu9bqBdRSlXWz+7Cs0dfij2x0UaxTofvG1gWyr8taz6uUQXO1F6AnrkSLQnSXWXXlD
	 XPDKzBx6m2NgNA+XLz8iDP48oof5lneySkkCgS1l6jgchkGhuUSoSu53JpNuyQnnVMwO6
	 0ED0+lcsm5xEubOKMuHHDS9W56LLcilstfL1J9EkS0xjJOV81ttQde0C/JEZ6GN3HrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItiZ8BIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58071606A327
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 05:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItiZ8BIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39A721F00A12;
	Fri, 11 Dec 2026 05:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796967597;
	bh=1+k/IwYVEeDvEKEuFXwm7CF/O5fwXV4EEOJ3wDaqTSs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ItiZ8BIiVLYV01t5X7AT7I2SOX1fQ6uPp07uBHADCs/LQOFD2pEfbsTtbxspqPzF7
	 xkQ13IIg21tcyhLoUcfgGWKGv4G3+e9MvT8TviVGgxaDLVB6EBpzgxJeEoT0coGnoD
	 007aozm7D6ZJ+/wfCANL/JXit8zUu2X/EvC/vJT56i8zPvJY081DSOsFEvTa2b1Q87
	 Qm2XrrTFmCb+6ZBRGnF3qRqG9UCd2BaLXVLveB1R4LTlGyWt0mtoGNvdtc2+TWzNXJ
	 VTAjF8/HBKBdGy+Hp0uyLqxhkAQDeow25dAsRriSjwFmRnWH5wu+164U7WqwnVgUMs
	 3xsYJxpa74xrg==
Message-ID: <9465519a-f852-428d-8815-e7b4cb6fe4a7@kernel.org>
Date: Fri, 11 Dec 2026 14:39:55 +0900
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
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Niklas Cassel <cassel@kernel.org>,
 linux-block@vger.kernel.org
References: <433a04e8-6fbb-4d5d-a273-243eb2e37222@kernel.org>
 <20261210081307.471116-1-flashhhhha@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261210081307.471116-1-flashhhhha@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 17:13, Yingjie Wang wrote:
> On 12/10/26 11:46, Damien Le Moal wrote:
>>> +	null_lock_zone(dev, zone);
>>> +	spin_lock(&dev->zone_res_lock);
>>> +	/*
>>> +	 * Close the zone only if it is still implicitly open and if an open
>>> +	 * zone resource is still needed.
>>> +	 */
>>> +	if (zone->cond == BLK_ZONE_COND_IMP_OPEN &&
>>> +	    null_check_open(dev) == BLK_STS_AGAIN) {
> [...]
>> Hmm... your commit message rightly explains the race with writes that make a
>> zone full. So here, if the zone became full exactly between the zone_res_unlock
>> and the null_lock_zone(), this will change the full zone to closed, which is
>> incorrect. So we need to check for the FULL condition.
> 
> I think the zone->cond check above already covers this, since it is done
> after null_lock_zone(). With this patch, apart from device setup,
> zone->cond is only changed with the zone locked: in null_zone_write(), in
> the zone management functions called from null_zone_mgmt(), in
> null_set_zone_readonly_or_offline() and in null_close_imp_open_zone().
> A write that fills the zone sets BLK_ZONE_COND_FULL before releasing the
> zone lock, so if it runs in that window, the check sees FULL, the zone is
> left alone and the caller retries.

I missed that. The entire second block under the zone lock is in fact a nop if
the zone is not implicitly open anymore. true is returned and null_zone_write()
or null_zone_mgmt() retries.

That was hard to follow. The bool return is odd given the name of the function,
null_close_imp_open_zone(), as true seems to imply the zone was implicitly
closed. So to clarify, I suggest you return BLK_STS_AGAIN to force a retry,
BLK_STS_ZONE_OPEN_RESOURCE for the error case, and 0 (success) if the zone was
really closed.

The use of this function in null_zone_mgmt() is also odd as the retry should be
potentially needed only for null_open_zone(). So only that function should
handle the retry.

Overall, the fix is OK, but the code is now really hard to follow. Ideally, we
should have the retry handled inside null_check_zone_resources(). That function
is always called with the target zone lock and the resource lock held. So we can
drop these locks in there and retake them.

Another very simple solution not messing the code so much is to actually lock
the zone we want to implicitely close in null_close_imp_open_zone() but with a
trlock() instead of the regular lock: if trylock fails, we simply return
BLK_STS_ZONE_OPEN_RESOURCE to signal that too many things are being attempted at
the same time and that there are not enough zone resources. That is inline with
what a real drive could do (the specs do not dictate that all operations should
succeed if waiting could lead to an implicitly close succeeding, a drive is free
to faill command immediately for lack of zone resources when it hits such
condition). This I think, together with a good comment, would be the less
invasive solution here.

-- 
Damien Le Moal
Western Digital Research
