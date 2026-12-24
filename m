Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117275;
	b=JOqRfoDbnMBZn5ggOViD9IIVubJZWvkp+n0nlMxHC/h5XfhMGJrMHclhfn6Yc/9qyXuz
	 zL73HW2psVDJWB+ZRU8NFpiwDyDdEFgmQrIpPQ0xH2dU2vm4IUfQ0+AcXV6wcfYJk6jt/
	 vkGB61+ZKrjayfY/Wlx/C4kxLcJmXGWwH9EolWLy2coJ+tRr6I+J0mIcwp7Kqk/jDwxmt
	 3H176eIJJl8RS6Xls9popYZB0ts850cqx7saudmgv1luRdjAqZ8/0gxFbLkzMumTf36wE
	 UgpBbtG0ZW7UraHBH5PblEbrkOjlEd/1igKOKA1MtoCQXOqBGWRItjDs3Ejgyjuw+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117275;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aMoFubgUiYZ5Bi+cD6AO/Y4NuIsQ/Xg7x/vBul56kfo=;
	b=g2HYxeExgXhFrbp1/aGOxNWxLq/nQbTGlRtwz903OSF09KWh6v+Wqq/7BCyRMEz0tBFs
	 zz8Ph9KyyOx/YHaOlxTVLrjDLOmeKacFsBiqs7/IK3/CZe+Kbie/YeNy1tn55ONhzL1ab
	 dt/37Moq1zcQj4gGcZyIfJTvvTUJzhHfnG2OhEhOU0AvgcUhwvhpZDCKPzBoyEfqxnT7I
	 XF8F+x0dFnY8msw9aw+1Q0h+QLoRM1H1F0qHlpmalAO9w29REhwuWAavQ++F6T2UVb/00
	 RKU6PF4k0PkRnYa7olLkhmnw5oieJ/QxnO+Y2GxvaKc+yCgUuhaR0c16QGQS9wXf+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=YBZVTLkN;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D135606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 13:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D135606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=YBZVTLkN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798117271; x=1798376471;
	bh=aMoFubgUiYZ5Bi+cD6AO/Y4NuIsQ/Xg7x/vBul56kfo=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=YBZVTLkN3NujF1QRzuh3dXIflx2UTtCJfscZI1cSjdhQSEKnjBiVQqiioyvYeX3F3
	 OotIpYVLPgkvxF6DkzUWGApDzHSYd1XTmJs5DzPmvb9TxrkvqHogIVnCzZ1WL+o02a
	 Lj20JPzvZvJBnbbw09PHi3sxzo5+XdQQ2OAk/vNmaivUHaN9UjjbFcBBBIoua9ZA4j
	 JxF8uxGsgvxu24hNb9MzgkhsmPKQ90xz049xic78Nv8L4vIyiVmSrTpLbiznZRIi8A
	 TQDupB/sX1L0NFxvUNWHH7TDjVNkk5AVox9be4X3BJXe4/wyd4Kg/rYeQuI2T5Xogy
	 YlHnyY79NlLmg==
X-Pm-Submission-Id: 4jw8BD71tsz2ScNQ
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
Subject: [PATCH v6 0/3] block: fix zone write plug error handling
Date: Thu, 24 Dec 2026 13:00:58 +0000
Message-ID: <20261224130101.599720-1-mc@raidlab.org>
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

Patch 1 fixes the zone capacity helper.

Patch 2 rejects a write that starts past the zone capacity before a zone
write plug is allocated for it. Without it, patch 3 would leave the zone
unusable until a zone reset after such a write.

Patch 3 is the patch from v4. After a failed write, it aborts the
plugged bios before they are sent to the device.

It has one side effect for SG_IO writes to a zone. Because the plug does
not see the write, its wp offset becomes wrong. Without this series, a
rejected write followed by a report zones corrected the offset. But now
the BLK_ZONE_WPLUG_NEED_WP_UPDATE flag is set only if the device itself
rejects a write. Otherwise the zone has to be reset.

Changes in v6:
- 1/3: new.
- 2/3: was 1/2.
- 2/3: remove "- offset" (Damien).
- 3/3: was 2/2.
- 3/3: be more specific in a comment (Damien).
- Added Reviewed-by from Damien to 2/3 and 3/3.

Changes in v5:
- 1/2: new (Damien).
- 2/2: do not abort or set BLK_ZONE_WPLUG_NEED_WP_UPDATE if the plug
  rejects a bio (Damien).
- 2/2: handle a failed postflush like a failed write again, because the
  device may rewind the write pointer (Damien).
- 2/2: new commit message.

Changes in v4:
- Split the error handling out of blk_zone_write_plug_bio_endio() into
  the new blk_zone_write_plug_bio_failed(), based on Christoph's idea.
- Handle a bio that the plug refuses in blk_zone_wplug_handle_write().
  v3 handled it only when the bio ended.
- On a blk-mq device, do not abort for a partial completion of an
  emulated zone append without an error, or for a failed postflush.
- New subject.
- Dropped Reviewed-by from Bart.

Changes in v3:
- New subject (Bart).

Changes in v2:
- Call blk_zone_write_plug_bio_endio() when the request completes the
  bio, instead of a new function in blk_update_request().

v5: https://lore.kernel.org/linux-block/20261223211516.2422186-1-mc@raidlab.org/
v4: https://lore.kernel.org/linux-block/20261222005327.375214-1-mc@raidlab.org/
v3: https://lore.kernel.org/linux-block/20261221023009.393071-1-mc@raidlab.org/
v2: https://lore.kernel.org/linux-block/20261221001533.375825-1-mc@raidlab.org/
v1: https://lore.kernel.org/linux-block/20261220213724.168533-1-mc@raidlab.org/

I used an llm to help me with this.

Miroslav Cimerman (3):
  block: fix the zone capacity helper for a smaller last zone
  block: reject writes past the zone capacity before plugging the zone
  block: handle zone write plug errors when the bio fails

 block/blk-mq.c         |  5 +++-
 block/blk-zoned.c      | 56 ++++++++++++++++++++++++++++++++++++++----
 block/blk.h            |  4 +++
 include/linux/blkdev.h |  8 +++---
 4 files changed, 62 insertions(+), 11 deletions(-)


base-commit: b4157e095cd34c055d821541deaec9dab2d71209
-- 
2.53.0

