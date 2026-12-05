Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475332;
	b=HCMESYnfl+FBcR+ogJC3ISXVGjUk93t97tncOJQe8j+HU73K09IUJxVx/nE9OIB2c/8P
	 oD2xTJSvuBmm6MEdgh1C7Y2yHUTAyCNF9dJ4x+h/ux/ea5j8GC4Tmb63NOdVCp1n7FW5H
	 zd1sLxgb579sAycBSV3fL0CBc9DTooPzLBXnvzJZrrGwV0hhN8UM6mcuGJh8uiOsvminj
	 5S4R7Uf5Lti8CO9Zbn0m8/FNv6NUWlaZ630/souWc9/coEGKY7rKR1znNBzOjQQ0LmrHi
	 M9FeHaquu686txdOsghDTEb/qFJsqOYse5++rroM/V1Amb5ffJgA48DnS7Lt+b3Dtpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475332;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aBjfi9muPEL64+AT5b0wbyXBosMpWWwCnX2bngA55L0=;
	b=FMJzuvN5SMHwCjCcz7I6AhtnF1+iGHWXlpig1yw+vZQRLVZ2wZe2EtxR4CtR1WobKVJb
	 jbqol4+ILThYnTGAhRCJNYIKiBgrTB5lvuUxkVmptMiuemgCyGevo8A3yhuwoIA+sb9wC
	 j78XNBj81iC7h+eY7s+YWBVuJZU3yGUMHofcGvoz4jm4JWsuqc//oELSt2OhiD9SK3U6K
	 GSD1gNiPuP5abiXaQ5SpZROOwGZaI80nKKOU/k3TutmTIMUkiGRkfgVwVudCparQq9cpE
	 Y/vdQs9qZorzYnHojRQ8EYyIzxXBNTrQF7DiIeIFWUO5Orpu2IKRjE4/Sla060W1c5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TFArhFRp;
	arc=none smtp.remote-ip=95.215.58.33
Received: from mta1.migadu.com (out-33.mta1.migadu.com [95.215.58.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC94606A335
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 12:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC94606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TFArhFRp
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hfmPlU7h7tOQkn7C16/5brdeUfMicPxAgg+lhvZr68U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796475329; v=1; x=1797080129;
 b=TFArhFRp1J6zwIwEjU8DIKpByfY7dGTB7DAHVrCokCzlYoYXWW+TQZVMJ5t1+M4gbh5zOmK3
 m3TKbhKOpnEKF6BXpJrjfa8f4UJd1vWhiR4GOFuAhtWCkSythbirukesMFGCNdmFBDeY9gjs2lL
 /PtJLHWgO5DaaMCT4n/9jM6k=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ef5b0285601bccd2;
	Sat, 05 Dec 2026 12:55:28 +0000
X-Mizu-Trace-ID: ef5b0285601bccd2
X-Migadu-Flow: FLOW_OUT
From: Md Haris Iqbal <haris.iqbal@linux.dev>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Md Haris Iqbal <haris.iqbal@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH for-rc 2/3] block: clear BIO_ERROR_INJECTED when a bio changes device
Date: Sat,  5 Dec 2026 13:55:08 +0100
Message-ID: <20261205125510.29717-4-haris.iqbal@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205125510.29717-1-haris.iqbal@linux.dev>
References: <20261205125510.29717-1-haris.iqbal@linux.dev>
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

BIO_ERROR_INJECTED keeps a bio that was delayed by an error injection
rule from being evaluated again when it is resubmitted.  Rules belong to
a disk, but the flag stays set when a bio is remapped in place to
another device with bio_set_dev(), so the new device's rules would be
skipped for it.

Clear the flag in bio_set_dev() when the device changes, as is already
done for BIO_BPS_THROTTLED.

With nvme multipath, a bio delayed by a rule on the head disk loses the
flag when it is remapped to a path, so on failover it is checked against
the head's rules again.

Fixes: 6bd856cc9996 ("block: allow error injection rules to delay bios")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261111215838.103356-1-haris.iqbal%40linux.dev?part=2
Signed-off-by: Md Haris Iqbal <haris.iqbal@linux.dev>
---
 Documentation/block/error-injection.rst | 6 +++---
 block/error-injection.c                 | 4 ++--
 include/linux/bio.h                     | 4 +++-
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/Documentation/block/error-injection.rst b/Documentation/block/error-injection.rst
index 3c86defddb80..a4ccbf5d1558 100644
--- a/Documentation/block/error-injection.rst
+++ b/Documentation/block/error-injection.rst
@@ -56,9 +56,9 @@ Delays
 A delayed bio is held above the driver, so the device never sees a slow I/O.
 A delay does not reach the blk-mq timeout handler or SCSI error handling.
 
-A bio that matched a delay rule is not evaluated against the rules again, even
-after it is split and resubmitted internally.  Removing a rule does not release
-bios it is already delaying.
+A bio that matched a delay rule is not evaluated against the rules again while
+it stays on that disk, even after it is split and resubmitted internally.
+Removing a rule does not release bios it is already delaying.
 
 Holding a bio back reorders it against bios submitted later.  On zoned devices
 this breaks sequential write ordering and the block layer fails the
diff --git a/block/error-injection.c b/block/error-injection.c
index 88544eb41c08..c883602ac0c9 100644
--- a/block/error-injection.c
+++ b/block/error-injection.c
@@ -79,8 +79,8 @@ static void blk_error_inject_delay_work(struct work_struct *work)
 
 	/*
 	 * Resubmit.  The BIO_ERROR_INJECTED flag ensures that a bio that was
-	 * delayed once skips error injection entirely from here on, including
-	 * any other rule that covers it.
+	 * delayed once skips error injection while it stays on this device,
+	 * including any other rule that covers it.
 	 */
 	submit_bio_noacct_nocheck(bio, false);
 }
diff --git a/include/linux/bio.h b/include/linux/bio.h
index 7a794ce723b8..facb80b33183 100644
--- a/include/linux/bio.h
+++ b/include/linux/bio.h
@@ -571,8 +571,10 @@ static inline void blkcg_punt_bio_submit(struct bio *bio)
 static inline void bio_set_dev(struct bio *bio, struct block_device *bdev)
 {
 	bio_clear_flag(bio, BIO_REMAPPED);
-	if (bio->bi_bdev != bdev)
+	if (bio->bi_bdev != bdev) {
 		bio_clear_flag(bio, BIO_BPS_THROTTLED);
+		bio_clear_flag(bio, BIO_ERROR_INJECTED);
+	}
 	bio->bi_bdev = bdev;
 	bio_associate_blkg(bio);
 }
-- 
2.53.0

