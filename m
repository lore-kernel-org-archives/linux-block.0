Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918142;
	b=ufX9LIH9eHBJZ8mEXcTr7S8kxP5sw3kwXb/SIqYvA4NjsenWuGb3Q9oZecSOgCVIBzJj
	 aBhlSgdIRXAOYOruS5kfRe0RCJQhio6TkAL1dPFCWpD3zaOK8hZYsxDNUEnEhNS5cdEj4
	 uADrldWd9rH7Y/qiaPeBocEAR/SiNy4USU8iInh1ktwj58gDnAgbq/BE6LtDTsyqymA3/
	 pyOpUuU6AI15w6EdBoH7TK9Ty19wwIKBs0czuksUM2g609vlY2WjypGAu6IAjjZnX1d1E
	 CqU9Bru97k8zKw4xuFDQ7MM2mEUY5LXDZVy+Qiza4fiCmJ3h+HzNYhlc0BlgAJn6k4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=Wy/6yVoJ9s1vWlfgyB7KRR3i8NR958I8Qlt/Ov/mWPI=;
	b=bWQ6jQubf1sfQuve6Q7ZuRUSnhjNJixXb/mVn8MQJ5ak3Y2rLlmd2sxyO+Q0Bk0nHlXU
	 Ka34oKTHwOMyJoWMuUoLmvM6QW8pvFSZk86d7i4Dk6g3TZfvbm9VywL/is+v2I5ciwZt7
	 0VqV/UI6WbQVLFz111XXZmLeaBPVUNMrd4flsaafnUBEVcf9ltBha0tGn9GrqEgf57BIo
	 2WwG2jV4Ia0GA3O8LOcLb/6pSe8DsD3194uW5v0gxwBoPrXHjvP6bekNFSWa0dUV6gAN8
	 aZVFIk8pqAgbPt005trpRoChytVfXSqT3xB6iB/NK0GLbSnRsrZ9wT5B5eq3l8JZ/Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkCicoCc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64A0606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkCicoCc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D451F00936;
	Thu, 10 Dec 2026 15:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918142;
	bh=Wy/6yVoJ9s1vWlfgyB7KRR3i8NR958I8Qlt/Ov/mWPI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=TkCicoCcxkmG02UMxwelWt3CKLCztBrkrtssDwK4Ko3+lCel8lGkhVeoanYvEii6B
	 S1WPYO7KCimHVKKeETPXVz+aOX3dbW5C2OTQ0J2ZBctshFRyDYmXGlJ/bYOmwI7i2u
	 5lxUCl7IodZp8bpyWCwGnFzwQPrxZNgAtJeURrEXpqa99uaWKdXf+XZya5Ft8/5C26
	 OC2XOHsZYfbnYi7bCz+IqcGL0pPffb9HnyjopKtnXc7H31QQ7gJjconGq1pObG3U4l
	 W4BAy6KgJTvCN/dtY6RJcWiojoI7jsuZ4THWlr9uEKaCFodD19qOVFMt7J7YQUPpW3
	 KixdEOyn1v/Zg==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
Subject: Re: [PATCH] null_blk: use xarray instead of radix tree for the
 memory backing
In-Reply-To: <45a4b5bf-a655-462e-a418-169904a50380@kernel.dk>
References: <20261210-null_blk-xarray-v1-1-5fe7f743b43c@kernel.org>
 <45a4b5bf-a655-462e-a418-169904a50380@kernel.dk>
Date: Thu, 10 Dec 2026 16:55:34 +0100
Message-ID: <87se05p1u1.fsf@t14s.mail-host-address-is-not-set>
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

Jens Axboe <axboe@kernel.dk> writes:

> On 12/10/26 4:59 AM, Andreas Hindborg wrote:
>> A memory backed null_blk device keeps its pages in two radix trees, one
>> for the data and one for the write cache. The radix tree API is only
>> kept for code that has not been converted to the xarray yet. Convert
>> null_blk to the xarray.
>> 
>> nullb->lock serializes all access to the two arrays. But the xarray does
>> not allow using another lock in place of its own. The xa_lock must be held
>> while an array is modified [1]. So storing and erasing a page takes the
>> xa_lock, nested inside nullb->lock. Looking up a page with xa_load() only
>> takes the RCU read lock.
>> 
>> There is no xarray equivalent of radix_tree_preload(). Instead, use the
>> xarray reservation API. Reserve the index of a new page with xa_reserve(),
>> before taking nullb->lock, so that storing the page with nullb->lock held
>> does not have to allocate memory. The store only allocates if a page was
>> erased from the index in the meantime. If that allocation fails, drop
>> nullb->lock, reserve the index again and retry.
>> 
>> An array that only holds a reserved entry is not empty for xa_empty(), and
>> as a writer holds a reservation while it waits for nullb->lock, xa_empty()
>> will return false during this time. Therefore, use xa_find() to check that
>> no page is left in the cache after a flush.
>> 
>> Use xa_extract() in place of radix_tree_gang_lookup() to collect the
>> pages to flush, and xa_for_each() followed by xa_destroy() to free the
>> pages of a device.
>
> Please check the 7.5 block branch.

What a coincidence. I should have checked the list again, I just did not
imagine someone randomly doing this work just when I decided to clear
that todo item.

Nice that it is done!

Best regards,
Andreas Hindborg


