Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820222;
	b=u0WEHw5i/R77PuKUSrCw4srK0oyy4R5kOB1FkK9CQrVsC/EkFTTjlIxpUAH9F5LEnZnu
	 NSqgaS76AqJHaU04ahEgfvKw0+/sznfNt0J3fRJw0eyauJXNZUx6n1HFLS0foJKoJDsR5
	 ya+XPO6YupuExOHYZXzPAZh4I8YQ2jvKKcxQmjpXTCLHSeFchz4WVTO31/Xr71d/wotws
	 SovHHaqQe9vroDbfMva5x8IAjTSJgSByEEWVAz6RGJzbLwgQXkJlCK39D+tjHIuV8rLpo
	 BiLi79KGQ8kGlOaLTSW1yJVXrJsjUwBUr0gieRPfpvJZ4kcUbZyfPtfIS4U9s9NkbWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820222;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=getbZRE0FJsJ9wRa3JK01DtfiGXzEjD2g2vE+qDeHXI=;
	b=PO+wjW/jvh3haemYYw4WIkWfz19eMdfvI63i5Y3P+sM8cHy1i9acWpCfk6I46cGpPol0
	 gyOqDubHqou6UdlmytXuq448vRzUkmpfuY768twlahnb2pVJD9M/ufbJWMSF3wr3sjzSC
	 VxjiwwLWBWD9AjgU1W2Yyvl0dEJP2Aklx00d/X0BnHZORVDthTgcxMG2oxb/ALZgqCn5J
	 jH4rTlyW4mlYLZER/Z0kBJOL7P4Ly+BzRLmBQrfCOI8SIP2EhSaHACS+GaCqZkeOMW2qt
	 PnM54v0XoN4kLcyRaQhpI1rMfN7CRjv7EwRp2yqvqirvtbFIeprMlZKgeikVNUm7e8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=vUTx06cw;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEA7606A31A;
	Mon, 21 Dec 2026 02:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=vUTx06cw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797820217; x=1798079417;
	bh=getbZRE0FJsJ9wRa3JK01DtfiGXzEjD2g2vE+qDeHXI=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=vUTx06cwwCHK7wD9Xohgmgl2VmcxqRmUh37O90Drk7p7ZfVyKuzQjsvEIlLoaT1K3
	 7Z6HYRU9XY33+l/g765UBuq6hlmX1pfvA2zEhtJsd8gNvSStzlFFqAFCvAa2RKRG94
	 nQg5nIRaBohrQz/1YFqBn1j63UiQfw39Eu6pJOEal7PdfmylQXWoFYZUlk7dsWHmUE
	 WOnfDYk2HcGZ/whgPn0EUbT25q62cbu1MVtEJW2x+EUd7JSTN6FAbFuitGiONxHE1V
	 MynGbANSr07MemHApv1Ijl1q5wH6icEOsi3L6/BCOuzdBpbbEZlWFjiZCwZ85NJ7ye
	 GQKeSAaYPFPrQ==
X-Pm-Submission-Id: 4jt2Kf6XJbz2ScP5
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] block: call blk_zone_write_plug_bio_endio() before bio_endio()
Date: Mon, 21 Dec 2026 02:30:09 +0000
Message-ID: <20261221023009.393071-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A failed zone write aborts the plugged bios and sets
BLK_ZONE_WPLUG_NEED_WP_UPDATE only when its bio ends, in
blk_zone_write_plug_bio_endio(). A situation can happen in which a bio
with raised remaining count fails, and until its end, the next plugged
bios are sent to the device, even though the zone's write pointer is no
longer known. This happens for example in the case of the original bio
of a btrfs mirrored write while its clone to the other mirror is in
flight.

Call blk_zone_write_plug_bio_endio() when a request completes a bio,
before bio_endio().

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: dd291d77cc90 ("block: Introduce zone write plugging")
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Changes in v3:
- New subject (Bart).

Changes in v2:
- Call blk_zone_write_plug_bio_endio() when the request completes the
  bio, instead of a new function in blk_update_request().

v2: https://lore.kernel.org/linux-block/20261221001533.375825-1-mc@raidlab.org/
v1: https://lore.kernel.org/linux-block/20261220213724.168533-1-mc@raidlab.org/

 block/blk-mq.c | 15 ++++++++++++++-
 block/blk.h    |  3 +++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index b6b5012a644b..1b020223e6a9 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -990,8 +990,11 @@ static void blk_complete_request(struct request *req)
 		if (blk_req_bio_is_zone_append(req, bio))
 			blk_zone_append_update_request_bio(req, bio);
 
-		if (!is_flush)
+		if (!is_flush) {
+			if (bio_zone_write_plugging(bio))
+				blk_zone_write_plug_bio_endio(bio);
 			bio_endio(bio);
+		}
 		bio = next;
 	} while (bio);
 
@@ -1089,6 +1092,16 @@ bool blk_update_request(struct request *req, blk_status_t error,
 		if (!bio->bi_iter.bi_size) {
 			if (blk_req_bio_is_zone_append(req, bio))
 				blk_zone_append_update_request_bio(req, bio);
+			/*
+			 * bio_endio() does nothing until the remaining count of
+			 * the bio drops to zero. Handle the end of a zone write
+			 * now, before the request unplugs the next bio. In a
+			 * flush sequence, do it after the whole sequence is
+			 * complete, unless the data write failed.
+			 */
+			if (bio_zone_write_plugging(bio) &&
+			    (!is_flush || bio->bi_status != BLK_STS_OK))
+				blk_zone_write_plug_bio_endio(bio);
 			if (!is_flush)
 				bio_endio(bio);
 		}
diff --git a/block/blk.h b/block/blk.h
index 851a1baf902b..3e62ef12429a 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -627,6 +627,9 @@ static inline void blk_zone_append_update_request_bio(struct request *rq,
 						      struct bio *bio)
 {
 }
+static inline void blk_zone_write_plug_bio_endio(struct bio *bio)
+{
+}
 static inline void blk_zone_bio_endio(struct bio *bio)
 {
 }

base-commit: b4157e095cd34c055d821541deaec9dab2d71209
-- 
2.53.0

