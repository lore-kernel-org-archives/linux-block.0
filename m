Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956538;
	b=SQytnYnQCt/qgOMGKwq4rI5Lx48qoFzWqOTFHxIDJLkBXAOPV38Qz6fC10nqpRRDTDL0
	 59YqqyDe/f7NTuHHLbxeoi0qzj0WWuK2C2xFHGCeBcQkc0+eWJ1q+b+9E6zlEFPLpBkRc
	 9ize+jcYcGcEBFMkp3fbq3Uosh4M98yW9nbAfjHoEgITV3ltsAyfPrmCQjwTwAFpsOV+Y
	 lq+sx8eqJiaF7SORrmy+WUdFzg1j7p6VJjLCHekCGbN22zOMYL7BaJBWVgbTodpY9V2vw
	 CZUykD5V25dErcd9X1pirwa9StKl54QXfCsakar0TugtYC71Ks4ypaPd7eDegopPV6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=3QTSelworZc8y3/Ex3r6QqB08ep2xOo5In7yQJeRxwY=;
	b=pfBeP0c2ZfCi0b6giTzFqRGwO977JOta75+CIpYCn3Ri/i31RIIjRAQe4vuSUlYlCyg5
	 Jes6vFQbXD7Qbki0O5hVH124O5HX0rQYl3GImRdDO4CV1NlXJkwElxdnmX9JNKXcKMOgK
	 E6lnULffX7Ib2oo/JwGANjh42yFXuJUplx6jnmFRfwz+7sOCcNHd60qDp6wdjyExTOZAQ
	 jiaFq8TDgxfQ4SymhSG4dYd7hBqKt6qStPb7KpRiOn0AMx7n2K6usr/qxVkraMS+UcTuF
	 JiLFfqWDFnndH1YnPaM5iWAE6xp2P1vuaeZcQekEJmdTQo1WkkObP6mHLWpN7YFW9Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=RcUFrg+2;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCAB606A327
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 12:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCAB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=RcUFrg+2
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jcn5Q5rLYz5B1J5;
	Sun, 29 Nov 2026 20:48:42 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1795956522;
	bh=Y9CA6Uu0zwFFc2dJxuK47dZuiRJ4w78JWv0fjyvdp40=;
	h=Date:From:To:Cc:Subject;
	b=RcUFrg+2HTe3CuZHyBULMGs8AGVimZpbRXWBbTGysJMWBnbEx0MFPyJ7BuJyhipyC
	 t3jIs6Aa68LB4mp7Lchozp/Q7KrzfGfwtmVew9gR6YWMnHVWNKcMtcXP4V59Y5rzAG
	 KSB9qArrKlPtBjx2J/0Od2bKVli+iPPROADYRRA/LHEhB6qy2DG+AiOucdCB+4qUam
	 RGplgVaG2g98mVGSLUGqSCwZWWzOGueYkbBQoJP9VhSDzXyyL7fpNvOVrODTeDNsTe
	 LU1OVdufLt7CDa+k1Va3YNcu5fgbx31B69Zxl96S1Scpgi4Oyow/DJLoJc5//Ek1dq
	 MrW6uQonxfuXQ==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6ATCmbqS054438;
	Sun, 29 Nov 2026 20:48:38 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Sun, 29 Nov 2026 20:48:40 +0800 (CST)
X-Zmail-TransId: 2afa6b0c1f28221-17d3b
X-Mailer: Zmail v1.0
Message-ID: <20261129204840905CnF5IJ-8V7Ee0ZNoXFVtm@zte.com.cn>
Date: Sun, 29 Nov 2026 20:48:40 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
Cc: <willy@infradead.org>, <hare@suse.de>
Subject: =?UTF-8?B?W1BBVENIXSBibG9jazogYXZvaWQgZm9saW8gbG9ja2luZyBmb3IgYW5vbnltb3VzIGRpcmVjdCByZWFkIGJ1ZmZlcnM=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6ATCmbqS054438
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sun, 29 Nov 2026 20:48:42 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0C1F2A.000/4jcn5Q5rLYz5B1J5

BIO preparation and re-dirtying before unpin can lock each
destination folio. Preparing a 128 KiB read into 4 KiB anonymous
pages can take 32 lock/unlock pairs even when the buffer is dirty.

Set PG_dirty directly for referenced anonymous folios outside swap
cache, where folio_mark_dirty() reduces to setting the same bit.
Keep the locked helper for other folios. Reclaim checks for DMA
pins before allocating swap and again before writeback. If swap-cache
insertion races with the test, swap's dirty callback also sets
PG_dirty. The unlocked path can leave the PG_reclaim hint set.

On a WD Blue SN580, 128 KiB QD32 io_uring reads into ordinary
anonymous buffers reduced median issuing-thread CPU time from
12.73 to 10.86 us per I/O across five boot pairs. Throughput rose
2.2%. Registered buffers bypass per-I/O dirtying and their
throughput moved by 0.03%.

OpenAI reported this optimization opportunity and helped implement it.

Link: https://lore.kernel.org/linux-block/20250124225104.326613-1-willy@infradead.org/
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
The read-only NVMe test alternated ordinary and registered buffers.
QEMU checked anonymous data after swap-out and reload and shared
ext4/tmpfs mappings after fsync and eviction. The specific race with
swap-cache insertion remains untested.

 block/bio.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/block/bio.c b/block/bio.c
index b0fcc69de653..e90169ca97f5 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -1187,6 +1187,18 @@ bool bio_add_vmalloc(struct bio *bio, void *vaddr, unsigned int len)
 }
 EXPORT_SYMBOL_GPL(bio_add_vmalloc);
 
+static inline void bio_mark_folio_dirty(struct folio *folio)
+{
+	/* Anonymous folios outside swap cache have no writeback mapping. */
+	if (folio_test_anon(folio) && !folio_test_swapcache(folio)) {
+		if (!folio_test_dirty(folio))
+			folio_set_dirty(folio);
+		return;
+	}
+
+	folio_mark_dirty_lock(folio);
+}
+
 void __bio_release_pages(struct bio *bio, bool mark_dirty)
 {
 	struct folio_iter fi;
@@ -1194,11 +1206,8 @@ void __bio_release_pages(struct bio *bio, bool mark_dirty)
 	bio_for_each_folio_all(fi, bio) {
 		size_t nr_pages;
 
-		if (mark_dirty) {
-			folio_lock(fi.folio);
-			folio_mark_dirty(fi.folio);
-			folio_unlock(fi.folio);
-		}
+		if (mark_dirty)
+			bio_mark_folio_dirty(fi.folio);
 		nr_pages = (fi.offset + fi.length - 1) / PAGE_SIZE -
 			   fi.offset / PAGE_SIZE + 1;
 		unpin_user_folio(fi.folio, nr_pages);
@@ -1708,11 +1717,8 @@ void bio_set_pages_dirty(struct bio *bio)
 {
 	struct folio_iter fi;
 
-	bio_for_each_folio_all(fi, bio) {
-		folio_lock(fi.folio);
-		folio_mark_dirty(fi.folio);
-		folio_unlock(fi.folio);
-	}
+	bio_for_each_folio_all(fi, bio)
+		bio_mark_folio_dirty(fi.folio);
 }
 
 /*

base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
-- 
2.27.0
