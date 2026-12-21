Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812160;
	b=srmJvi68w5Zx0TPZQdOb9berQKjfhLzdWrAzG0O4Pxfp9bBw1VhW+VLAd0VxqBgcAkB3
	 VHalRbWckWtvJ6Gz09HFaJiUOXCVw9UhSELzh3at8etPynucVCUO6I59e2aR8LoN0mLoP
	 eX7nzRJoqZXb9Mf9xxEY62xVn7Kn5okcEU73jlF5fYV+AIkP8DD+WkVaTU2pCr7inET/w
	 rSB32s0hwyJ/f2CHfdP+0o8zgDVr3hAq2mnzTucw6GQkSKlaTTyRLOKChsCbal4KItvBn
	 yRp/O49aQ0mEXm9Lzq0Zd9RUCFWw7jKKuQR73LEpSQ7Sp2J0czP5XkKTs1QuTYuL30g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812160;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6E3u4bmipoAAsp1dUE71dPxXeBUTTyGI82eHnMYMKOg=;
	b=oXZsv37FvLqCsKj5C52A1AvpWiAyWGYbYRPbmOx0730RkXYvOSa47uFQAUrhY+cI5lRr
	 FyHAVptfyYEELbLKPRxVQX3lfyA9SoeORQhRf5dJqMjqnzkJvdINQXQWifWAwDs2NyVOz
	 Bpd+AMqWulWjhGt40C0zpJM04HK7UTjS5JE9HNag+TGVFjG3h+M9JVa8BORff3XItg6e8
	 SWCp2+djpXJm99HC8Wnd2qw2ii18d9dBrFgaNSEp5Kp8S1v5r2O0g5RYD5D879PcxifYJ
	 KjmSwC/VLuUYCTKJQBC3i6K/F/REGJ9eP0DV1VVX+PWaltURgwSDYPOmBMeJbUkdbnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="F3/CWUMR";
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8376A606A689;
	Mon, 21 Dec 2026 00:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8376A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=F3/CWUMR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797812156; x=1798071356;
	bh=6E3u4bmipoAAsp1dUE71dPxXeBUTTyGI82eHnMYMKOg=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=F3/CWUMRE1RsVfSwvQSsPBnIwQSzdgJ0btEQKLS/lfIwh3R8C9MQNTnzs3tCTOa4q
	 pIfmP8L5Y2qj2M2fLiYtiWdUMynbovpgqLUQ1Mf4NfF7cJnZIzMnMvEDSOpU6Y3/oG
	 XO5wxhqkTmAVSiIK2TDf9DG2LZc3ipcBr+09hiUXI0wTYebyc6kjScGtnmVWSYW5SY
	 7oxqbHuSs8dGb88gzWH4ReDUjQoMzWOhJ1KwjMA6DmNYqQfoVyzDQNA/QMV8OzC7zz
	 NdnOTnvFPwQti+owVziqYdmp42JH/2IClLqx2L44ECG9pO6L9NORp6RVykho8i/cr5
	 i/HeUof+LqkHg==
X-Pm-Submission-Id: 4jszLc0fDgz1DDrg
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] block: handle a failed zone write in blk_update_request()
Date: Mon, 21 Dec 2026 00:15:33 +0000
Message-ID: <20261221001533.375825-1-mc@raidlab.org>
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
Changes in v2:
- Call blk_zone_write_plug_bio_endio() when the request completes the
  bio, instead of a new function in blk_update_request().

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

