Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820328;
	b=FTPicGMqkxEbAlHvpzk7qMdVulxcqVlx7S81610gHVsJPOpji4GmlVC9d2srDdnphDvP
	 Xp5LijJXhxO66Z3dlGhUTqYdlEHCD3eKakpSAbnsb5abwl7BfY17vseaVLMUkwPjl4z+g
	 BDPz9eeUvNWK4cfS7ziXuOhuObfXO96N9zYcl99KycY8fzld9go7V1odeqtUoQE9jheEu
	 fRh0kFlIhXBfjBc2HfgVoL7ZYnaDxBrJyeMCOs85paahVC4YoQ0NudwRr7IyJupamAaQx
	 GxKANKXiDYgspsXeM4Y7n7ZEUkysJrv0OtYGLKVcWBBQbR3FzlN88YkGM0DMs++TLfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820328;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NSRa485iT/F0LjCHOCKrAtytSCpxnMfCtmhxmVtBRsY=;
	b=XSNhPi8eoYNrmTkViKfDEW/0TiS6+Eb9eWV/xMdj8vdDG1eDSbLCwc79zsgdCH5mLt76
	 cWRt0vtfajEkCV95SICmI5412timgQe9JlBhtK+r0jSl2xPdHf1gLXV6S6nnQwu6TSP4n
	 6H68V/35RXTixI1N65Lf0ZPd12kFuWT7LNm+DaO+ylP1Y7ZeMgjPujXb5VKxrWDbOqKqW
	 7JlsXWBtJ/uW1vQHYaneCB5MZR/AImCpiy9Y1RZLMYPNON86ob5vvu1TZRQfIxjFtkqSO
	 idcy4+zk6EnrLm1VK6sKWZuLLTRfwuvQC7BxOmFh8V07G/VVkdzGa6bQKva2GU/T+5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxNQeFdX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AF7606A33A
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 12:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxNQeFdX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796820328;
	b=KBT1YPRTHsjbRA5otKXlQ06gFcHndQEyvUY1vpdpOvJT+UhNZIbWQ3TpkxsDnhpWij/h
	 0fKIto2WCG1wSduEOhMtwWYsg4Nv2CxtdN1qXf9qtDMVEWSPPIVGpC5o5dDyoLM/EO7PG
	 siobKbrHzuFoq0VaulCOK6W+vUl2SwBmP4dCYRuCrDZ+RZS4jElKKSQnznTYQ4x70Zb7C
	 hFNQsbz94AVaHtYBzz19UnK4dpSwQCzNXh0RD6wUBmGM86BgEzdw7mF6XxOSjso8u2IEt
	 JmjAwW2eHRJ/NKZ9LcBkrP7zwvlRBnRNvRgwmh4ypvc2f1c6cU8Fqiz08SzagaZ6YCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796820328;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NSRa485iT/F0LjCHOCKrAtytSCpxnMfCtmhxmVtBRsY=;
	b=NtPBwChOCDzNPh8X5XUHAmBjsAI8Axh7VYjRdhe3iEDk2rR1hOKURMXw6sOh8RshtWlj
	 gzpxm4DFk0wAbWYrmazB3Fg4YsYOYnbLq4vjx1R/kncpk+Hhf0v+7NnKti4lY00QBYALs
	 sTHsv5SPRmv+BXLoMzwKRdUZWrXoRJ+CNOhGYd0ZWU6abeArr9pUXEgG2MQ0xEKNTOvKc
	 OQ5K+/QFuvKZHo1toHnWs5pobUAjsf1+Tc84PnJqZVVPjL50zqYVO0TheedaqdaRwScNk
	 Za0DvoR/ObvDxTN4lszvZWsjn6HJD3wwn4doHBnulrrDycXxozd9pPzkShVv2ficM5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 83E751F00A04;
	Wed,  9 Dec 2026 12:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820328;
	bh=NSRa485iT/F0LjCHOCKrAtytSCpxnMfCtmhxmVtBRsY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AxNQeFdXuCYadCwitsF9FVfq6r1CaS5Ce+MLmPgOYjfsp0lAza3duXhStaJVZz7x9
	 DT+lLLR8+KnThSko/eUu+QZ5zEuCn9EGEe+hZJRLWc1psjjcGk4jw0KxaPIF8nsJuR
	 P6b00tJyzt8Zoy8dZEfxR/ZqeqPVwA85xMNFznLKyUqheYbYcRMjzaWxAPZ/5K2S87
	 v+XB94xLtX7U5uNkXzbcCG1qCMhTlZd00ll7UzqOdABVgxwidwi9O4DkD2MwKSFiLN
	 4vx7zulqXU4l6fOJnU/8tSuPjxU10g4o687MPwmVMRqOLOh8cJ5e2BzX0jQwnalLI7
	 weh4rwP+hwS1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1702A51939;
	Wed,  9 Dec 2026 12:45:27 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:45:21 +0100
Subject: [PATCH 2/2] null_blk: batch uncached I/O within backing pages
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
Message-Id: <20261209-submit-null-blk-storage-efficiency-v1-2-fca6d77d843f@gmail.com>
References: <20261209-submit-null-blk-storage-efficiency-v1-0-fca6d77d843f@gmail.com>
In-Reply-To: <20261209-submit-null-blk-storage-efficiency-v1-0-fca6d77d843f@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>, 
 Christoph Hellwig <hch@infradead.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820326; l=4224;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=q3Anv7mLhHIB2LR2H13BqxDIF9XgZkJtzyAT/bdkI08=;
 b=TsUEE1lSJ3c8GFjCQtzZdZ2zXcLj4ZXV0u7XB2PA61Zqslp7OEh5uwy2XyhhfiVUX7dYckx82
 WotyE0Pr2kLAjZ8NxQFAQNxaCC11ee9uVzBOmOumBZEfIVANwgD6Q1R
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

With 512-byte logical blocks, a single 4 KiB backing page can require
eight lookups and copies. For an uncached write, copy each backing
page span once and record the same logical block start bits. Use one
lookup and copy contiguous data or zero runs on uncached sub-page
reads. Restart the walk at each original segment and page boundary
so partially valid pages retain the same read behavior.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 drivers/block/null_blk/main.c | 76 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 68 insertions(+), 8 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ad4475933a0166..178d741b59f7ad 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1150,29 +1150,35 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 				  loff_t pos, size_t n, bool is_fua)
 {
-	size_t temp, count = 0;
+	unsigned int blocksize = nullb->dev->blocksize;
+	bool cached = null_cache_active(nullb);
+	size_t temp, block, count = 0;
 	struct nullb_page *t_page;
 	sector_t sector;
 
 	while (count < n) {
-		temp = min3(nullb->dev->blocksize, n - count,
-			    PAGE_SIZE - offset_in_page(pos));
+		temp = min(n - count, PAGE_SIZE - offset_in_page(pos));
+		if (cached)
+			temp = min_t(size_t, blocksize, temp);
+		else if (unlikely(!blocksize))
+			return BLK_STS_IOERR;
 		sector = pos >> SECTOR_SHIFT;
 
-		if (null_cache_active(nullb) && !is_fua)
+		if (cached && !is_fua)
 			null_make_cache_space(nullb, PAGE_SIZE);
 
-		t_page = null_insert_page(nullb, sector,
-			!null_cache_active(nullb) || is_fua);
+		t_page = null_insert_page(nullb, sector, !cached || is_fua);
 		if (!t_page)
 			return BLK_STS_NOSPC;
 
 		memcpy_to_page(t_page->page, offset_in_page(pos),
 			       source + count, temp);
 
-		__set_bit(sector & SECTOR_MASK, t_page->bitmap);
+		for (block = 0; block < temp; block += blocksize)
+			__set_bit(((pos + block) >> SECTOR_SHIFT) & SECTOR_MASK,
+				  t_page->bitmap);
 
-		if (is_fua)
+		if (cached && is_fua)
 			null_free_sector(nullb, sector, true);
 
 		count += temp;
@@ -1181,6 +1187,54 @@ static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 	return BLK_STS_OK;
 }
 
+static void null_copy_read_run(struct nullb_page *page, void *dest,
+			       size_t offset, size_t len, bool present)
+{
+	if (present)
+		memcpy_from_page(dest, page->page, offset, len);
+	else
+		memset(dest, 0, len);
+}
+
+static void copy_from_uncached_nullb(struct nullb *nullb, void *dest,
+				     loff_t pos, size_t n)
+{
+	unsigned int blocksize = nullb->dev->blocksize;
+
+	while (n) {
+		size_t offset = offset_in_page(pos);
+		size_t len = min(n, PAGE_SIZE - offset);
+		size_t start = 0, next;
+		struct nullb_page *page;
+		bool present;
+
+		page = __null_lookup_page(nullb, pos >> SECTOR_SHIFT, true, false);
+		if (!page) {
+			memset(dest, 0, len);
+			goto advance;
+		}
+
+		present = test_bit(offset >> SECTOR_SHIFT, page->bitmap);
+		for (next = blocksize; next < len; next += blocksize) {
+			bool valid = test_bit((offset + next) >> SECTOR_SHIFT,
+					      page->bitmap);
+
+			if (valid == present)
+				continue;
+			null_copy_read_run(page, dest + start, offset + start,
+					   next - start, present);
+			start = next;
+			present = valid;
+		}
+		null_copy_read_run(page, dest + start, offset + start,
+				   len - start, present);
+advance:
+		dest += len;
+		pos += len;
+		n -= len;
+	}
+}
+
 static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
 			    size_t n)
 {
@@ -1188,6 +1242,12 @@ static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
 	struct nullb_page *t_page;
 	sector_t sector;
 
+	if (nullb->dev->blocksize && nullb->dev->blocksize < PAGE_SIZE &&
+	    !null_cache_active(nullb)) {
+		copy_from_uncached_nullb(nullb, dest, pos, n);
+		return;
+	}
+
 	while (count < n) {
 		temp = min3(nullb->dev->blocksize, n - count,
 			    PAGE_SIZE - offset_in_page(pos));

-- 
2.56.1


