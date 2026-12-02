Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198990;
	b=p6soGKzGU99AahSlNeMtMghIgxqCXxEraHYD2EGu0eJt67obC1lqzKIq+vdow7vwTVP/
	 fZpwJuiBkRK6c78FfJ9uUQeAlx4t72AzaRxDlX5KkXK+n5jfKXLvMWkVCt/imzSHiXooc
	 qzPzpkLMPv2PQ+Upks0o1cFZ5Et9mUW5RDES4e1Al7JgjW2NWinV1eKwKo5yfv72Gcy1C
	 mYa7UkDGhOV3T0o1NjMzMKk5WjN2e47EfoIzYN6KOZLnnc9xSpIipqJwtprZhQLhlo+DR
	 wX9jzq3C0QbB2gd1dk5ODQqu7gNbACdUHjjYb52NM1xS9j9LzGkS1tyZnIsHe8tjUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198990;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Date:Message-Id:Mime-Version:
	 X-Mailer:Content-Type:From:Subject:Content-Transfer-Encoding:
	 X-Lms-Return-Path:X-Original-From;
	bh=AA7cmKZS5nzzU5doAllxiFoAOAkZTrS9uKoZEcRfkuQ=;
	b=SliA65b4UneXbzMoEPlwq6Mf8xStW9D5XHlvWCYQL+zfDu3TdigkTyaipJelsEusXft9
	 CYPEPDXiPx4EGyq6jpoP0u3DKlCiymn173AFKq/vJd8VT8KhUXQGWPKEe0imQaBJtoUIv
	 YbtHwFCh59abD/dsaLTr8rucIHsaFQPBioYoJshHYu9X1uSMaNQ7r2Y9cQQzWF1N4lRCd
	 WLPJ4F0zq2xw5pEjKvZ9BccETcsWyngP0WjnKkrgeYQI03MyKpvSX2yrvSXOWGccfkkMj
	 g2u2lxIxlsgKKBAdMUZ/pZk87d0Af+tnG5jSlDVaT+qVOWBlHc+XnZia7kbSa8os1uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UQtVJmHA;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2339606A322
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2339606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UQtVJmHA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796198983; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=AA7cmKZS5nzzU5doAllxiFoAOAkZTrS9uKoZEcRfkuQ=;
 b=UQtVJmHAQ0xgABB7z+hv0vBhjGHiXZ84zUImwsv6KvExng6NFFJp3Fa6FE+aQWXmscKxFT
 a0WwxdUJcSlbF1IqR5/GUx2/Uvi86BRzN5LWyPaOsb75vAZjH0ww/AneZBBv4RqUv2Np5q
 Bl/poskG0DCy06CMyGEP8xQyLZGy9lDockdlrCWUNF3djMxB/xDVDuoWwwJlTnafFosbq/
 lxUE8ithQrK5Chs83h3dp4NO0vxQekiKTYoWWnj+ANPJwDVFnvM7vlMkemUcyBVJa8AZQz
 OVx7sdIizCPXpGpLCv5ZCihMSzrwH6sedeKcZyziGCBhUrUZQw1l+96Gw0033w==
To: "Jens Axboe" <axboe@kernel.dk>
Cc: "Eric Biggers" <ebiggers@kernel.org>, <linux-block@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>, <stable@vger.kernel.org>
Date: Wed,  2 Dec 2026 08:09:30 +0000
Message-Id: <20261202080930.1338801-1-changfengnan@bytedance.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5
Content-Type: text/plain; charset=UTF-8
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH v2] blk-crypto: clear REQ_POLLED on software-encrypted write bios
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b0fd245+9982a1+vger.kernel.org+changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>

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

Fixes: 3e08773c3841 ("block: switch polling to be bio based")
Cc: stable@vger.kernel.org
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
-- 
2.39.5
