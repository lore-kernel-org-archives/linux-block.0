Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902177;
	b=5WJr8Ww0DSQCzqjfLKwNGAXBSIubdCo4y7ltyQmiaRoc/4z8JQ1R2r9U2hDFSHbsG4R2
	 otH0dJx14ND5j8XD0vfE3bs45WowLmJpeX+Z3UAnJYZmo6rgG8b7w4kq2CJc3yc5XUM6l
	 fAJ/b1+9uOG+x/UYMYov9/vKI/uCx/cuoIa0Hnf3PzFiON0jr9mBzcWOtzN98wvfUVnVp
	 omPSwmlADKxM6h+MP+T9eCUsGkBAfF4y8HZxO4OeRCC7pWGU+dz88nPocGakL4LxOgbyV
	 ctSwRKZJkIBe7bTmpuYPCJ6+0a0UYBUI1Rw12lA0esLLsS+HZKJFiZuxpCsRCdZuASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902177;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CRaA40Db2gM+ZUhVu10JBMx+HGwU4dsCG4Mc2L0EZps=;
	b=XKrHH+ts/xbTE1acFmQPq7OCZkInREQrtixI8rUquxUR1oaeQlBAXxXm0Tl1nG6wWWvO
	 vvdWBUsbPEk2NPVUllPkZwqeOsru8/3vthe2Uy6q2Ui00FCzYAR1HqDD1aO5X62MBlCV/
	 Ku8u+6iU2uxER4Bk6Oo5em+SVRh9qkkWuS396MdRIkUafpdlU/iEuSzAeTtwp4ZhjG56m
	 hK4pGzhDc9r5CteSOaqh8Tg0+8jfZM1v2ipX3SLpA5OBOVl7ETgQ6J2fRuc/cZyp9xJFI
	 X48Z94TG/f0z34HpDeKoi/8BYo8bcjdJC5MaE9VXaM6XtyEeT+5CBwu48aS3Ks5QsMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBT0DnTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E17606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 11:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBT0DnTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3B61F0092B;
	Thu, 10 Dec 2026 11:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902177;
	bh=CRaA40Db2gM+ZUhVu10JBMx+HGwU4dsCG4Mc2L0EZps=;
	h=From:Date:Subject:To:Cc;
	b=NBT0DnThfYrnzWb40YbebTvLapyHGy2+u+oVxy2Msh+1YIQR2s/fA8lWuBIvoxhEp
	 lGzOvJnjPpTVbfnbJzotGB1sGbDGWDJ6ZlW0Oxk8GJD/MsnVndCvhSjdByYe1otPIN
	 0cdSgGhKOaynfH+wISxMZ51eeP1+mZKGpDHkqgI6Fd/bz2qq1z9SuMORnIROYY85sn
	 kd02qINfdCH9XriyBaP4FiKcVE4+Q7RvLrNZ0VRuYVq1wIYTARSTPxIE1EXcwhkcJ5
	 cSe14T9rryQm7wKwJlHMETMvslSabrrxht4zl+bk2RQry6BNOYF0ohBBlASC0Wvy5F
	 di+maWJspsdvQ==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Thu, 10 Dec 2026 12:29:17 +0100
Subject: [PATCH] null_blk: unlock cache pages when flushing a batch fails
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
Message-Id: <20261210-null_blk-cache-flush-unlock-v1-1-effbde2fd7ed@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAyNGmsC/yXMUQrCMAwA0KuMfBvYKmzMq4hIm2U2LnTSWBHG7
 m7Vz/fzNjDOwganZoPMLzFZU0V3aICiTzdGmarBta7vXDtiKqrXoAuSp8g4a7GIJelKC04Du9E
 dB+/7AHV4ZJ7l/dvPl7+thDvT81vCvn8AA6EJ+n8AAAA=
X-Change-ID: 20261209-null_blk-cache-flush-unlock-d7e29237aa6b
To: Jens Axboe <axboe@kernel.dk>, Shaohua Li <shli@fb.com>, 
 Kyungchan Koh <kkc6196@fb.com>
Cc: linux-block@vger.kernel.org, Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2611; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=r7UjSTUECRKv0I5g59SRarIo/Irq6HHDFhxgvRjRu/g=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGo0UeO2CuyaNuik64DqpokPw3olDJhCCicMLb
 DdsVUAmW7KJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxqNFAAKCRD6UCkIqsW9
 0MsjD/9K2y774gmuBIC8VKoIb/rLnV3f1nUti5/2Ud00ModZ9ie0jR69ikUIZhzNnAi8VJwpRST
 7+YXsGr8e1OoNrE9+3GCRZJXoqskBk8Xgml0SVxwjOd/lsO4rTstve5rFIHVkJGNyejCKMlW3lP
 6RNv041SCzPslufR9XUw7RqwRgyHoZETZUVV/mp+Oq2eYzHyGglxonlK+EO/BdaVnKgxDo+YXIT
 W7F2PTdChvupcgNP62xN1a3VNYXOi12BguFrvX/+gBC6lci912VArCOd6ICpFwASrqFO2vYL7Ax
 MW22H6daecCGVuUIRXNpcKpURwPSGmjrVyp4Y++CxLWKCrg0WnR44GdnEV3QjFZhWC4aD1fO03U
 uevuBHz2wkJM38K5L1x7wCSuye0gGF/x04bFaDPO6v3MA2bvbMLum5zOzpFJCApx3sl1r3QF2RA
 gd9bg02L2OazA3oY16ad6EPc42h9GmIubYzxNA/k8AeN1osydtoyDEVks4i465n9AsYY4H5Th9q
 xCypbDvhnxSueeVe902XIMjIk5i2jVeJjmFXu9dmCQBtD+ylSFqNTNklTVY8MZ6eSwtxo1pB6Sc
 RsAFRLX6TBf5eX6acJ02frLHJiofSTHsD0ILCgb2sWdOYH1gWWrldRP275R3MzXMMnEeskc7bCd
 8kwc0SY7uVuFSQg==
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
 drivers/block/null_blk/main.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..f1993c288c1c 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1094,6 +1094,23 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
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
 	int i, err, nr_pages;
@@ -1128,8 +1145,11 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 		if (c_pages[i] == NULL)
 			continue;
 		err = null_flush_cache_page(nullb, c_pages[i]);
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
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261209-null_blk-cache-flush-unlock-d7e29237aa6b

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


