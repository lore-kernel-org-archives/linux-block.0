Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918290;
	b=hlm75LHLY8bLhCArJ/Iklbe6KXw2kwGBe+aJDY/ojd3VMea5vy97E7GRsmfUa3C5cihp
	 3Wl4G99NumEUohEp9Q7Hwd9s+TNwkBEUxOu/sbnaF2/jW1NjDMm2CW5/Vc/PwsFYfWicD
	 Mmo1Nzl+D8WDeFu5jmh6vIzpq95BhisGQroe90/hcJa2QsaX97929g49n7wOHDaFCg7d3
	 FfMksl6UXFMCTeXM9Hkne59H4RNMeonOVemRpL8vspRN2EBrJ9vtSAnC7kSeX1MGTdK4x
	 E8G14+kbtEBnQsVZlYe99VZxqOnoRYQ2R2aZPry0E9Kgl+y1D8HshVm46SuCDyIwagQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cMp/+Gw0TExfJAEsEdwCvbm8sA5PFIk+b5Z1DeoF0Fk=;
	b=TVr1hViDvleZRVBQ6fZoBm1kglnd0Mr5FmTq7bu4FCYbSrDsPSTluGtUYubsj6qP/Iih
	 i/UMVWAyRBRXWX9RhVlHmyjm6VGOuMtStFkZQ/07PlJMjWqytVvXZn6/qFJLLv7B0dvk0
	 CDofyVHX7lJL2HCXGK63eD3fA/BJAWFd+se192JeK1psDTil4m1btd3/4kTGMnHYMLtqq
	 CRskPDER2cGP93fSz94WyqCzqXn3Fyi0AOSJdVEJEBIT85WwIqSRwYUNg74paICjqu7Va
	 CcqFgqkXyfQuYOruwxxx5hX+tPJEtOHkVOVIfDJ23LuW1/kaIZtyc1+qQuGZfcTRmWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kqSZ18eP;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D6A606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kqSZ18eP
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so3441053eec.1
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796918289; x=1797523089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMp/+Gw0TExfJAEsEdwCvbm8sA5PFIk+b5Z1DeoF0Fk=;
        b=kqSZ18eP8QxIM6jVESqiakObf7P3ubwU724wGfOljM7tdoJZwa8WMdxhuKuHI9E72B
         dfkiPDg5iOK3rFthV5zr1Q2u1qlb9gyjdHkUOLKye5D+8vdiSyxURMLHgtsQXL3LdFsp
         yrYWpmS1N0pIl/nLnqPmRwiB36iqNfaHpHscvQLTl0rQ8zriYUPfEy9IB9Qv6F2QAZ9e
         68t/R+q/BM1fFFjGlVua/6RHU3ulK0bvHPtFJAAraeK60lZOZIiVgJHEkYeMfv7TmCff
         +umuzRZ6QcrkB28wPpEJZ03QVRd7HzGCuepX85DgFZ9KwBYDh80cW3vgpTNp+oT7jZ0T
         6rLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918289; x=1797523089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMp/+Gw0TExfJAEsEdwCvbm8sA5PFIk+b5Z1DeoF0Fk=;
        b=kLeXSPy4LEzxz3r79GY94ENcY13guU5F3fBOzK/Qm5+1KcKm2nyH48adOxCWuZa3WD
         d2L/8ffXF1PZIle4Is7EQrMMJHZTHSmDsB0hdZd3d5kbypwFHRSa9Yyrm+wGEdEwMCTz
         GfBaXZe/TS0h3O8o6BqYHU3U9gKCOJbDnNC1aZFx//AMgDYhHujGGtBJHzwjjeRu6lfs
         XaWK65KDicxF+Zt3OOka9a1pVLV9yJhJrYso7v4oFP/v36ysFfIhdCp9vL/6+rnun+x2
         436hk6VY5yLHUFfIinDMNub+TliGzLcdrFTceWMFaXBOngSZ4j7Fgzc5gOYgVsq3kC6U
         TAJg==
X-Gm-Message-State: AB4q+uGAQ9j9uLib1UoBC+nvqG31o+qwZmf6GFH0YbFP/1vQA9Mbs/Dx
	1p3fCsC1uOFRpLUbHDvICpYFAyfqxfx/EwDBrMACWoN6Til6BE7+2O7vT1Hzu0FKD9t4dHCXPpf
	HNBLEcUs=
X-Gm-Gg: AZFdTZcy7gZjzXSEgIUj63zgvJnpa7EZEJ/VcdxfP/Uifm71vCGQRuvob/PSLyGdhQO
	H2/1nTqxol4S0RMDOjsFnb6kU3RLYXIPnPPrgPjO1pAYoRC69MDeYchIisFUj1PGgoA4LJC1FIX
	ZjHxKQFfcFvEEaeC6zAIoRRLH5beOc/Vx1SB8NcPkl6UaXl1tqZN0KtKNX0Xvhq+llMKZg5RP+3
	U6IEHOXWZHQMMMTnyD/OiLz1caoGhYkzAoQIF7xn7myeUxy2J4l+p6MEvDZJ6XHlUVCmQlqKs0G
	HBfrN7vRKh/QbIF6eRGautNsIcVtksLk/Mn3HXXTHAwWEsjBmJBVkuBe84QvDxQ0rQGuOq40qLX
	K2foX8iC6lFSm07uv8HaadS9X4cs56HqLqoZ5l52GvF4OaA2jK60WsohB9Aa2mf93FjL1qA63Lt
	CWamzlRaKSxPeM6BhC0o49qKBo8YiFMn7An1l/sMtUBJxanYFdGY3SqcVJ/S1/GdJfG44T0q+MF
	8lEKPUsHQWpFmU6jNBm5SlVAj6SdRDSET20VN8UjuAWN5ahLlElj8MCDQxfml1VOYFA/N8oqVKW
	IXGIIykIxcjZxSJrZKcdkX5DTeHHwEWARcfNRvRCeBNIl//yIGNEhu2pXlILHMr0KZeTry0fqnS
	1ML7s4GSeWfDC7I4BCfCB88NOO5YW1IlZ/XlZThToSYHsC2NC
X-Received: by 2002:a05:693c:6395:20b0:384:7b4c:8564 with SMTP id 5a478bee46e88-389bc3c355fmr6384702eec.41.1796918288485;
        Thu, 10 Dec 2026 07:58:08 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm24087318eec.22.2026.12.10.07.58.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:58:08 -0800 (PST)
Message-ID: <37800d5f-e3ef-4128-b2b7-2bcd4d79328f@kernel.dk>
Date: Thu, 10 Dec 2026 08:58:07 -0700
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
Subject: Re: [PATCH] null_blk: use xarray instead of radix tree for the memory
 backing
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: linux-block@vger.kernel.org
References: <20261210-null_blk-xarray-v1-1-5fe7f743b43c@kernel.org>
 <45a4b5bf-a655-462e-a418-169904a50380@kernel.dk>
 <87se05p1u1.fsf@t14s.mail-host-address-is-not-set>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <87se05p1u1.fsf@t14s.mail-host-address-is-not-set>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 8:55 AM, Andreas Hindborg wrote:
> Jens Axboe <axboe@kernel.dk> writes:
> 
>> On 12/10/26 4:59 AM, Andreas Hindborg wrote:
>>> A memory backed null_blk device keeps its pages in two radix trees, one
>>> for the data and one for the write cache. The radix tree API is only
>>> kept for code that has not been converted to the xarray yet. Convert
>>> null_blk to the xarray.
>>>
>>> nullb->lock serializes all access to the two arrays. But the xarray does
>>> not allow using another lock in place of its own. The xa_lock must be held
>>> while an array is modified [1]. So storing and erasing a page takes the
>>> xa_lock, nested inside nullb->lock. Looking up a page with xa_load() only
>>> takes the RCU read lock.
>>>
>>> There is no xarray equivalent of radix_tree_preload(). Instead, use the
>>> xarray reservation API. Reserve the index of a new page with xa_reserve(),
>>> before taking nullb->lock, so that storing the page with nullb->lock held
>>> does not have to allocate memory. The store only allocates if a page was
>>> erased from the index in the meantime. If that allocation fails, drop
>>> nullb->lock, reserve the index again and retry.
>>>
>>> An array that only holds a reserved entry is not empty for xa_empty(), and
>>> as a writer holds a reservation while it waits for nullb->lock, xa_empty()
>>> will return false during this time. Therefore, use xa_find() to check that
>>> no page is left in the cache after a flush.
>>>
>>> Use xa_extract() in place of radix_tree_gang_lookup() to collect the
>>> pages to flush, and xa_for_each() followed by xa_destroy() to free the
>>> pages of a device.
>>
>> Please check the 7.5 block branch.
> 
> What a coincidence. I should have checked the list again, I just did not
> imagine someone randomly doing this work just when I decided to clear
> that todo item.
> 
> Nice that it is done!

In general, do patches against for-7.5/block when they are clearly for
the next release. I saw a couple this morning, but didn't check
which ones apply and which ones don't and which ones aren't even
relevant against that tree. Would be great if you could do that.

-- 
Jens Axboe

