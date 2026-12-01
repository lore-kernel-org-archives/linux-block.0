Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151395;
	b=NwQtN3zRMsh6H6fP2ExxO8TCz/lB+ZZkPPdX6L3g6ziPCgqGXqQaIbJwwQPFS70RVYGX
	 hvofV56VhAf0GH5GhTRuUP07A7UlKm9157dTnUkFBLRtmhjUrBBL6rYo3i3jZlr1f4u72
	 /urwH8IKPpsM+pQzDkzvbMIWAdr/c+3zAsvA6QoFmgOP0r/yO/2nNIjbTqG1phRoM6f1x
	 V97TxLScaaolNoplFWUEbnfGWCq7P/IAtrhCuCwtxuxiKX7+Av6VGXHuRDpFPoWUJ18Rv
	 h9FkCw+FW+5wlyokLb9mhjCBPeowTkBhGTKuLKChyuZU0NvD2fuuikGi9cjYUcCQx7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151395;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=efBc4oRI2B1Zn0ND19jpnoiUisVJ4X4vHZrIcaPUZL8=;
	b=pNMGhCVUpGJUpJH/F2mLAKqqJQxkLJym0DXzJtu2g6FVr2Zi+JVLALSa0VxWwMARnXcd
	 8pk+nhdM+i6THSos1u4e4+3JBVg2Tz4FslXfTXsGXkXVVq5a9FWBvKNuseLLhYtOZgpR4
	 5+29U+RFpuoC7QJECyKwTq+VFH8eRJj6lrP8JqKjTzisB2Zfu86m3w+Nx3jpI6uLFqzHX
	 QP/UyUVbaI9lILYG+p74NmoIrqJY60ZQ7UW4XO0J/pu5hteAHLhskLnWjvPMD9myddx3B
	 Fs3JQma2m+1ZPexQ1NqBW7i0y8tPkBmM+XDlSdOAE8IzbTCFk076VVOuO8ghxBn4z+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=YJuPgzlP;
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA33606A320;
	Tue,  1 Dec 2026 18:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA33606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=YJuPgzlP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=efBc4oRI2B1Zn0ND19jpnoiUisVJ4X4vHZrIcaPUZL8=;
	b=YJuPgzlP73xa4YAiewRmrtLZ4HzoUUWzvfSXxkJiorcyE+bnul7uirFiXK68ym
	OYNYNWJPoIgB3+mrc5R4heTHNJGZYfhspmbyHaRjYZyJuDh14FrV8AQEoUc769kC
	TXuCSxHfPBzOORnXIcPHe/zAtbhVqh463ryRq9i6QkW54=
From: Bilal Hashim <AeeSec@126.com>
To: Damien Le Moal <dlemoal@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] zloop: log new device before marking it live
Date: Wed, 02 Dec 2026 02:55:21 +0800
Message-ID: <179615132148.19728.4925137631421296369@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PikvCgB33+weGA9riCkoEg--.44977S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWkuryUCryUWF45WF4xtFb_yoW8Zw1xpF
	1rWFyUGFyrKan3XF12q3yxurykKw1UWayxurykCw1a9ayYkFsIvFW7A343XrZFqryxJr45
	ZFs8Ar4UWF1jkrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jhdbbUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrQW1UGsPGEV5cwAA3+

In zloop_ctl_add(), zlo->state is transitioned to Zlo_live and
zloop_ctl_mutex is unlocked before logging zlo fields with pr_info().

Once zlo->state becomes Zlo_live, a concurrent zloop_ctl_remove() can
remove the device and free zlo via put_disk() -> zloop_free_disk() before
pr_info() reads zlo->id, zlo->nr_zones, zlo->zone_size, zlo->block_size,
zlo->ordered_zone_append, and zlo->zone_append, resulting in a
slab-use-after-free read.

Move the two pr_info() calls before transitioning zlo->state to Zlo_live.

Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
Changes in v2:
- Drop the out_cleanup_disk change from v1: disk_release() only invokes
  fops->free_disk() when GD_ADDED is set (at the end of add_disk_final()),
  so put_disk() on blk_revalidate_disk_zones() / add_disk() failure does
  not call zloop_free_disk() and the fall-through cleanup is required.
- Narrow the patch and commit message to the pr_info() use-after-free
  read race only, and drop Cc: stable.
---
 drivers/block/zloop.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 9666674..a26021a 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -1360,10 +1360,6 @@ static int zloop_ctl_add(struct zloop_options *opts)
 		goto out_cleanup_disk;
 	}
 
-	mutex_lock(&zloop_ctl_mutex);
-	WRITE_ONCE(zlo->state, Zlo_live);
-	mutex_unlock(&zloop_ctl_mutex);
-
 	pr_info("zloop: device %d, %u zones of %llu MiB, %u B block size\n",
 		zlo->id, zlo->nr_zones,
 		((sector_t)zlo->zone_size << SECTOR_SHIFT) >> 20,
@@ -1373,6 +1369,10 @@ static int zloop_ctl_add(struct zloop_options *opts)
 		zlo->ordered_zone_append ? "ordered " : "",
 		zlo->zone_append ? "native" : "emulated");
 
+	mutex_lock(&zloop_ctl_mutex);
+	WRITE_ONCE(zlo->state, Zlo_live);
+	mutex_unlock(&zloop_ctl_mutex);
+
 	return 0;
 
 out_cleanup_disk:

