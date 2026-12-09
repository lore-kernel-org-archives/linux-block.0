Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835651;
	b=AcKFljmWTfGpWD4QyaU5VT5XQj6EucXBU9hn8axk7f8UuR6ME5IwPTlTNfmSIrUuMx6Z
	 TEyIe3snfLBSySqFMryMQyn4SFZ74QqRcBqitiEGd3wGTQvhOrmBRFT0oF7e6zuZ+ziZq
	 229MxgMopGYVKWsofLjVU3SepVNhEHOsHeW+hWq4Gepwwkomci5RlFTExZN2463Ec83Oc
	 5Y8wTcIxk1Eye3obtLE8VD1OHBtFl0C+NRN+5DWmtTB4gbOWuextHlGv6d064nL/Dq1gY
	 Vq56RZ7ITq1Sikkoy3OZ3SC7Rd0/65aYDwLjE/mF//fCEDhDHKz0A4S59L+ITEgLHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VX3MsHhqWpiU6tK9Pq5yoUxlteCU3Xlwmyp22EXV7rQ=;
	b=ftacimMS87VK9SuvHQ/Zvx6BoCYIL//cKMmmr2jfCEZsPtD1mJ4pQv7yaedNdIs/qCu1
	 zE22/QHMwtRP92Yo4/ULN6Sgx7rpgONH008sbl0Enx6ngMh3QqJD5BTyx9egKf6xA+zCb
	 vrhWAFw69ZNp0TIrZndlZHKavEBQDXofKVGfLqo/7LOc0SavfO/JbdraiNHYS/Zzu22JM
	 pTH5WU2S8T1hruUD3vTqHnb0UtOMPbE+wJDjez418UtpZgOw4FQ4v2YeVOCJG/P8dW1aG
	 MJ/00DSYFkpfrLUcC/gynsNgwgfbaFRDDfCA2GkJvZ47IEc798zn1Tv2ZnKrbDiObeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f6e1XyL9;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E55606A6B6
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 17:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E55606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f6e1XyL9
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5c33529so20802c88.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 09:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835649; x=1797440449; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VX3MsHhqWpiU6tK9Pq5yoUxlteCU3Xlwmyp22EXV7rQ=;
        b=f6e1XyL9TI0oXA3/bYfv3P5xL6+x5Qc5VtO3WKxOp2Mzrri/1YW2QCzIiHuivBrrjU
         s6jB5WmynXqOebmPUqkLDTLqhMqlhR0rPA+qfo0bMidZHgDtBof0TSk/x6F8/uAM1N5T
         meJpk4BS7J+aWrMzKr3c0QINhvDXS1cSJbZ8BLcP4lp+MXGYOSjN/LXtqjawX2snujME
         3AFaWwJixiKIHu8Y28eXtqNeKdRTc5n2059opx7BvxfDF8Vdtj37vKaJgqqRYpyquaOk
         17KcL2nkGIzOt5Ng3z1SwAjvxmk9nZlrpYi/0UYstK6pz37yeDlAptgNyMeOpzPQdlAt
         uiiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835649; x=1797440449;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VX3MsHhqWpiU6tK9Pq5yoUxlteCU3Xlwmyp22EXV7rQ=;
        b=S96UG/IGLnTSX8lMQW30lHRsMRc5HkvUAY83fxwzIVJLBDcbNBQCfahRz4ziZ07abQ
         VHb1oaCsPyd6dOGfkaVIi2S/Fd9Om+iqyobFTUyUrKXfkupMQARF+4zCFpKMeltkYv4U
         +LLkuIymEbjN1FzppSUESIoIn8IOXr+O5XLPlR8qgrLfgSWJ1nVO252nRnWI23tqAHiv
         IfXGXP4mvMumyyXWXqEW8vWOPwHUTbzwNS0VmHCWLiPBdgRnZ5J8BwJuhvWYPlOBiWrp
         xATwHgXpOOWCUD2QGgIrPJd5W4mM3evNLaXt3JcBPByYdQv5iV/tkgKhS3UDWbjzrOwU
         QOyw==
X-Forwarded-Encrypted: i=1; AL+hErGNSEracnLYbBKyzAWsu115DYEN2CTh2z/nuyF8eD1X9hdkz8sEK1SGpgUjTVFUDq3r9X5EL41ZUaYqSA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ou5NSqvqVKWB79ZAsIDnal4HR0ed0ASvWPkF83Z5nY3+uFZpJ
	Lv5z25exNFWYwuDgTi4dsCk/BM4CqPk1+iXN1xdA1D7dyWp0+JY6qeP6s4CqFUZfLCaRUu3u8fJ
	9MJIoCgbqeitl5ma2+dh3OA==
X-Received: from dlbvg1.prod.google.com ([2002:a05:7022:7f01:b0:1b5:39fb:c6a3])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:996:b0:17a:a3d4:8b17 with SMTP id a92af1059eb24-1b606e3e63cmr78567c88.12.1796835649034;
 Wed, 09 Dec 2026 09:00:49 -0800 (PST)
Date: Wed,  9 Dec 2026 08:59:08 -0800
In-Reply-To: <20261209165908.2656293-1-nilayvaish@google.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209165908.2656293-1-nilayvaish@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209165908.2656293-3-nilayvaish@google.com>
Subject: [PATCH v3 2/2] null_blk: stop storing the page index in page->private
From: Nilay Vaish <nilayvaish@google.com>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@infradead.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>
Content-Type: text/plain; charset="UTF-8"

Each backing page records its own index in page->private. The index was
only needed because radix_tree_gang_lookup() returns entries without
their indices. The XArray iteration provides the index, and every other
user already has it at hand.

Take the index from the iteration when flushing the cache, pass it to
null_flush_cache_page(), and drop the copy kept in the page together
with the sanity checks that compared it with the lookup index.

null_blk no longer uses page->private.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    These patches were written with the help of an AI coding assistant (Gemini).

 drivers/block/null_blk/main.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ad7c920cd29f..3d3efcb36d0d 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -958,8 +958,6 @@ static struct nullb_page *__null_lookup_page(struct nullb *nullb,
 
 	xa = is_cache ? &nullb->dev->cache : &nullb->dev->data;
 	t_page = xa_load(xa, idx);
-	WARN_ON(t_page && t_page->page->private != idx);
-
 	if (t_page && (for_write || test_bit(sector_bit, t_page->bitmap)))
 		return t_page;
 
@@ -1003,12 +1001,10 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 		goto out_freepage;
 
 	spin_lock_irq(&nullb->lock);
-	t_page->page->private = idx;
 	cur = xa_load(xa, idx);
 	if (cur) {
 		/* Somebody else inserted a page while the lock was dropped. */
 		null_free_page(t_page);
-		WARN_ON(cur->page->private != idx);
 		return cur;
 	}
 	if (xa_is_err(xa_store(xa, idx, t_page, GFP_ATOMIC))) {
@@ -1026,17 +1022,16 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	return null_lookup_page(nullb, sector, true, ignore_cache);
 }
 
-static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
+static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page,
+				 unsigned long idx)
 {
 	int i;
 	unsigned int offset;
-	u64 idx;
 	struct nullb_page *t_page;
 	void *dst, *src;
 
-	idx = c_page->page->private;
-
-	t_page = null_insert_page(nullb, idx << PAGE_SECTORS_SHIFT, true);
+	t_page = null_insert_page(nullb, (sector_t)idx << PAGE_SECTORS_SHIFT,
+				  true);
 
 	__clear_bit(NULLB_PAGE_LOCK, c_page->bitmap);
 	if (test_bit(NULLB_PAGE_FREE, c_page->bitmap)) {
@@ -1079,6 +1074,7 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	XA_STATE(xas, &nullb->dev->cache, 0);
 	int i, err, nr_pages;
 	struct nullb_page *c_pages[FREE_BATCH], *c_page;
+	unsigned long c_idx[FREE_BATCH];
 	unsigned long flushed = 0, one_round;
 
 again:
@@ -1092,8 +1088,9 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	xas_for_each(&xas, c_page, ULONG_MAX) {
 		if (xas_retry(&xas, c_page))
 			continue;
-		c_pages[nr_pages++] = c_page;
-		if (nr_pages == FREE_BATCH)
+		c_pages[nr_pages] = c_page;
+		c_idx[nr_pages] = xas.xa_index;
+		if (++nr_pages == FREE_BATCH)
 			break;
 	}
 	rcu_read_unlock();
@@ -1102,7 +1099,7 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	 * avoid race, we don't allow page free
 	 */
 	for (i = 0; i < nr_pages; i++) {
-		nullb->cache_flush_pos = c_pages[i]->page->private;
+		nullb->cache_flush_pos = c_idx[i];
 		/*
 		 * We found the page which is being flushed to disk by other
 		 * threads
@@ -1117,7 +1114,7 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	for (i = 0; i < nr_pages; i++) {
 		if (c_pages[i] == NULL)
 			continue;
-		err = null_flush_cache_page(nullb, c_pages[i]);
+		err = null_flush_cache_page(nullb, c_pages[i], c_idx[i]);
 		if (err)
 			return err;
 		one_round++;
-- 
2.56.1.987.g2ec0ab4260-goog

