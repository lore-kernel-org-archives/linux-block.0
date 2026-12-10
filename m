Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936796;
	b=b0ujR9qYYaEF1IurM7XtFjVbP/NQ3e9+HGdbxbCwu4Ajy5Jhd0FSjAMYVUXMeiP+8SE2
	 CcMMGixzEexNJIaF88hMToG0Vy8oymg3/gSxXdLUvQXzljJUk51i6ge2kF+Chw8Yqm51r
	 z4mwptPSaERBLfp6gnF1i+eGBqnrdNJA0R2TKNxPDwk+BMo5WlppDxAZsZZ4Ni+7z3Iaz
	 5Bbqn/JylgVsMPUbRgS+L0dhuelYupGzGo2mzBbNEJYfAwrxIKdE0OViBGP3hPFcNx9Or
	 vJ4Fb6aTAhu5h/BnPBw3I8XrNPK3W9MppGayLP116X8hblFvD76od+ruKaTpv8KG/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pATIoDxVdZ+NxwKcbUn6XdJZzPNqTkmYIX0MpCePGuU=;
	b=y9wFC6t3zZy9rDbxsEzWcdksc1fl0vIV+1nJn5QRTvuw4ycYb9jQXnAgzWmT5NMADpGA
	 G4+F5samffLM9wWOZNz0pJyw6+v0zgyjGwEL2syryGZBtlE0AakeMgAL/rJqIAZTp11uu
	 dWCxZIeYXemUbqKVNVj2J8O2PuRZKbkHUpP+CbZvrkwbKm38xJHjYypS/SDVqoBalZTls
	 1Sg5Bt8BrHoHEpEUaKDvFeryHifQMA8oxyCRwx3krfjX/6LSdmQhmh9J8VHcP3nUdQUBD
	 ZyUcPuO4Oe2e70WXO3uK35b4lIv/ZVE/dJL9BaZY5DnScsV+8CrcS2Yfej8sAhfkmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BVNWJSPK;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A286606A6A9
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 21:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A286606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BVNWJSPK
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-18818daa3e7so830220c88.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 13:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796936786; x=1797541586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pATIoDxVdZ+NxwKcbUn6XdJZzPNqTkmYIX0MpCePGuU=;
        b=BVNWJSPKvEsFe+A2TUpVZf/Jt5lwZSvhDdrhrf+2KivJTEoH8/KKWYXE43+zMIkid7
         DZxRWBRGXXaBeZXp/kqp74a7P5EVubLdQ3UPjZn35zt37STnBmiWOmAJQkFcdvdBLUtu
         chy2qvsQ4GcDZokYSSEl4bUuvi9R+dq8z6xK8M1zDA1EV7PzV2TSx2aKiDTAog86AZqq
         ngEMnDQBHQBeIqXIgTzMTrvIn/TVusTSCem5yX5YvW8hOVKgiuiu3I8823TSymY0AeB+
         OH9jHIb1aDkW7908SAlvymJPKX4LQjz5bfsy35wffn03fA+7jHIoM4LGxXQDy7xfCBYp
         kGNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936786; x=1797541586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pATIoDxVdZ+NxwKcbUn6XdJZzPNqTkmYIX0MpCePGuU=;
        b=yr17bt4dz9tOjmVXKFGdcFac+7YgK2cLB8bSkItJh+fbOHXySeqqQzeMSfLHR04ErS
         ug3kIwh0f4ddJDG/JSXkA7xDkczyPevFopYx/aXA1Pe/Fg16abavSCCNrbvdRxMfRgCe
         O6O1bcN460QTk62PebTeOgY93oQOWRb86y5jAcgbQFDZMeEvtAroLS5pJ9KLy6Ldp/Og
         v2CS0YbhgCKuqJwwbpgLHqHF/pHbMD0wufbVeMxxXpuWVzeeohYryc1Rh8KK5CT5tDKG
         QC+0CAVAG0zI8v9MHo+VpYqaGULjMC+CONccmPqizsMYDUyRtAwGEIa6e1DJ2wQG3DvZ
         nbOw==
X-Forwarded-Encrypted: i=1; AL+hErHQMXR6aR+pY48JvuerD4vVVo+rnTy5LP5ZE10gSRCUMo0elDxypTTv03VEMFWgraZbVLA3/1Pszs0/MA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/QNTUseUgm3aVgV56jR7bEKXKG0QB6VHv5vTZdcMY2Px3jQv7j
	+juyOvd6Lb1TLokGScoS9JgDcVRs6rDLjQdxsxBy/NYhM5k5JxDgh4+nyUe63qs/6/Y=
X-Gm-Gg: AZFdTZdaD0QwLwdLQZA+h5s+f4DZYDfEnTd/1Dk+YQjCgMlLQv20dAXRBC26Ya0Un4y
	bNcSNP+mmDqQ0FHWMKdRKP38tXnafaPfjOCFViyJ7eWKAhZR4Bpug5uX52kx6zdiXJpIBWKFToU
	4hj2hs2oKsi7HaYV45EmehzTAbH20D63ZTnVhdYXSXZF/Otx9QcrXxdFnwcByPMwG7uSZVE5IHZ
	3JpiDejSKU1ul6wQjq2MVDe5WqYk6lYaTJArD4u12bKyj8iX2MKMo3YQy8C4cQwCxFE3UbM3B4l
	a/8uUwequr8VUD+CDSvNwyY8z42M6ASb5GbzrJ9jyvrDeDbFtmycqYOTIPDKn9/Ac4W4ryULN3D
	wJ81tVLC5Rqh5nls66LE/D8KNvKzbyfc4QkheNzlJ7RGvrF9mjaYJ2mmM6UkQNRvDq06/DxajfV
	/AIm/BlI9LMv924PCT2cOhwxdnF7SNWTAGcBT/Oveqjc1xd0YTZBTIYRGpfdsouhaTHtjUrSaSw
	8sF7036jfM+ylqkrL5zwmqbzTtkStZSzayl4nKutpmQbYWCyHdw604HwOFFPwnPQ90yN66NayF9
	G+eu4C5BAPqpbljWyxHFqZ0CTyPxQ6TOY1YQJlVa9/pMOaNtPBoMeYS4AN8xtjBOuGcwM2DV1Tb
	YXyVUc7awn0k4+Lm/IAlblTxAPKS1g3pcyPm/jxGgk6fggfyk
X-Received: by 2002:a05:701a:ccd6:20b0:1b5:337a:6456 with SMTP id a92af1059eb24-1b61665d38fmr81849c88.5.1796936786092;
        Thu, 10 Dec 2026 13:06:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6169e723fsm146243c88.15.2026.12.10.13.06.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:06:25 -0800 (PST)
Message-ID: <ad568a9f-e6f6-46d0-a82e-4e048642232b@kernel.dk>
Date: Thu, 10 Dec 2026 14:06:25 -0700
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
Subject: Re: [PATCH] null_blk: allocate backing memory with kmalloc()
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, linux-block@vger.kernel.org
References: <20261210-null_blk-kmalloc-v1-1-36f7927f6522@kernel.org>
 <87bj6sq3ou.fsf@t14s.mail-host-address-is-not-set>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <87bj6sq3ou.fsf@t14s.mail-host-address-is-not-set>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:30 PM, Andreas Hindborg wrote:
> Andreas Hindborg <a.hindborg@kernel.org> writes:
> 
>> A memory backed null_blk device stores its data in pages that it
>> allocates directly from the page allocator with alloc_pages(). It also
>> stores the index of each page in the private field of struct page.
>>
>> Drivers should not work on raw pages [1]. struct page is going to lose
>> its reference count and other fields, and code that needs metadata for
>> a page frame will have to use a proper memory descriptor.
>>
>> null_blk does not need a page. It needs a PAGE_SIZE buffer to copy data
>> to and from. Allocate the buffer with kmalloc() and store the index in
>> struct nullb_page.
>>
>> The buffer is always mapped, so access it directly with memcpy() instead
>> of using kmap_local_page(), memcpy_to_page() and memcpy_from_page().
>> memcpy_to_page() also flushed the data cache for the page. That is not
>> needed, as the buffer is never mapped to user space.
>>
>> The memory still comes from low memory, as alloc_pages() was called
>> without __GFP_HIGHMEM. It is still not zeroed either. The bitmap in
>> struct nullb_page tracks which sectors hold data, and sectors without
>> data are read as zeroes.
>>
>> Link: https://lore.kernel.org/r/410e230b-a0b7-4439-9a47-95e556e9d2d7@kernel.org [1]
>> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> 
> If you are OK with moving to kmalloc'd buffers for the backing store, I
> will send a new version of this patch. It needs slight rework after
> the xarray conversion.

Just send it out and we'll take a look.

-- 
Jens Axboe

