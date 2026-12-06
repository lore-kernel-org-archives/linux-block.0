Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544370;
	b=wWZbW4g10CGFnkEy12g9mTnE/BBD7KkEW3bEXVvhCuAwdciTAeTd/NeGaCILqIVv6t+L
	 ZP2/ieMSZiIHgZlM+x9UcKAmLEJpBmP+FHYTECPohJ9Fwh4x15wDUssbYEW+vGXWzXv6B
	 nEE26K22ix365FEkRbS8Scckiv3qwHawIfYuNeDL6nXRZsUdT9XxyjNcgCnqiCqKY0Edt
	 zIdH+nxNYx1Ov+rsgtVEj10nw7WWbgiFq2MUnxIQKpoUFHk+jOhbS+w/8Z7KyXHaiaI5H
	 IMKKMvwcOBWiNWAhGIKv2R4j3wRNE19/6rvLGauH8/7Hg88e3reXSED7CmOaOzfPYow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544370;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2UZabus5rDALPQMDaoZo32pbv2/R9NLDzOLmmNwz3GA=;
	b=E5njQma0goWcfnOYGnVtOb28UMLLgJSEcTIo3HcC8tBA2dw+AWXfCtRaPm2VhpTZOh3I
	 eWHS9mLPBi0YL/FOBHLuyk9piRk9/ccYMBZiYqXlTbopA3ZsBOjeSUZjjp+9MM8Ml0b8g
	 B0ildcMmDty7A5QrBxZv68LIrisJAe8V8Us0DJYnatAfmuDlUoh87ugE7Itgv45TmPLXd
	 7vx8PkLDXha5+O5ZChRQBD9nx05vHjpkge0+xk3xCc6ctu8BFrjgLxJLCaB0vHzqXQR+l
	 tTvxS9255F3l4n2nDjE862xh85ryKEnB0dmmtuas+L9jRPa/ZpPcauvIiGyTtZfxmAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=aVR12gpk;
	arc=none smtp.remote-ip=95.215.58.101
Received: from mta1.migadu.com (out-101.mta1.migadu.com [95.215.58.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38607606A31F
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 08:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38607606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=aVR12gpk
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9B6Pq20KFJmo2IdRwCPxus0fU+rWq35ZVXw0dmjQGrw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796544367; v=1; x=1797149167;
 b=aVR12gpkobkdyigJwc2hawjROgtLaVn0RiOwMrneAyaLjzznjY8Y6X3yfTYLaoiOI+N/W1iG
 zM/WHs806EbWrydRMmXXnZ7z6wHvj/ed1cYUIJBV5fGIVwYz72MqrRBiyf8/OXXGHvUCQYjmcew
 G4rXEck+QU98KX6wIh4dUnbJTkWDkZ/f39/j39nxvcMSmdfnE36yRdmtYvepGi+j9n3vVbu3zqx
 7w29GunbjPv87QX4QIq4C/hk1tZgW6X+/z8emotP324Mt3gWkQY1dZePO3+pxOKExIOr4w5aSNc
 V2kXSHYaRUuKKeUh2lPB4cZgqeAp2xlV4jDgGGncNrAgg==
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6ac6de811f4d1e94;
	Sun, 06 Dec 2026 08:06:07 +0000
X-Mizu-Trace-ID: 6ac6de811f4d1e94
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 16:05:58 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Barry Song <baohua@kernel.org>, Minchan Kim <minchan@kernel.org>,
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
Message-ID: <axUXZhHSrWy9BF2i@wyuan.org>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
 <20261206052927.2499698-1-senozhatsky@chromium.org>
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
In-Reply-To: <20261206052927.2499698-1-senozhatsky@chromium.org>

On Sun, Dec 06, 2026 at 02:29:06PM +0900, Sergey Senozhatsky wrote:
> When several processes free swapped out memory at the same time, e.g.  on
> munmap() or exit, all CPUs update pages_stored, compr_data_size,
> same_pages, huge_pages, huge_pages_since and notify_free stats, so the
> cachelines bounce a lot [1].  Keep the six counters per CPU instead, as
> s64 + u64_stats_sync updated with preemption disabled.
> 
> munmap() test:
>                   before     after
>   4 x 256 MiB     18.69 ms   14.12 ms   (-24%)
>   8 x 128 MiB     14.82 ms   10.09 ms   (-32%)
> 
> Link: https://patch.msgid.link/20261123054746.2579253-3-senozhatsky@chromium.org
> Link: https://lore.kernel.org/20261017031542.3504947-1-hongfengchen@xiaomi.com [1]
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Co-developed-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---

Just a drive-by nit: SubmittingPatches asks to move Hongfeng's
Co-developed-by line right above his Signed-off-by.

https://docs.kernel.org/process/submitting-patches.html#when-to-use-acked-by-cc-and-co-developed-by

Thanks.

>  drivers/block/zram/zram_drv.c | 116 ++++++++++++++++++++++++++--------
>  drivers/block/zram/zram_drv.h |  27 ++++++--
>  2 files changed, 110 insertions(+), 33 deletions(-)
