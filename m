Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096228;
	b=lay93lYfvNLcJvpqvAFNEv2c+j30cFgB7CQ1/iBrm1frLlLkwHvs/WX31V2uwsuA47WT
	 r+M+6Jmt98vWToYOYU0cRcsLWv3eud8rPoXCMd9zN2YV5ASQ3FZhx2cyAEI7kM3dI621p
	 mCwkF2t7r+fyvMOsp78nzoGEYRWX7NqEbPu5UtYx34fWendqAH2mhaAOwOYKMNHG59DRA
	 2bm/JTieThEVSnfJeYikM/Oog+aKSJm4HlZVGu77IE0kIsCUp87b6BH3CYpX/qgEntcWl
	 QvI3371p7Ur/MoR1F6KoHQi8cSi3HTRWUEBRd2Sae5MZwbLGPZ0+tKcAuRzESdY4QSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096228;
	h=DMARC-Filter:DKIM-Signature:To:Subject:Mime-Version:X-Original-From:
	 Message-Id:X-Lms-Return-Path:Content-Transfer-Encoding:X-Mailer:Cc:
	 From:Date:Content-Type;
	bh=j8QvJ+ELH044UEiAm7X/agFilDE6tVMZbGnj0y1VW5g=;
	b=01t3q2ndtg6i6lTeFsGkaAzWwEAymL0TQbf85zpVA3wX3JK+3+MIbxA5ej7eI31nJMIq
	 XNMYYuImFsxFKbw394EsLmYwRvfu4pcbSDocQV5Vt83aVxyixElhZZ5QwftA1nVFJjaN9
	 pXelxa5NjYVH/9NZVpXJIFfTrH8HNbzBw4oLuAMs7u7qscq519rH1FFHhIIwyRs6MzX2D
	 WILI+M1O6gt0D0cD8l4sa1yM2XuKMK1HlUyUMxfO9b3ABbMzI9eRlSF626/ubRTGG3IpP
	 0yc9Gx3sVy2dG4vaadG4b/19pzUCyjGpfjxGpISQ0q52xVEjTviKlg4Plt6O7jaduNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=k49zmvvA;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C39606A31A
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 03:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=k49zmvvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796096222; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=j8QvJ+ELH044UEiAm7X/agFilDE6tVMZbGnj0y1VW5g=;
 b=k49zmvvAWBWgre3TwaGjdSgGC5Z16aJCkkj/HYingBHKn7Rvs14aFwMEOBL8zePNtEjwCN
 paNPmgaey/oG/tx0g9AIiWaqdngkgfyjOiNWzvN3xI7xZOmFlc411QDCHAm3thRaxNLB8V
 ukoY5qKeQGXzsED0gNYqDqmixNaEpeEqXQUOJDkH1P+c0IydWwllZnzU9b5SG+g6MlC8Z2
 7P/FxP/F6uLCyFLniAXGgb80KnxIPpZMxcB67oTJvjJz9+5V2LtsQ5Ax4uMHmAAb6cJ7WH
 1IvNi7/zEIBh+qzYo0Ucdp2scAj4ZojTV/3YLXq0rJaVc30dmWoGPas7DFljTw==
To: "Jens Axboe" <axboe@kernel.dk>
Subject: [PATCH] blk-crypto: clear REQ_POLLED on software-encrypted write bios
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Message-Id: <20261201033650.193709-1-changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b0e40dc+c8c01d+vger.kernel.org+changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5
Cc: <linux-block@vger.kernel.org>, "Eric Biggers" <ebiggers@kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Date: Tue,  1 Dec 2026 03:36:50 +0000
Content-Type: text/plain; charset=UTF-8

blk-crypto-fallback encrypts a write into new bios and completes the
source bio from their endio callback. The submitter only polls the
source bio, which is never queued to hardware and never gets a cookie.
If the encrypted bios inherit REQ_POLLED and land on a poll queue,
nothing polls them, and the write stalls until the request times out.

Let the encrypted bios use interrupt completion. Reads are not
affected: the source bio itself is submitted and decrypted after it
completes.

Reproduced with io_uring IOPOLL O_DIRECT writes to an fscrypt-encrypted
ext4 file (mounted with -o inlinecrypt) on a null_blk device with poll
queues: every write failed with -ETIMEDOUT after the request timeout.
With this change the writes complete and read back correctly.

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/blk-crypto-fallback.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
index 12e0b487e23ab..be6aee3d1e9d0 100644
--- a/block/blk-crypto-fallback.c
+++ b/block/blk-crypto-fallback.c
@@ -177,8 +177,10 @@ static struct bio *blk_crypto_alloc_enc_bio(struct bio *bio_src,
 	struct page **pages;
 	struct bio *bio;
 
-	bio = bio_alloc_bioset(bio_src->bi_bdev, nr_segs, bio_src->bi_opf,
-			GFP_NOIO, &enc_bio_set);
+	/* The submitter can only poll the source bio. */
+	bio = bio_alloc_bioset(bio_src->bi_bdev, nr_segs,
+			       bio_src->bi_opf & ~REQ_POLLED, GFP_NOIO,
+			       &enc_bio_set);
 	if (bio_flagged(bio_src, BIO_REMAPPED))
 		bio_set_flag(bio, BIO_REMAPPED);
 	bio->bi_private		= bio_src;

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
prerequisite-patch-id: ae4fbfd8ddedbc02d4159d9c38541a62c171bc13
-- 
2.39.5
