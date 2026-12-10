Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934621;
	b=rCwy0jro7tw42Xwt1TgVbz1a7iucytAZNziHTyQlyhFpU7zWs8FHkcNheH25q60QHibF
	 EGQx6Wldy53d0ANam+rEkueil/87Ej7DvnuX1xdIFbk3aSrpwxmeqYOJCgIQQSg2mjs6g
	 a59+fJE3fTrh48SqkZ1tegJeQU0nUqagk5C+olBdrh1m1Og8zk4t5L7pM2LxlG5nuhTv7
	 ALTL3QoDY2DjNp2I259XlKk+wOXsjL/llkVvgHf3TMr6HOIM5yMHf0ceNwgBhYdzEK2IE
	 GzNUdY4w9orsVJlhiMd8W5fg9ue9Di9hivsLPJlCMSj2QyF6UNIumK9x5m2runRrW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=zKFJQ5toNCMW1SbzBMpDUDK/ybvsXoQoVb2qJFh0MoM=;
	b=O3TT88timdwJj5Jsx8IcnAbj52nrE8sjMKkcfrQK/VgkrsEJShZrfVNsVrwWqhzIO+gG
	 P9dWBqiofl0ZLRKjWx8JTLkero0GjNapJt4eAdwIDZDlu9FNpUSNEkwqJHABxrcL5nMpb
	 KL3xXubxQfG8E0IkvyYw4YDo1r3JanHZ7cXSayxgo7u2qBY+QzIwtISx7aK1rmZKZn7JM
	 caGIbT8q67Vsw2j8+cZlw1QNYBRRMOlJjbhcKXBVLWlTRhbHM9GCz6omyOomRP/71VtZU
	 XLzsxdLB6TwvspO8gpSaiksxn6XicukIFqx1N+nr2Ak4c/l3Xa1y1KySazqMGqFm8wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zm458Gr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B713B606A330
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 20:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zm458Gr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51E01F00936;
	Thu, 10 Dec 2026 20:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934621;
	bh=zKFJQ5toNCMW1SbzBMpDUDK/ybvsXoQoVb2qJFh0MoM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Zm458Gr7+jgPcweDXO6fl2maB2tG5jH8FF3BRt1Q2xnV4pdBBvuYoYYnq2qVvpM0Z
	 yMwJkCq54S6s4Q97K6+0ScCMYKiyAT40OOglUTf6XwTLzMm9exl69+jlPYNJ5WSQOA
	 1Iq6LSGun9pTesIToRIN+2xbzePV4E521LJkre/WYsV5a+oOht/qUHYzM+Mpz/F6Ni
	 ijGVPhm4CrO1wx4ye/sE1hC9BPn7mMTooBc0hYjm82TttFTRSQOge0+pvCdFUHOevM
	 oQmCP2pIdkejE4/0GJnKOJS8V2D+DXf4pL/nez230SkVF7fp0lKdySmgiHgKyclCu3
	 muansNzETXvGQ==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, linux-block@vger.kernel.org
Subject: Re: [PATCH] null_blk: allocate backing memory with kmalloc()
In-Reply-To: <20261210-null_blk-kmalloc-v1-1-36f7927f6522@kernel.org>
References: <20261210-null_blk-kmalloc-v1-1-36f7927f6522@kernel.org>
Date: Thu, 10 Dec 2026 21:30:09 +0100
Message-ID: <87bj6sq3ou.fsf@t14s.mail-host-address-is-not-set>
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

Andreas Hindborg <a.hindborg@kernel.org> writes:

> A memory backed null_blk device stores its data in pages that it
> allocates directly from the page allocator with alloc_pages(). It also
> stores the index of each page in the private field of struct page.
>
> Drivers should not work on raw pages [1]. struct page is going to lose
> its reference count and other fields, and code that needs metadata for
> a page frame will have to use a proper memory descriptor.
>
> null_blk does not need a page. It needs a PAGE_SIZE buffer to copy data
> to and from. Allocate the buffer with kmalloc() and store the index in
> struct nullb_page.
>
> The buffer is always mapped, so access it directly with memcpy() instead
> of using kmap_local_page(), memcpy_to_page() and memcpy_from_page().
> memcpy_to_page() also flushed the data cache for the page. That is not
> needed, as the buffer is never mapped to user space.
>
> The memory still comes from low memory, as alloc_pages() was called
> without __GFP_HIGHMEM. It is still not zeroed either. The bitmap in
> struct nullb_page tracks which sectors hold data, and sectors without
> data are read as zeroes.
>
> Link: https://lore.kernel.org/r/410e230b-a0b7-4439-9a47-95e556e9d2d7@kernel.org [1]
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

If you are OK with moving to kmalloc'd buffers for the backing store, I
will send a new version of this patch. It needs slight rework after
the xarray conversion.

Best regards,
Andreas Hindborg

