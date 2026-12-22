Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973702;
	b=lLcfzaHAieTOyOJM4/Ck4X+nBTRkNdpyqs9MLfPNXH9q3MG7TAw8sqewoMWHCCxYDT2q
	 jJ0+9brjVNi7wNyX+WiPiC6f3rMGrh15fQPXj6JgT7QTTSzWprXxJ9PLnDz7EemcHPc8/
	 JrUsLBrc31nc9gbI2Tddi85ROZs3H9U5IWL/F4gZAOHzgAdKj8VM+g3mfWlcB55ks331K
	 ZTjPRMu3KRb+wpxFheirqLMReSYfHWQ8TT72mbhPvO1PG/vX0Hj6ge8i1PF1mybK4XoW4
	 DgmuY2ZVuWTa/Vkeg3boxwrZmEY0xP9ojE2rshL3oyLxLVb851tzNmixraoSRjeDSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973702;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ThGnskci69MvUoSAUEnbRcDsXkdFU8rItOBtOTBbi8M=;
	b=AN+oCmLMiIAXXfe5sM+zJNmnGbvSKQUEdG/Vo5PXwVKEkIlJW3JbzvUwHuiBGYpWVKow
	 lYvrIpwON2GE9sE2PZwuzIhFffyBOIDs9PLqpC0piiT7NQMH9OoANXZ7OoT6N0dtLlyab
	 katv/zw53jJD8bBsRtXJGpihhDdHdUea88J/PU9dVf/b4EK4Hv/BgEC2ZkDXEpLSxmMWC
	 Ow/69//Z0cFpLkSV82alMxye1PxroX9a3v9awBZHa1aG+FhJPGgsoZJfE3oXJqaxLtrcd
	 e9DXBY2Dj7REeyNqC1ou6MbO+Yo1LYJLpGCElY7v2hGrXJqI3IyLNDKU5oS9ETEQlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7K8p5hL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70893606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 21:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7K8p5hL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB821F000D9;
	Tue, 22 Dec 2026 21:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973702;
	bh=ThGnskci69MvUoSAUEnbRcDsXkdFU8rItOBtOTBbi8M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l7K8p5hLnMf/ZDiz/JY178omlf15hORDEoAm04zWZAH2+JlJJ3XKvtGiIvCmBvYJ6
	 /zeyGArqRMevqlhSTdvcVrxwvU1Lurfgg1BkibiLzlRnBPgcXX3Ev4uNQCFr01n1u3
	 0YoyK83k6YDuj+jG639XiYzN/O++tPxHcxPLDqvLw1aYyGst56ew0OFnc3eOr1y/JQ
	 A4KvkU88Re+XZGZnQvGyhSO/UvIJpE6nfhkeJnnuXZRg4Y4tOLSYIXltS5pTHaLoiD
	 apEoxjtS2wMsTnDJzrzV+6z0w3ZiFEP1FDTiiC3Lnr5by4oFhyFvy+mYmEVzU4f8eX
	 0K4mwKT/pnJRQ==
Date: Tue, 22 Dec 2026 14:08:20 -0700
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@meta.com>, linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org, axboe@kernel.dk, mkp@kernel.org,
	anuj20.g@samsung.com, cachen@purestorage.com, joshi.k@samsung.com
Subject: Re: [PATCH v2 07/11] block: don't bounce user integrity that can be
 split
Message-ID: <ayrmxFfgFX7NKyyB@kbusch-mbp>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-8-kbusch@meta.com>
 <20261222071922.GF8115@lst.de>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222071922.GF8115@lst.de>

On Tue, Dec 22, 2026 at 08:19:22AM +0100, Christoph Hellwig wrote:
> On Thu, Dec 17, 2026 at 08:24:09AM -0800, Keith Busch wrote:
> > From: Keith Busch <kbusch@kernel.org>
> > 
> > User integrity spanning more than max_integrity_segments is copied into
> > a single bounce buffer. Bio splitting now handles that limit, so map the
> > user pages directly, unless the request is passthrough or a metadata
> > element straddles a vector boundary.
> 
> I really do like proper limits handling.  But I suspect bounce buffering
> might actually be useful for a lot of workloads that have a larger number
> of super tiny segments.  This might be worth benchmarking and having a
> tunable for the override that the user could override from a sensible
> default.

The only interfaces accepting userspace metadata buffers take a single
address + len, so it's virtually contiguous. It would need a split only
from crossing enough page boundaries to exceed the segment limit. A page
worth of metadata is usually a large IO already for most common formats,
so bouncing to allow an even larger one seems unlikely to be a win.
Bouncing might be better if the meta buffer starts near the end of a
page, but that costs just one extra split that I doubt is worth a
tunable to avoid.
