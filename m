Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934620;
	b=VhJ9uY1tDQz8mhEfGf7p93cEACEgFSQ2PyuuPFpPuv+52bSDYXrhDnBF26v28BfwZJks
	 Ng5ZonB4KGzG5g253v0J0dxzV3bpPhjkyQtM7X3Zh54iD523tA98+/uMSB0QxWaZxRQIY
	 dRLq+qdB04Upc5++NaWa628gU7nob2C5nyWrLe9/yvRfq85i9SW66DKav9MQJoqv11t4v
	 xiR6inCQnEVLLEUVOyaIXAoYVAzBenWPfU+GeegGELY3C5whlo0xyrNwOkSverbs10h0z
	 BJwWV0PQLuZoWAMsKnRIslE5tcKfYK/cJNe6nOx+r3YPh3PdMayfxTwig5dMnZxMZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=L/j9Jw0iTSIVIALTpGzlbrXIo3rcSVP/J4M8GADXkoE=;
	b=OA8PQ2N+ssIXIK97wkJKyXf9TxTk49Eu4+iwjNdYSQfuugCpr2dCzgA4JsxiC+yPgek9
	 0Nr2jKigmWDNGrQEVeUbG2G8QqWnEAU1BdR59P3b7CcCYiAoGjxQ6hH9TPzQNYnWCDun+
	 l8+nY5o0oUDoq/aZS4JxFmzg1JT+kRvgnGtcGyjJJ+n/NsQWKWZepu8rIb9l4i8a11ccy
	 cA+eTdWPv3flJB8bb8C+O9+13UMIdg5iTPEhfocb4BSUlGBduXR3c9u9R5/NB3rIp0GIr
	 IoIOARXk90DV7hqoCWcQgIKsLD7fdcPdAYVLjAEvDCNLQlP5zWCOMnEeapHG6VCGlSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRMR596R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3FD606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 20:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRMR596R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04D9D1F00936;
	Thu, 10 Dec 2026 20:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934620;
	bh=L/j9Jw0iTSIVIALTpGzlbrXIo3rcSVP/J4M8GADXkoE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LRMR596RQhkgKr1IXfmdOEy2FaTWyQwu10F1RC5uzyX2AXov/MWYOXwuw8z3ycqJh
	 ZOdpyjAO+FNnm4/9V2lZOr5B+7EobuZfv0lV3D5gyxQIQj9ucWQXLadE/iWZ+wAER0
	 VgDu90FZ6FlyATuINjCp8bMPY7+LxDiVlTV9zLvQ0KiAC9GEFGnfLwRcp/oudBPufG
	 s38wto6lIN3ro443FrrfhYDg73mNnXRc1FnuYm/AL5Mykg3z8TyPyculN0pmtJvBv1
	 Um5mBI/eEKaS+QrOtCBbj0qQzi3XZZhRmLBTqRJvgjZS24GHZhuqdMsxwCj69g4iAo
	 Rw2iNk/sQD3xw==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Shaohua Li <shli@fb.com>, Kyungchan Koh
 <kkc6196@fb.com>
Cc: linux-block@vger.kernel.org
Subject: Re: [PATCH] null_blk: unlock cache pages when flushing a batch fails
In-Reply-To: <20261210-null_blk-cache-flush-unlock-v1-1-effbde2fd7ed@kernel.org>
References: <20261210-null_blk-cache-flush-unlock-v1-1-effbde2fd7ed@kernel.org>
Date: Thu, 10 Dec 2026 21:27:07 +0100
Message-ID: <87ecboq3tw.fsf@t14s.mail-host-address-is-not-set>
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

> null_make_cache_space() locks a batch of cache pages with
> NULLB_PAGE_LOCK and then flushes them one by one with
> null_flush_cache_page(), which unlocks the page it is passed. If
> null_flush_cache_page() fails because the page in the data store cannot
> be allocated, null_make_cache_space() returns without unlocking the
> remaining pages of the batch.
>
> Nothing unlocks these pages later. null_make_cache_space() skips locked
> pages, as it expects another thread to be flushing them, so the pages
> stay in the cache. The next flush request then loops forever in
> null_make_cache_space(), waiting for the cache to become empty. If the
> device is removed instead, the pages are leaked, as null_free_page()
> does not free a locked page.
>
> Unlock the remaining pages of the batch when flushing a page fails. Free
> the pages that were removed from the cache while they were locked, like
> null_flush_cache_page() does.
>
> Fixes: deb78b419dfd ("nullb: emulate cache")
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

This patch applies with to axboe/linux.git for-7.5/block with a minor conflict and
is still relevant.

Resolve conflict like so:

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d3eef8d3bc46..ac922a3bd787 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1069,6 +1069,23 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page,
        return 0;
 }

+/*
+ * Unlock cache pages that null_make_cache_space() locked but did not flush.
+ * Free the pages that were removed from the cache while they were locked.
+ */
+static void null_unlock_cache_pages(struct nullb_page **c_pages, int nr_pages)
+{
+       int i;
+
+       for (i = 0; i < nr_pages; i++) {
+               if (!c_pages[i])
+                       continue;
+               __clear_bit(NULLB_PAGE_LOCK, c_pages[i]->bitmap);
+               if (test_bit(NULLB_PAGE_FREE, c_pages[i]->bitmap))
+                       null_free_page(c_pages[i]);
+       }
+}
+
 static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 {
        XA_STATE(xas, &nullb->dev->cache, 0);
@@ -1115,8 +1132,11 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
                if (c_pages[i] == NULL)
                        continue;
                err = null_flush_cache_page(nullb, c_pages[i], c_idx[i]);
-               if (err)
+               if (err) {
+                       null_unlock_cache_pages(&c_pages[i + 1],
+                                               nr_pages - i - 1);
                        return err;
+               }
                one_round++;
        }
        flushed += one_round << PAGE_SHIFT;
--


Best regards,
Andreas Hindborg


