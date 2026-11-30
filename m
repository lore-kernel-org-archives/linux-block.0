Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036236;
	b=LI/+XoJ7ZlnWs2oj5FEZNjK/lM2QdTlEQYxFCHyqRO0SraUPYd1X1ZwhpCM1a2vysVFd
	 Ge3KocNqx51keJ5kYHdcdP3/W6eMV2dDyKtxLrZH+HyRTAdBwHAJcw3dO3QCsJCzBu83y
	 A7x3x0yey+0V+y7w6+dsufGM5IcndWESpBOaDTypIKiTx9OWxnD6S+bVmi0VHrIqlrkDD
	 v53N4x07/N0xj2vPdBjPh0ebCWjPFVsStBtDcujI6sdHbCjTUrPemxFRNevSyxI9Ss+LJ
	 npLDBmKxxeZ9Kz7fU669jh58wfQ5aPhSMoXuTsQGSuDvs1KNA3rt8QeLTDRog8o2KcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036236;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GNEdx8Hh/4jTJiSYxBN5oyPbOlpD33GJW+usAUyt3Jg=;
	b=qrALrc4XXzGUkh+xP5V0zRNY1OWj0Dc7pvYIj6Cgf1GSapr0SOpblayo8M5MqSzKSAqC
	 b/nHkoLV80K606VPrOZT/qJ9IyqrfALrT5/LMx/c1whUbpIq8lT4MlZjHcylY38O72Nyq
	 vqY8eCl8zCdPdF0Jo5FUSJ7SSNKFKd8DkPVwUgnSWHoNdvSV+xVQAL012+vgyyLZ9l7W6
	 tgghiSz6f9rm5/CpPmgT0xEPURk6IH5ru4McwwXNZBaBHrxf1XRB86kabwj0yb5BmtKKx
	 L2IiZYkhh6nAeMvvGmMX5VU16W3M0gI8OeicjG6tanFdQhpT3iwN8ijxNVmBSv/4U5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLyBmKL7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11257606A32C;
	Mon, 30 Nov 2026 10:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLyBmKL7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BA8B1F00939;
	Mon, 30 Nov 2026 10:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036235;
	bh=GNEdx8Hh/4jTJiSYxBN5oyPbOlpD33GJW+usAUyt3Jg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HLyBmKL7ahk6JRUDptFuhIxphlMBDcIBee/+DqA6wgHNE1BkxG4mKc7DkmjOZCAuM
	 PeMZlx2uKoHCV/JUAvt2y2kMIT3w4h1i8dHAIXjsB7R27r7kO1RaXnm2iQNeDEwV0u
	 k7DyarbFM6OVaJQKFLkg5TcAnTJT1ZPekpXEEIyF200wvsXDaWTzXjpfHISjxVuRBT
	 cuDbPAWVwE+NFcLwsug5nqVSDZUcAYrQ+roALZIeWnU1VjY88rQl0HQhBp2DYrnaG6
	 4z69wc/EjCdh0s1/50kQT6/ygRoayVZdxuHoRI7BucKwntdUTP7FJWRENG/gXQsJOv
	 Cw9Lh70URZKAQ==
Message-ID: <69909d41-2221-41ef-9f49-915cd69f654b@kernel.org>
Date: Mon, 30 Nov 2026 11:57:07 +0100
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
Subject: Re: [PATCH] iov_iter: Fix direct I/O across compatible device pgmaps
To: Naman Jain <namjain@linux.microsoft.com>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Oscar Salvador <osalvador@suse.de>, Logan Gunthorpe
 <logang@deltatee.com>, Leon Romanovsky <leon@kernel.org>,
 Keith Busch <kbusch@kernel.org>, linux-block@vger.kernel.org,
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261126053433.88531-1-namjain@linux.microsoft.com>
 <5cc60faa-002c-4c96-97e3-46d3002718c9@kernel.org>
 <74edd490-26bd-41a4-81ee-cd18b9f28154@linux.microsoft.com>
 <06ea7db8-51d1-49e0-8592-300d084ea5fd@kernel.org>
 <20488a10-37a1-44a6-986d-e92dca87dd01@linux.microsoft.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20488a10-37a1-44a6-986d-e92dca87dd01@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 05:44, Naman Jain wrote:
> 
> 
> On 11/29/2026 4:02 PM, David Hildenbrand (Arm) wrote:
>> On 11/27/26 05:05, Naman Jain wrote:
>>>
>>>
>>>
>>> IIUC, you want me to change this comment to kernel doc, something like this.
>>>
>>> /**
>>>    * zone_device_pages_compatible() - Check if pages can share a bio
>>>    * @a: First page
>>>    * @b: Second page
>>>    *
>>>    * Check if two pages from potentially different zone device pgmaps can
>>>    * coexist as separate bvec entries in the same bio.
>>>    *
>>>    * The block DMA iterator (blk_dma_map_iter_start()) caches the P2PDMA
>>>    * mapping state from the first segment and applies it to all subsequent
>>>    * segments, so P2PDMA pages from different pgmaps must not be mixed in
>>>    * the same bio.
>>>    *
>>>    * Other zone device types (FS_DAX, GENERIC) use the same dma_map_phys()
>>>    * path as normal RAM.  PRIVATE and COHERENT pages never appear in bios.
>>>    *
>>>    * Return: %true if the pages can coexist as separate bvec entries in the
>>>    * same bio, otherwise %false.
>>>    */
>>>
>>> I can do that in next version. Thanks.
>>
>>
>> Yeah, can we rename the function while moving it? in bio.h the "bio" context was
>> quite clear. In memremap.h it's a bit weird.
>>
>> If this is all about bios, I'd squeeze that into the filename and make it
>> clearer for *what* they are compatible.
>>
> 
> zone_device_pages_bio_compatible() is an alternative. Please let me know
> if this looks good.

Yeah, something like that is clearer.

-- 
Cheers,

David
