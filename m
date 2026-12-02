Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196832;
	b=s75Eyaea7V87SG25mGtG0tlKK2+VaIcSCgfk0X6pkpum1qL7GTngOzlx5ckdbSfleoJL
	 YV1UVK5XO9K05UvKy85thXFFqnb93AJJ6f012/MVpcItskBzczYqY25OeHD9sKPxoq95X
	 BEYYoO8+/2+rlya9xQES/hBS+w7dAtK0GEaVmRTBhJzZM+BWIwd0AHKAHyyNCqkUle0e9
	 49F6muUMat5JWkX5W+Hlb0t2UZ+xTjmqNsLPfr0hHnpkFTrVCcKFvbntphYMyV5h1Jj03
	 SaJXcU3zHtDDvhHMtxHgScgct2NN3/OP7fgb7q4O3GBwVWcAVw/O4DPWX6Ya3BiJ9NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196832;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=A6gaJPXhDzORx/bXn+Cb0oK8EfwnSqA8l5UXQgaL1So=;
	b=R/BDvtsb/yh0M9QX5uEXF/Nbz64Tw0Mcz2LMUl4U0AzvoSfhxkW77NPwZ3yV53M+8JND
	 ma5RIu8dAOuF3Xzm7NgDWRRoB5JOuu/XUnOfHWjXIB5mt0KQ+j6pzibuBbgrezKtyW9sV
	 D+m1W42yyjLZnOkLvyS70ExvTDEZQRR4ApzedVY8InmIvl128BYeiWu0grtqSMah2TBrc
	 PCcXm5XZ7/6IkZEL1RrADKAicjjgr/2CUXPnTCwfwVempMPVgNgs8LKtvwgL9gtlephBC
	 OdgCMajaRzDHOQ/ikM0qLsL1C2/3hfwlu59Q9ytKVcH9MPz6FO6R5K+v7TA/V4zm0NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IL8xGBGD;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EAF606A31A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 07:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IL8xGBGD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=A6gaJPXhDzORx/bXn+Cb0oK8EfwnSqA8l5UXQgaL1So=; b=IL8xGBGDYVkFeJzuEKtY0fw/3N
	peWURMyNN0yj4SJ6f2ZTd9mxib0+tSIgOlLK0mckEdpRucKVwgk0wH5DGY3DsBvtuMWj7UNgpQ+d2
	NmSrlgFvO3xFB+9lwrGMmIeNgvqe2Bad7DewqNf6tBPwZGojhAUXJcXZwfXh5c7oWv9mffwtrQwxK
	lLWLBsvuJOUODvZvwIFL6vTeghn9mncln3BdtEPqaYYMg43LFcr3soZYUfU0ZuX2p6bTEaPWHJJ9k
	dvkHAk1j5l1k7yJp4jSfz/XuTGmQcQjVEtTOwpBkh4DKpG8JQzfaDGIDe0RnSdxOl3aHiUBfhVmeX
	Vl6YSwaw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeqc-0000000AWzS-31SE;
	Wed, 02 Dec 2026 07:33:50 +0000
Date: Tue, 1 Dec 2026 23:33:50 -0800
From: Christoph Hellwig <hch@infradead.org>
To: shao.mingyin@zte.com.cn
Cc: axboe@kernel.dk, linux-block@vger.kernel.org, willy@infradead.org,
	hare@suse.de, linux-mm@kvack.org
Subject: Re: [PATCH] block: avoid folio locking for anonymous direct read
 buffers
Message-ID: <aw_J3hvC3ImD65nJ@infradead.org>
References: <20261129204840905CnF5IJ-8V7Ee0ZNoXFVtm@zte.com.cn>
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
In-Reply-To: <20261129204840905CnF5IJ-8V7Ee0ZNoXFVtm@zte.com.cn>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Adding linux-mm for more expertise on mm locking rules.

On Sun, Nov 29, 2026 at 08:48:40PM +0800, shao.mingyin@zte.com.cn wrote:
> BIO preparation and re-dirtying before unpin can lock each
> destination folio. Preparing a 128 KiB read into 4 KiB anonymous
> pages can take 32 lock/unlock pairs even when the buffer is dirty.
> 
> Set PG_dirty directly for referenced anonymous folios outside swap
> cache, where folio_mark_dirty() reduces to setting the same bit.
> Keep the locked helper for other folios. Reclaim checks for DMA
> pins before allocating swap and again before writeback. If swap-cache
> insertion races with the test, swap's dirty callback also sets
> PG_dirty. The unlocked path can leave the PG_reclaim hint set.
> 
> On a WD Blue SN580, 128 KiB QD32 io_uring reads into ordinary
> anonymous buffers reduced median issuing-thread CPU time from
> 12.73 to 10.86 us per I/O across five boot pairs. Throughput rose
> 2.2%. Registered buffers bypass per-I/O dirtying and their
> throughput moved by 0.03%.
> 
> OpenAI reported this optimization opportunity and helped implement it.
> 
> Link: https://lore.kernel.org/linux-block/20250124225104.326613-1-willy@infradead.org/
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> The read-only NVMe test alternated ordinary and registered buffers.
> QEMU checked anonymous data after swap-out and reload and shared
> ext4/tmpfs mappings after fsync and eviction. The specific race with
> swap-cache insertion remains untested.
> 
>  block/bio.c | 26 ++++++++++++++++----------
>  1 file changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/block/bio.c b/block/bio.c
> index b0fcc69de653..e90169ca97f5 100644
> --- a/block/bio.c
> +++ b/block/bio.c
> @@ -1187,6 +1187,18 @@ bool bio_add_vmalloc(struct bio *bio, void *vaddr, unsigned int len)
>  }
>  EXPORT_SYMBOL_GPL(bio_add_vmalloc);
>  
> +static inline void bio_mark_folio_dirty(struct folio *folio)
> +{
> +	/* Anonymous folios outside swap cache have no writeback mapping. */
> +	if (folio_test_anon(folio) && !folio_test_swapcache(folio)) {
> +		if (!folio_test_dirty(folio))
> +			folio_set_dirty(folio);
> +		return;
> +	}
> +
> +	folio_mark_dirty_lock(folio);
> +}

If this ends up being ok, it should be in mm code, and havea very
detailed comment explaoining the use cases and why the checks are safe.

> +
>  void __bio_release_pages(struct bio *bio, bool mark_dirty)
>  {
>  	struct folio_iter fi;
> @@ -1194,11 +1206,8 @@ void __bio_release_pages(struct bio *bio, bool mark_dirty)
>  	bio_for_each_folio_all(fi, bio) {
>  		size_t nr_pages;
>  
> -		if (mark_dirty) {
> -			folio_lock(fi.folio);
> -			folio_mark_dirty(fi.folio);
> -			folio_unlock(fi.folio);
> -		}
> +		if (mark_dirty)
> +			bio_mark_folio_dirty(fi.folio);
>  		nr_pages = (fi.offset + fi.length - 1) / PAGE_SIZE -
>  			   fi.offset / PAGE_SIZE + 1;
>  		unpin_user_folio(fi.folio, nr_pages);
> @@ -1708,11 +1717,8 @@ void bio_set_pages_dirty(struct bio *bio)
>  {
>  	struct folio_iter fi;
>  
> -	bio_for_each_folio_all(fi, bio) {
> -		folio_lock(fi.folio);
> -		folio_mark_dirty(fi.folio);
> -		folio_unlock(fi.folio);
> -	}
> +	bio_for_each_folio_all(fi, bio)
> +		bio_mark_folio_dirty(fi.folio);
>  }
>  
>  /*
> 
> base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
> -- 
> 2.27.0
> 
---end quoted text---
