Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981515;
	b=ChO/qT9c0Yd5J0SlchXZQJ6h8G3T/ZJfl9Bs2uB/GimhLRCtGY4t7Vq246H17z/SD0/k
	 DIbF1QJuYORJAPYu08l6oHg7yeERO+b164UpdEk4sTd+ZGjwzWjGvitmr/6Pf4KY3tGaK
	 GpJVtABxOB9xj/wHhG1VWuaQB42NZe5IRSxM2NYeOGFrZ9A7A2rMUMUBdV0NmTRHL06Us
	 LXq16q3BnttOKFbeE5b0vFlPzjYM0duav5dSpoWoqrp4c+2a5C7l2RWiupS1BP2zayC90
	 BrOkCP+SzehP0oWXdjt0P/EulzvrIi6ZjZTCvgjKwx5sE++b2wWNZS2cJP4eqhgOAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981515;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Buoc+nymLQXJU9UHDOV1H5WT1wUIAFMQ393s0SarZ28=;
	b=38eqZU9iqvChkQrDJYoxnvi4+XDOK9gwMHX7JygfVpT/fyPAMma/tTsYX/7IIUTeCZJw
	 Ns9NsWKU+3uBfTcgFfjSenhmDIqCp2LCikbyoYX5TbW6o67yj64WaZYD7trMXUsKLgAeu
	 Mn6B1uLXceaF+FXOxtG9xK9ALI6p+1ymH3vkkI46/W+Nt0rY3o2e2pDkj8cXrC2yYDZcx
	 RT1QmV1T7/AJQDeuWEdYjnnWphfc1M/SOCKM/xPT8xUQHPmNGQSkoCMQJg+/NBfTj5b4k
	 sWlwma2ozgLJ7UmMRmYuNlxnfWuGfdU25DhRXOZ8Rhx58vtK9kj8nS/oR2M5GEF1/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILMbqnZ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ECA606A31A;
	Fri, 11 Dec 2026 09:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILMbqnZ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7DF1F0093B;
	Fri, 11 Dec 2026 09:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981514;
	bh=Buoc+nymLQXJU9UHDOV1H5WT1wUIAFMQ393s0SarZ28=;
	h=From:Date:Subject:To:Cc;
	b=ILMbqnZ3tBimXn1eKdtRYoi9JOEYSqks8taE0p6TI/a1pBG5zpDF9s8GT/JDw5f2I
	 hta819Wq1p2btlkJjwAD6jPpfbtT1l39jmTXL4/FGJ/c+siZoQkI4JHCdwkyavV9uD
	 srBnwshhxX1DqbKP3eijgbg8UG27oy+yf+4kdFGMTwtDMMCYf18mQ42BVYD27MUpjO
	 PDIdisfcnhkbNdscDpjZxJ3QIw0QAIrkrbwpOq5sdBQzSwkd30opg22XA1gZ0c36NR
	 oH/Z9e2B8BZirqe4OGIhwL7D3WnZJo6XEcQsVP0WmlViXOwz/63co0mDCBQP8/tz37
	 tZdjCSKn2xM4g==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Fri, 11 Dec 2026 10:31:02 +0100
Subject: [PATCH v2] null_blk: unlock cache pages when flushing a batch
 fails
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-null_blk-cache-flush-unlock-v2-1-fd9f2c9de08b@kernel.org>
X-B4-Tracking: v=1; b=H4sIANXCG2sC/32NSwqDMBQAryJZ9xWTgmJXvUeRks+LSQ2JJEZax
 Ls32q67HBhmVpIwWkzkWq0k4mKTDb4AO1VEGu4HBKsKE1azhrK6A5+dewg3guTSIGiXk4HsXZA
 jqBZZxy4t540gpTBF1PZ11O/9l1MWT5TzntwNY9Mc4vvYL3T3fida/z0tFCig1kIh02WrbiNGj
 +4c4kD6bds+g4cuMNkAAAA=
X-Change-ID: 20261209-null_blk-cache-flush-unlock-d7e29237aa6b
To: Jens Axboe <axboe@kernel.dk>, Shaohua Li <shli@fb.com>, 
 Kyungchan Koh <kkc6196@fb.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2787; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=dQwwI8ntcPblMj1WlVcMGRK7xcCc1WoJwNr8l+Z/oRw=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrG8L8BZ/NsMQzA/unW3CL6mWDgFJgOdxkGS74i
 qNKTez6NFWJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxvC/AAKCRD6UCkIqsW9
 0CC8D/0ZgNODlrNvvwrn3aFZ2dDjvt8uAnJvo7vJ2UlRuy+s9YUHTZ5oAYgrrPy/Md/WqCYe000
 pIz2XetO7/DmbjE8Y1B+XKwDGuBpKsPnaoPLZcbKbhDDKN07Akbn8Nbv6s+QWXPGpZJhPZocVWq
 gYVRawHSd7Yox01upMfsUpuBBZLwTkPMCQEgFLOt4U7Ea4A9wFmDLFElFHx11clXkT8bXYywFeV
 9jptqrYbtuY9EpJwtDxzvLP7xYMkUjJgs7EVYg8tjlhQ5wFmOv3tBIOSv4n0oD6EabsWcpfeCGN
 jiGDCBXNH0VG6PW/nhjETArFNQcynsOaFhX74QCmFcROkGjz7th34JxM65bfTjwTrsL49zS4yYx
 6zNPisKdV+PIolAhSsnY/GqFJ03D4MjlbSwpHaye5StNjG9joYe9kepvs2I2ISwZyQRlJLO9RsU
 dIVz4dP+gmBMydIQIbBzuEtW8X6hkIgulrnc4kcfVZCOATN8/MlMcGWF7JLzD5Qi+AF0vfmKwJE
 +rS7sJUPLJrhboPF0KjXoM1kkGZMHv8Xk6SZ5hKxzBFQpltme9/xsFwEjLbvQfOGDJjdaRjecBw
 0X9O1GjQYUJA1O4in+xyZhTVy1PX3UgadMAp359Zz4lCN6KJjj/Uuz1E88pTV6x55NNKgG2vY4z
 K2W0AnjdhUQ9tlQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

null_make_cache_space() locks a batch of cache pages with
NULLB_PAGE_LOCK and then flushes them one by one with
null_flush_cache_page(), which unlocks the page it is passed. If
null_flush_cache_page() fails because the page in the data store cannot
be allocated, null_make_cache_space() returns without unlocking the
remaining pages of the batch.

Nothing unlocks these pages later. null_make_cache_space() skips locked
pages, as it expects another thread to be flushing them, so the pages
stay in the cache. The next flush request then loops forever in
null_make_cache_space(), waiting for the cache to become empty. If the
device is removed instead, the pages are leaked, as null_free_page()
does not free a locked page.

Unlock the remaining pages of the batch when flushing a page fails. Free
the pages that were removed from the cache while they were locked, like
null_flush_cache_page() does.

Fixes: deb78b419dfd ("nullb: emulate cache")
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v2:
- Rebased on for-7.5/block.
- Link to v1: https://msgid.link/20261210-null_blk-cache-flush-unlock-v1-1-effbde2fd7ed@kernel.org
---
 drivers/block/null_blk/main.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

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
+	int i;
+
+	for (i = 0; i < nr_pages; i++) {
+		if (!c_pages[i])
+			continue;
+		__clear_bit(NULLB_PAGE_LOCK, c_pages[i]->bitmap);
+		if (test_bit(NULLB_PAGE_FREE, c_pages[i]->bitmap))
+			null_free_page(c_pages[i]);
+	}
+}
+
 static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 {
 	XA_STATE(xas, &nullb->dev->cache, 0);
@@ -1115,8 +1132,11 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 		if (c_pages[i] == NULL)
 			continue;
 		err = null_flush_cache_page(nullb, c_pages[i], c_idx[i]);
-		if (err)
+		if (err) {
+			null_unlock_cache_pages(&c_pages[i + 1],
+						nr_pages - i - 1);
 			return err;
+		}
 		one_round++;
 	}
 	flushed += one_round << PAGE_SHIFT;

---
base-commit: fe225321b902907bc112577b33b0defd255844f2
change-id: 20261209-null_blk-cache-flush-unlock-d7e29237aa6b

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


