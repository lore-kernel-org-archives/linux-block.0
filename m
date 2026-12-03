Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284959;
	b=vUWorlh3EHTF1BNzAIHDLTm9KwD4Gj8wZTlE4fiH1p2mt10c3abbXyBIfmJ4RHxv97on
	 C/DgDa+6czkrUmTqXbT5mWzchJkAw/NPCr68brYNy7r6sEUeScnViCWkRDaOhnBdqgOY1
	 bsx36Svx1Yspp76gAYKVWSBOXuU7/nKfcxzmCL2fc/V5l6pWCnXtBkcstc9snp+AP9DGT
	 vUaKivLG9q1CH9U/ZWlSv1LPbAdPNb9CxXEKEHCsbGjdGhDBiUO+X/0gv222g27Nx78iC
	 BHRwDyIgM3I98+55Rbj0nM9bvF0DczVUhbHqP8+BGRcOH37XX1wLAwtdaV1I0ChbrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284959;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=x9nx0ctApSUjlaZw/w+0QzU1rU7dop97W/BVJQoAw98=;
	b=VOSOnqRDSUgOHjYrsx4fPnDrTtl83PcRjyvMwb5AYLapv7YOn+9THn8t8NCLLsMRttk+
	 2tQltQt8rCjBh+i+Ki1UVxNyruAX/vtjB9Q+5egTqrNSoLrOt2t0pmpkobtjZ3Dm1muug
	 h5L1zNfZsUNz2MsfQ8RzvwbedqTVYf2Idcuv2TisM97vpvcDSOZOnD2TfJEawM5VCSteW
	 eVRkJTjAbYsAE6ke7IAc6cBteIjTT5s6kTE7jLn2yqEHBcra0qDcJ3CjyZjfnRfOYoUBT
	 Mmft0O19VjpAEWT1PwliPwnyXC+qH/5OBtkItn9YOs6+NeCiCyi9SPrxaLSWyqdhKfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JcacNCTK;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FF3606A33B
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 08:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0FF3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JcacNCTK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=x9nx0ctApSUjlaZw/w+0QzU1rU7dop97W/BVJQoAw98=; b=JcacNCTK0YpcjXjDIrqy+93mHd
	HPncjlpf1E7uNw3ug/7E1Y+eJSBFhwT52NaPk1tc6rWDpPtRONpGy9KTKGEWrOVZVl0pwZskqz5Dd
	vjmVjzzDOrvFQh0jHDfIvZ5GbL4Kunwt+8+fTW2H65SHQmjWas4Pnj1xEjkD5JgfvQ7GkJlwhaN72
	0DpQnE7rRCpLYZZW4a5a1gXcFZPmAsB8p8Sn8W+dDW14RbJTFjADTTFGkvA7SjgB3LzDIGD2B08j/
	95x6nC363Dmbrp+0VrY+46wz/36JZHfrNPY12DFCDgtENjuMeJIHWhO5BAxnuG+KYN8GLC2F+NcUV
	GTUrqpKQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1m2-0000000DnUX-1OlG;
	Thu, 03 Dec 2026 08:02:38 +0000
Date: Thu, 3 Dec 2026 00:02:38 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Bart Van Assche <bvanassche@acm.org>, Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>
Subject: Re: [PATCH 30/52] blk-zoned: Annotate struct blk_zone_wplug members
 with __guarded_by()
Message-ID: <axEiHl9dNVQ9dSgZ@infradead.org>
References: <cover.1796261587.git.bvanassche@acm.org>
 <e000f48dd1e486d8a5d1176087cf7c8780c550ba.1796261587.git.bvanassche@acm.org>
 <3a07bc8f-5eae-4253-b2a4-7edece984b8d@kernel.org>
 <axEgsH04RsiJ16Mu@infradead.org>
 <2cac1074-5f09-4b77-8b15-fae01f5d3004@kernel.org>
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
In-Reply-To: <2cac1074-5f09-4b77-8b15-fae01f5d3004@kernel.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Thu, Dec 03, 2026 at 05:00:19PM +0900, Damien Le Moal wrote:
> the annotation should reflect that the lock must *not* be held instead of saying
> "maybe". So we need a "__must_not_hold()" or similar.

__must_not_hold exists.

