Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117276;
	b=o7R1TS1ORaYth90tbkn/Jy/lHCHRhD0SQEWO2607A0f6UyVV3cDwFCDj/jlan9tpaOo/
	 o0nHf4j2c0/07ArDhPzKKsn4vXIYczgeaDhb3oEbLB94vu2HN1ROzpv9MIgNJ6/vySqU/
	 RkSU+Jd1SN3cfghm4PTlz7H1F2L70U8N6PEWScT+8W8XAB1vN4uSRsM+5Z6pQIeu1+CDc
	 +N5WivMl5fTLmBiFGl76gNkPqIy/Rfl+a+5wTCWKcRig+wzCWV9SzX5GRRExUH9UWi3zk
	 Kbqv+dJ+9iRM4QCjv1NPMRe6X/IEWqrGQRFkir7gB3qZGYMI2sWXL5bIFa8Z4a1Y1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117276;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mGaUhn8I4qdFoKtPYae6pxKpe3BZVFQN2RNt3hPO+Cg=;
	b=LV9H1uK01EFmlwfJBOfoFnU0ZrOehd9djqbqTqV0wWuXsKaKjFurymUguB3qba4gORbm
	 G3Tl6BjvRKBEfqmxrkU2LjGWrLrypiAL1mVuI/ku4wLhjVpiIDInRfq9lXed2k9Gg3+JX
	 m0YGWo7UyiKSyoezfydOhEOGWts1SzqgEVg2Yjd5BFsnXeNE+yZvYCb1eDOjL/+gvx+Ih
	 Yrq8MXu43FaNdAnpj2SWqIj6pUnxnazNQh6m5ABCO8PrlJR/u+JuQsqKHlhMwsJw4mx9x
	 HYx6u0/frljj3sA8UefUPLSgpawqH2k2dk6olaj2mE05d/iSHADb3mkG1FZ0x8TuQZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=SDpHEwQZ;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF35D606A33A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 13:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF35D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=SDpHEwQZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798117273; x=1798376473;
	bh=mGaUhn8I4qdFoKtPYae6pxKpe3BZVFQN2RNt3hPO+Cg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SDpHEwQZiOYfuxOLVmA0blfZe2vhu5LrHHq2a0B2BjSHsRPm2tJQY40APrxkwDFuV
	 i/hR1O3or5742e+z0M+rfZhFRdJIXE8WDHh9xSXBlYfamDZK8y5XnExzqT4PW7OT+q
	 wARmkalJxNFiw3WDIqv9SBRjFqq13rwnu3EeMxgCBj3JkAhMlOCsMpM4kdPk77FoMT
	 7y5tCROOGVz5LxMRcMVsm4g2PhI/aJ0gwbEQ3xPasNxND02xOtokNkxFrUccIve/iF
	 W2OyhFCUhMKIn4FvZOsyGUIBm9FA1Hh8K+YaVVVC2uWwEN7FVkIQWcW8Wfphc1OO43
	 iwYiULRGCzaCw==
X-Pm-Submission-Id: 4jw8BH19LMz2ScWV
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	David Sterba <dsterba@suse.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] block: fix the zone capacity helper for a smaller last zone
Date: Thu, 24 Dec 2026 13:00:59 +0000
Message-ID: <20261224130101.599720-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224130101.599720-1-mc@raidlab.org>
References: <20261224130101.599720-1-mc@raidlab.org>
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

The condition in disk_zone_capacity() for checking if a sector is in the
last zone does not work in case the last zone is smaller than the rest.

  if (sector + zone_sectors >= get_capacity(disk))
          return disk->last_zone_capacity;
  return disk->zone_capacity;

Example:

  A         B (last)
  |-16 MiB-||-8 MiB-|

With an offset of 15 MiB into A, it returns B's capacity: 15 + 16 >= 24.

Currently, the only caller is btrfs, which calls it only with the start
of a zone. Therefore this issue had no effect.

Distinguish the zones by their zone number.

Fixes: c1a79b1a5836 ("block: introduce zone capacity helper")
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 include/linux/blkdev.h | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index a0aa17a59cd2..bcf9b8ac8991 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -945,11 +945,9 @@ bool blk_zone_plug_bio(struct bio *bio, unsigned int nr_segs);
 static inline unsigned int disk_zone_capacity(struct gendisk *disk,
 					      sector_t sector)
 {
-	sector_t zone_sectors = disk->queue->limits.chunk_sectors;
-
-	if (sector + zone_sectors >= get_capacity(disk))
-		return disk->last_zone_capacity;
-	return disk->zone_capacity;
+	if (disk_zone_no(disk, sector) < disk->nr_zones - 1)
+		return disk->zone_capacity;
+	return disk->last_zone_capacity;
 }
 
 bool disk_zone_is_offline(struct gendisk *disk, sector_t sector);
-- 
2.53.0

