Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958468;
	b=TdGnos2Ahc2NIfPW8ujZpre2AyV40bDpJ6Q8r2jdwn59pEwMUSC3nruk9UdgW+vZvzGA
	 rblsq2l+gTW6Lg/iB5AoMPbPxFenlpFzF38z0IVwopR9sJr5KdhAQ7kVy+Kxlr8XnpFLv
	 X4FumjLOzcC3/w+71xdKbXmIZRkeXfEEvmq868uaTOmegrDByDeBBA0OkvvHuFXwZyhhp
	 IJFwk2uRFhJhz3X+5Rp8XFGhDxvbaO6OC4perq1nMxuoR5QPRGmRlp8WT3LeEJjM+mfMi
	 2qaGGs0Uq/vUCWOmR8wn2QCtLMQW8/qWXtxUzfEvnfxXgfMs5WAFl+sbpO8EQtLxrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958468;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sCeEOitqBZXEnO7U/DcXOhmJK3VS79jCQTfViVjaHVc=;
	b=CdDlO+qSkx7TIJ1gdx/YBPoKZ43oN5E2tgOzlOzW1HYWDrrq8p3PUTkTVgTU01nsW93b
	 7GgsLxmPNIGUO3C6IByDkBQ2Paf3FatSZdqPAWWuT7h/wGn9kB3Tj0bSDizs0eHSP0nRv
	 xkxeWhCTXM/8iMFRrh3RRVlzgzqRai2DDpdQ0wPHsrv/tkAe3p2TgnsF0ie7bPjSjIhmr
	 FHgIzDS0WtGXIHMDX43RamYCN2pt4o6DM5/sYiaguGSNGPgbXxeSb5qRTdgMfyCP++6Hv
	 p9L7MSmNHUEeLCYVZLuiCqbturgKcpmGern9uPfeIhjtlXX+R0cloI5lC/M32yfIhDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZEW8Hyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C508C606A31A;
	Tue, 22 Dec 2026 16:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZEW8Hyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064311F000D9;
	Tue, 22 Dec 2026 16:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958468;
	bh=sCeEOitqBZXEnO7U/DcXOhmJK3VS79jCQTfViVjaHVc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VZEW8Hynyd6WRXN2DW3lNw04q+sG6W68uhE6U3dRMQz9IulCHG9L/PV22gSGA2/aM
	 n8c54KkdL8BG04prf8UYaxYtnn1nPQHWPyrytdfJmPVp/gqJYFI8e+hm1xNqALhmM/
	 wsmbGQWEAUfmRc/Gdiy8Cm/kSaKM9G6dm8o2no8+ALC6C3WcygHZJx/jBnrVmmhneh
	 AeoPvxuPU9d+8bXIsoqaVIK0dHvxTfPNCS+tsPBc/J4QHmxgufp7aYfXKF7PFFQ5T8
	 sHJ2YSxXiV+OWJWKqwc+BcN6HKyFSiYn32vDDz3G/2+nzpdOi+Rp+7gaUwKonnXCLW
	 DnrDEO8f38RQQ==
Date: Tue, 22 Dec 2026 09:54:26 -0700
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@meta.com>, linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org, axboe@kernel.dk, mkp@kernel.org,
	anuj20.g@samsung.com, cachen@purestorage.com, joshi.k@samsung.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 01/11] block: stop integrity walks at the end of the
 payload
Message-ID: <ayqrQnce6m6l4jVl@kbusch-mbp>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-2-kbusch@meta.com>
 <20261222071215.GA8115@lst.de>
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
In-Reply-To: <20261222071215.GA8115@lst.de>

On Tue, Dec 22, 2026 at 08:12:15AM +0100, Christoph Hellwig wrote:
> On Thu, Dec 17, 2026 at 08:24:03AM -0800, Keith Busch wrote:
> > From: Keith Busch <kbusch@kernel.org>
> > 
> > Passthrough attaches the integrity payload to the first bio only, but
> > counting the integrity segments and mapping them for DMA walk the whole
> > bio chain and dereference a NULL payload on a second bio. User space can
> > build such a request with a vectored command whose buffers have
> > different page maps, like system memory followed by p2pmem, since bio
> > extraction stops at the pgmap change. Stop the walks at the first bio
> > without a payload.
> 
> This feels like it is going the wrong way.  Either we need to limit
> the passthrough code to a single bio for I/O with metadata, or the
> passthrough code needs to ensure the metadata is properly attached to
> all bios.  Otherwise we'll have to deal with special cases like this
> everywhere.

I'm kind of okay with the first suggestion. Multi-bio passthrough with
metadata clearly never worked before, so making this a limitation now
won't break anyone. I'd still prefer to offer greater flexibility if we
can reasonably accommodate it, though. Oh, and the segment counting
function gets deleted entirely later on in this series (this was just
for stable), so that's one less special case.

I don't think we can reasonably attach passthrough metadata to multiple
bios for a couple reasons: many nvme devices can do SGL data, but
support only single segment metadata. We don't merge segments across
bios, so splitting will make it impossible for them to use. But also,
knowing how to split the metadata into different bios isn't necessarily
straightforward for passthrough commands because the operations can be
opaque to the driver stack, so it's not necessarily following a well
known interval format like a read or write operation.
