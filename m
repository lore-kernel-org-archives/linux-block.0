Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493707;
	b=ypp9MkEPLICaE/cyWhFcBvxcbxwEFVFWwjaj4jXQzaNZs78uNrWkgKMQ8KyWJADruHhA
	 ThYwhJdaXY5JnSHfQrfTA2iCDGyEsAVa1UzflisHE4UMWhG3FcEZB0bI6GypNNts3mNdZ
	 DealEjHQp5Ji5aToVlQ0zOdefBTXTfMN1K5qqYNRf57hFCLzn8LVNosTXCmq1eCFSwXxM
	 RAXsKUE2AgJXeLiMvrV+8x26KETIak1oyWxPZdNYfoHgY6L0/U9Jt330ontwU14i38d4k
	 XIagNA/sBCRM168zB08C8P58feNqPiS2I0KfEjfZU+xgFCWKGeKMMBREL2H6HomylJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
	b=zxjIj2s4c/KUYgjxD8GBkDA/GxujtVUypUPXruS42tvX8juWEyQbehlHzIEXU+pqOS2m
	 eZggknkLdnS0laveoms0lqt6pDlPx8TFF8hkXXPYoWCH4ODJV9z8I5vMQtv08QKAuXdLU
	 KdANYQsT95OxM/N5WORAJ+4zXREdp+cSfxPebjyPyYhEvvEkzezsa66diFBv57fJnjdYp
	 I6SDZWK3AYA/E2mvdzyisv7VshwZuTuldI1pOKB0dl33hNWOjoeBgfR0AZzL+m1xV5RHW
	 Jmh19nAf9tFiyKwr+N7ngfVmgfbV1RaK+U/fpjaelbYklNwYsAElZ0OiqT3/AfskX5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bnL245dk;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D92A606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 07:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D92A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bnL245dk
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so1225871eec.1
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 23:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493706; x=1798098506; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
        b=bnL245dkBThHB8QwE/dtDnL6STcV8TF5pVXX2xn8COF/1/3O1nt1bOekJVovxRoESY
         93lSQJFakh9bewy9iydwnIYkJ06t3XbdO3tDmsVEEpJY/kA3JqrFFnuF3BfXua2JKkSg
         KFR0hjcraF/cO1fLrGZq13tJGGtdkhVQhPHyg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493706; x=1798098506;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
        b=iUz12xCtfN5TB6h5mbURuKsbkRtyF5DhjK58SP2V1Uxe7Sayv9kpXjv/u9ra4mv9xA
         NXVu3eLTDc1MYXK90Hu5RjSlaeYhDKe03M41clMkLizkD75Cxr+mPZ0yqvU262Ig5icx
         Ol8ImW+Z0GzdsnMLN1or0jKlWL5UUD0rV6rVp/dObH80LQxopVG2evxkmVC8IcI31wFL
         OVqk8W8FjL8xECPKFjXDGnzHryykJ1CqFriHLE9DScNGiwVahnyO09cRndC6RWanYdU/
         E1TPSLZTgL+BiXqg4HjzvYmMjl5mG9h1t4nqDcAss0KkmD7gXicJ1mlynvECBg9WyNLO
         djyQ==
X-Forwarded-Encrypted: i=1; AL+hErHpi8YD6p8/3CI5x+KzyzT276Yiwlsu/h8kz0x/ky9V7YGIXudMiOT3S1GSnsKdZEWYfsCZJLy3ycH3jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoIiH+y7i14HSZ4uRoIBF1uoDX3gyPwGd2sYhhpD5pf0qUKVay
	9mO726dVcz67IurfG3qhzMSmFkeOJAsF9QLeEt+yXgzMy1HeTU77WHttoYn0aWshiQ==
X-Gm-Gg: AZFdTZcvJdcdB5ULYT2sF0Q/acFTGKiaYjyvcqtCue9rtOMcUs+9vMFntQRYs0trzFH
	A8UaZtkEusDKby3Bi4FwVegWHOykmOv/rHaCg21cz1CvjVU+RxEqlVKurApHlR3Og830qkBxxdj
	MGQjYg9Ekxaij7UVB0sf14QNu4d0pknB6lfE1G8WI6KDUQzDll6vBxWA6DtwX0cqhRZzoaiOsmv
	xiV0BhDdSaMcX2hKUanfWOGu4UBc984GAWPjJXpMkvB1GPYUR54QlsK9SVwnJvl7Vg9CZf4E1EZ
	+DPFdry/PUjP1sNIZcfDAHsDrAoioGpSSGGo0VIk1qRZQXC3elIprhI7ZNT0iDyZqfHDVrF5dgJ
	uEgI1CiYts2H8qcQVzyikrxlSD24JJb3K8jZJtm6zegcH6wUNXIMCfY0dBPvC2gmPQ50PuRiNuM
	JZJQ2fZUxkYpsJCYGnSwV9bdthqTDMBWqnnK/LBNVP2AKQeCeZbfd3bZj0a8zN+974Ai+3nXnfh
	0RpC+PTtEkn7ttPnyU26guERfjAsCcOm2kvfTRRr9pwBjdSfaPaJdPngMw6z3uncNo3i+NAI5+y
	8nQ+jv2Kvqu5jyypYwKNODk40+GVXxR3phAOwqzn9Hr0DrJVw2dOC8FVoAkaOC1f8VMDyHuEsNm
	auOrXnSEfJt+gxJE=
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a7262b5bbmr1301107eec.27.1797493706239;
        Wed, 16 Dec 2026 23:48:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:d977:9565:d36c:70d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm20439807eec.9.2026.12.16.23.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:48:25 -0800 (PST)
Date: Thu, 17 Dec 2026 16:48:21 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
	Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, Keith Busch <kbusch@kernel.org>, 
	Mike Snitzer <snitzer@kernel.org>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] zram: set dma alignment to page size without partial I/O
Message-ID: <ayOSEt-0B8iGFxPX@google.com>
References: <20261216135548.226368-1-zwwe1f@gmail.com>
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
In-Reply-To: <20261216135548.226368-1-zwwe1f@gmail.com>

On (26/12/16 21:55), Chung-Wei Lan wrote:
> With 4K pages, zram has no partial I/O: it reads and writes each
> bio_vec as a whole page. A write stores all of bv_page, and a read
> fills all of it, whatever bv_offset and bv_len are. The queue limits
> don't say so. The DMA alignment is the default of 511, so direct I/O
> from a buffer that starts 512 bytes into a page passes the block layer
> checks and reaches zram as bio_vecs that start or end inside a page.
> The write then succeeds and stores the wrong data, and the read
> changes memory before and after the buffer.
> 
> Set the DMA alignment to the page size when there is no partial I/O,
> so that the block layer rejects such buffers.
> 
> Fixes: bf8d08532bc1 ("iomap: add support for dma aligned direct-io")
> Fixes: b1a000d3b8ec ("block: relax direct io memory alignment")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
