Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919418;
	b=pW3U0HfJKXAPXVeRfLs1npx5TU8bIUFn45QllkYdSxni+wbs3FMUkSbFO5YyFrrDfJlp
	 TM4pdqDNkIZ4t/KzsNtV7A1WwPWGD3iV4RHjvVldb0UQ02h6yxgdXGc50lSsyDlBf2OLV
	 j9WRIWjtVgs5UxBGS+/2bTYeSnrKYmZdm64wJPY0fHVwRATKCgCS5/fNfpKwEc2P3zO7P
	 TPBtFELyTobvNM1p6F5d7K4NXjx0pVt/x5GU2rskxTHlRkq2UwUgmP8jD/bKj9P6be4DY
	 dEf++7LsYjut7N/mCofR2CYBCIkc8TWX/ozV7VcJnOTG3L07HjPbQaxOVcmIOE1UDmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=hYHXKu9T89Aev4Scexwh4c0QqVgTPaeT9dwvhyu+cMQ=;
	b=a8ZyAu4WCIjOmLWTaHeAsbpGEzoN2nBbUHildU/iCUhnYXM0KoD1ONxgJiWkslqe6DYx
	 QIRLfFniJR32scVwGDdyJagGk8NTwSCUmZWqQyNbp3itUO/5M95ozORImgpIe2wXYcIAn
	 gdeWd9/3OZ7DBAdjNk34KtrFGXxdMq/JBHyKw1AzXhHjDp67yVrAwKqscdrVu43Cso35v
	 2djL1MQJs6ExjZv+oA9mibToIkdOcMUrFA+ZsNI3qTJgF32ws9Vj1WYuiMn131vxNNHDk
	 ux338dwd3xda9M+LuMD5gSx+mcUv8SpQWTR+ue+XNSkd6NuCa0R9y8dcFnwvCd9olXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUos5qsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78363606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 16:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUos5qsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F78E1F0092B;
	Thu, 10 Dec 2026 16:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919418;
	bh=hYHXKu9T89Aev4Scexwh4c0QqVgTPaeT9dwvhyu+cMQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oUos5qsbbblOyU4yMaw6mnDXX9jv39GfgzMomNKSleJCqsT5h/0Xl3dZPLNXRMtpm
	 L5e9XB/Jcu483A778urLxEP95aBtqQBnNNFI6898y8r4VGM8BiE3VLZvarVkf5cvgt
	 NclD/uuqLUKIscV7BeyyhKGtoieM3n4o1KJnXMZjiZLMuMALjAqo3vr+pftRfFPDls
	 c9vtttQC2r6SqcasWLoRwG0coZwlC/ZQ+MMtfs+TcDoylNHAR0Oql4vrJXbNTs6KPh
	 wEYrwoabR+dsXUQzA5PfLzOoCjQetwyC+Y1DvLirtu+G1vI7PGY++LVWHc195RHvRY
	 a2JlDqsSSM9sg==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
Subject: Re: [PATCH] null_blk: use xarray instead of radix tree for the
 memory backing
In-Reply-To: <37800d5f-e3ef-4128-b2b7-2bcd4d79328f@kernel.dk>
References: <20261210-null_blk-xarray-v1-1-5fe7f743b43c@kernel.org>
 <45a4b5bf-a655-462e-a418-169904a50380@kernel.dk>
 <87se05p1u1.fsf@t14s.mail-host-address-is-not-set>
 <GjZLf-XrFmitgfWMg0Aahb4gpj4F_G0QOFPU5ksCLE_RLC6pjnEvS6Yi-EYipdP9_EkvYGU7jxBS5TaUbTfyOw==@protonmail.internalid>
 <37800d5f-e3ef-4128-b2b7-2bcd4d79328f@kernel.dk>
Date: Thu, 10 Dec 2026 17:16:49 +0100
Message-ID: <87pkv9p0um.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Jens Axboe" <axboe@kernel.dk> writes:

> On 12/10/26 8:55 AM, Andreas Hindborg wrote:
>> Jens Axboe <axboe@kernel.dk> writes:
>>
>>> On 12/10/26 4:59 AM, Andreas Hindborg wrote:
>>>> A memory backed null_blk device keeps its pages in two radix trees, one
>>>> for the data and one for the write cache. The radix tree API is only
>>>> kept for code that has not been converted to the xarray yet. Convert
>>>> null_blk to the xarray.
>>>>
>>>> nullb->lock serializes all access to the two arrays. But the xarray does
>>>> not allow using another lock in place of its own. The xa_lock must be held
>>>> while an array is modified [1]. So storing and erasing a page takes the
>>>> xa_lock, nested inside nullb->lock. Looking up a page with xa_load() only
>>>> takes the RCU read lock.
>>>>
>>>> There is no xarray equivalent of radix_tree_preload(). Instead, use the
>>>> xarray reservation API. Reserve the index of a new page with xa_reserve(),
>>>> before taking nullb->lock, so that storing the page with nullb->lock held
>>>> does not have to allocate memory. The store only allocates if a page was
>>>> erased from the index in the meantime. If that allocation fails, drop
>>>> nullb->lock, reserve the index again and retry.
>>>>
>>>> An array that only holds a reserved entry is not empty for xa_empty(), and
>>>> as a writer holds a reservation while it waits for nullb->lock, xa_empty()
>>>> will return false during this time. Therefore, use xa_find() to check that
>>>> no page is left in the cache after a flush.
>>>>
>>>> Use xa_extract() in place of radix_tree_gang_lookup() to collect the
>>>> pages to flush, and xa_for_each() followed by xa_destroy() to free the
>>>> pages of a device.
>>>
>>> Please check the 7.5 block branch.
>>
>> What a coincidence. I should have checked the list again, I just did not
>> imagine someone randomly doing this work just when I decided to clear
>> that todo item.
>>
>> Nice that it is done!
>
> In general, do patches against for-7.5/block when they are clearly for
> the next release. I saw a couple this morning, but didn't check
> which ones apply and which ones don't and which ones aren't even
> relevant against that tree. Would be great if you could do that.

I'll check if they are still relevant and rebase if required.

Best regards,
Andreas Hindborg



