Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835390;
	b=R/EE+xj+vBffya/xPIIUeC5EzHFcNrBwY2IIz2DhoXMY2Ayay++6TORpKFJjXumP+VpZ
	 RVCj4OcRnP/ay+mwap2+JkTDPmIxuio+hMCu5C3VID+qqig1iDx9U0T+CNlAhMuIb7l+1
	 mXFfTaeNljvnYiV70T3TrU6ULtlOHrIEg6RbN2riuWNDGJPg2y3My48ZvR2NAL/t5kj8M
	 96CJDSlkAaeLf73nW5ZxYtDX1FRpGvcPijqvQyJjJPyCEbahXa7HezG8X5l5TmtMjkL/Y
	 Ll8Yc/M8foYN7+fO6uFgcyx76yXHht3Bp68rjPFsRojqg93IiA3QmeCdbBhNjHtWU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835390;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=PP39r4Jsk5frhU5HqFDC64X35PYOcNsFBaxKFVfw8RQ=;
	b=5EJdfFFM3sUn7c+RZ+XCXkgvaMGI1os8RPsm6VSPfcUUzpG2ETWKThtZFvPwdEyPUMLc
	 CIOA+lXD+ZeBH8FpuGfCJGfpExa5XjUKt0y9Btc5x7nHLqGCpMD+4nP1HyWsh18NQPipG
	 j+TRd3/08MBqlOO6NVowcoxpWX/6T3bPAYCePWlqsteSZ3ct8vGa9ljRh6TB3eO91g9bn
	 McRuAXIIepSDZXx9HBr8M/fCuHHbZxVHpK7E7Q6XWjxCOO4domDztLLlO+fB7o95fzHsU
	 HVe/MwQDer51a/4jQmNWQZimA4tqG1alMpzJgIbrhhjRlMg8KTuXKlBYJ7dDJKvDN+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OpgMuuOB;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A797B606A682;
	Mon, 21 Dec 2026 06:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A797B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OpgMuuOB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=PP39r4Jsk5frhU5HqFDC64X35PYOcNsFBaxKFVfw8RQ=; b=OpgMuuOBJ6zTYIz/VD9TOMiuGa
	rmlMNUdhTInSLFkLD/R3y11F/R0thpnTVSWuaBRqfvWORf5y+IBU2Mtlp4zMAG6F5+BVYhLmoEjrm
	6PmoehIMMjWctd837sBkHb6wKYK7BpWQYmgtWDVuMnuhKt/rwiFXWuUUc/ql+LKp7IGku9UfJkUxO
	YVpkvoMsXv9a9PnEvoE/U+cpYR9T14dVMSTeTcgQC1mndJEnm8AY3EjUfI7RY1oZvrjAYYAm/0eQz
	fAvFfy8OMAnDkMwxw579ecQylFqRoWH5RKF51AGfI2sVWgWKDP5cf/4WNe9Af/pvGssjTIEa2q2aQ
	OuQIpcIA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfX6z-00000007I6S-08PX;
	Mon, 21 Dec 2026 06:43:09 +0000
Date: Sun, 20 Dec 2026 22:43:09 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, Damien Le Moal <dlemoal@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] block: call blk_zone_write_plug_bio_endio() before
 bio_endio()
Message-ID: <ayjKfc2T7hsHqEgK@infradead.org>
References: <20261221023009.393071-1-mc@raidlab.org>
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
In-Reply-To: <20261221023009.393071-1-mc@raidlab.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 21, 2026 at 02:30:09AM +0000, Miroslav Cimerman wrote:
> A failed zone write aborts the plugged bios and sets
> BLK_ZONE_WPLUG_NEED_WP_UPDATE only when its bio ends, in
> blk_zone_write_plug_bio_endio(). A situation can happen in which a bio
> with raised remaining count fails, and until its end, the next plugged
> bios are sent to the device, even though the zone's write pointer is no
> longer known.

Can you explain why this needs to be fixed?  The device will fail these
spurious I/Os, which might delay error recovery (or usually the lack of
and just file system shutdown), but which otherwise should not be
harmful.

> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -990,8 +990,11 @@ static void blk_complete_request(struct request *req)
>  		if (blk_req_bio_is_zone_append(req, bio))
>  			blk_zone_append_update_request_bio(req, bio);
>  
> -		if (!is_flush)
> +		if (!is_flush) {
> +			if (bio_zone_write_plugging(bio))
> +				blk_zone_write_plug_bio_endio(bio);
>  			bio_endio(bio);
> +		}
>  		bio = next;
>  	} while (bio);
>  
> @@ -1089,6 +1092,16 @@ bool blk_update_request(struct request *req, blk_status_t error,
>  		if (!bio->bi_iter.bi_size) {
>  			if (blk_req_bio_is_zone_append(req, bio))
>  				blk_zone_append_update_request_bio(req, bio);
> +			/*
> +			 * bio_endio() does nothing until the remaining count of
> +			 * the bio drops to zero. Handle the end of a zone write
> +			 * now, before the request unplugs the next bio. In a
> +			 * flush sequence, do it after the whole sequence is
> +			 * complete, unless the data write failed.
> +			 */
> +			if (bio_zone_write_plugging(bio) &&
> +			    (!is_flush || bio->bi_status != BLK_STS_OK))

bio->bi_status is not fafe to access here.  But I think you want to
check the passed in error anyway.

> +				blk_zone_write_plug_bio_endio(bio);
>  			if (!is_flush)
>  				bio_endio(bio);

This whole code block is duplicated between blk_complete_request and
blk_update_request except for the extra status check.  Maybe factor
it into a (inline) helper as a prep patch?

Also the Sashiko comments on the bi_opf manipulation and non-atomic
bi_flags update is kinda real.  Not sure how to best deal with that,
maybe by splitting blk_zone_write_plug_bio_endio into a per-I/O
one called even with __bi_remaining elevated, and a separate one
only from bio_endio when __bi_remaining has been decremented in
bio_endio.

Or we go back to check why this is worth fixing.
