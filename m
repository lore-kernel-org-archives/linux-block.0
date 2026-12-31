Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682629;
	b=PSEAuA7WI5I+is7G0tQAeRUuljTQZcL1oYKZVvnqsqt/Vghb7pZUcFMZzVRotkRGVoaG
	 lN7IlpJl7PG7L+meGqi5HZei4WOCLrt4cUudl8sLSq5Oqdqa9X+34Y5c1kLgEVO1I0Eof
	 MZftxmyBgLDxCIN48xFL2ty56WBhvW1uxG498FQSJIq+bKVZU2NQakC3eUAAo8yEuk2Vm
	 1Uir4RS4SrYJm9heoZKCWN6lLl9dRf4huniVhPN+CmBLqNEtpbkkAvJohGkjnoM9JgKh1
	 aTLFhSpkZn5wkM6TfyZhmOG2C5qM/Oaq4Ax3uxFIJd8lh1uKPDt/G57ffGftA3dX9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682629;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ba8M7SSey5xDe3CLG/qU7ZycDoUResh6Ox87+sYG4iw=;
	b=45xAJaXllgU24D2mxJo5bb8H3sxnZ9JjiUlEq1wSx4EAcO/9QHbUGujQ72/hn2cEKwvJ
	 DVQbGAVtZTZz37eeP3hMlBn6OMAoihG4WbCLOxy+fX2doCLJFsYfe0zUHTIoAcOUvkjch
	 aYXyIEm30WlI4xxa8HMWR09m58/TtKda6jfLbYBFH+gaz0jiy45XMqtHY51QzR07dWWlt
	 xgZApYl5+DsXwUMqPJXsbB8tzmQAbU2bhY0A2tnRk21iCPmkztCbIcTULuCTTkevlmQt0
	 Wobn/uwMqyY4FR1wA3WR5QTkjjzeLw0Tv0N9Ppd+aMB3Qd+rfOorwxNk4CJMyQ6TXrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VndS3m55;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A08606A31F
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 02:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VndS3m55
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ba
	8M7SSey5xDe3CLG/qU7ZycDoUResh6Ox87+sYG4iw=; b=VndS3m55lWo5w5ia5M
	IBBudFy26mObKIUGNXs6cmdoSJlMHZPy0tRXmWQY2zAA31MGRqzuefjOVo78j1dj
	a+/tLFGLDRhjzp+CAtoQ4/WkquEndUArAnK8BTHM8VhDIgwblEyY8TZhCHgwQPYP
	E01ONu6JZzTqgPiEcvBc/n7Fo=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDHzyTttzVrami_SQ--.12051S2;
	Thu, 31 Dec 2026 10:03:25 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dlemoal@kernel.org
Cc: axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [PATCH] block: avoid stale zone-state access during revalidation
Date: Thu, 31 Dec 2026 02:03:25 +0000
Message-Id: <20261231020325.1225541-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDHzyTttzVrami_SQ--.12051S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4DWFyfKw13GFykGF4fGrg_yoW8ZFyDpF
	Z5Ww1rKryvqF1xZayvq3Wqqr1j93yUGr47Ar98Cw1fAa13JryYyFyqvFy5XF13CFZ3JF40
	qr4UJF1xuF4jka7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U9FxUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzw5RX2s1t+5I9wAA33

When a zoned disk is revalidated after its zone count grows, a nonempty
sequential zone in the new range can cause blk_revalidate_seq_zone() to
allocate a zone write plug before the new zones_state array is published.
disk_insert_zone_wplug() then indexes the old array with the new zone number
and reads past its allocation.

Only use cached state for zone numbers covered by disk->nr_zones. A plug for a
newly added active zone can use the existing active-condition fallback.

Fixes: bdf2bd32f3ff ("block: remember a zone type regardless of its condition")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: x86-64 KASAN QEMU/null_blk: two-to-four-zone revalidation triggers a one-byte slab out-of-bounds read in the baseline; the patched run is clean. block/blk-zoned.o built; checkpatch, apply, and whitespace checks passed.
Reproduction: https://gist.github.com/shaos26/c63243d3283ff174e39fc6da9d5fb097

 block/blk-zoned.c |    9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index 4c5889296191..cf656bf05508 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -649,14 +649,13 @@ static bool disk_insert_zone_wplug(struct gendisk *disk,
 	}
 
 	/*
-	 * Set the zone condition: if we do not yet have a zones_state array
-	 * attached to the disk, then this is a zone write plug insert from the
-	 * first call to blk_revalidate_disk_zones(), in which case the zone is
-	 * necessarilly in the active condition.
+	 * During the first revalidation, or when a revalidation adds zones,
+	 * the zone may not have an entry in the current zones_state array. In
+	 * either case, a plug is being inserted for an active zone.
 	 */
 	zones_state = rcu_dereference_check(disk->zones_state,
 				lockdep_is_held(&disk->zone_wplugs_hash_lock));
-	if (zones_state)
+	if (zones_state && zwplug->zone_no < disk->nr_zones)
 		zwplug->cond =
 			blk_zstate_to_zone_cond(zones_state[zwplug->zone_no]);
 	else

