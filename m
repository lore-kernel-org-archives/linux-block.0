Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117279;
	b=Hd6urv9Cl+mWoMKhtwu6WH82FI/vuVC1xbxUQgs185m18KpyTVEDZNxHEzlEAbi19y0N
	 FQvNlQVwNMYV7VFIQDhZkyQWPfaNWy+fCvGN73Rj9t0zzmH1VY9LE6jcCW8O1sgKXNzwr
	 AcbTQ9+rqBe2oqf9PuscCd/NbTu0jLdhdjZx+XFXMaOR7c9ONsPTBK0MuDAVKTk79sk1Q
	 Ge9ng6sWIZgNTmIFwmRaorSfhr5l1AFrd7ib3Nx0UDzZphXWrHD3f1e1bicZRfBqXII4k
	 5oqijFchLVEw/StphOuW9eTRU+mNumFGX9X8rr0crjreX0ImZ3/gqzGwXwaHyW78Dbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117279;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ab6LYtE3P4YGE+3gx84+z9jOqE1cbFPRBJ3vGdPMSSU=;
	b=UtV7WET4eteCmooAFv+/kP2/SEdw6eioUGyRQvHZxZGV8WoTp5zbY4ekD/pxuy4Yu3f0
	 oVph06pgL4pXzL7GRLTSJh5rprLUEB1FjqA+139EQ+XOsI9P3NPIm7PucSzafMpO6FLA7
	 aIrUakdBGBJn5FZ9aAnJjG2ZYfUvjLHVgn4T7mrzVqLuspliTYH9/dGGg9KFQ66KgxVuf
	 87rSiNFOAURZ3VTjkaCVNuzJGKsyTVIDwYfhXDB6+Q+XN5gb7Oze+QM91mKeH3ZICVKUh
	 giXF9oU3pP1QuxCSbMvElVJVTUpzU5tBrFljv/xCZ1G04KFZrudcGqcFvFnGR0QlAew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=zbUKUWdR;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0596606A339;
	Thu, 24 Dec 2026 13:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0596606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=zbUKUWdR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798117276; x=1798376476;
	bh=Ab6LYtE3P4YGE+3gx84+z9jOqE1cbFPRBJ3vGdPMSSU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zbUKUWdRvaI8gff8eNfua7oYfuiF2PPchP2twwh6w3/x1r3Bxyxhl8+XSzvDZv3p9
	 taKOtE2VJpzDAUpNmbIL62OUOyMMneLf75gMvrbElhKc3bKFMKRtt80S/O+bN26LY9
	 oV1cX/6q6Wnbg1m3Wibyu+T+AQIIyM00Qyh6EeTboIKjpDLe/SiHyjwJ3ooDZ3186n
	 eH8TAXQTD2QVNUVJ0XRInnkUEidJHOmN+QMAUHV1CXkPFmR4Qr/cLANLIhZKYwYvJk
	 QxvQY4Z+Sq9UmHDkVZ1OgWyC7uNCy5RWkpLgOgkinIIuYuZXgTxYI/JP/W5w0PPYna
	 vBbSDqrRHS+3Q==
X-Pm-Submission-Id: 4jw8BK0PZMz2ScP4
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
Subject: [PATCH v6 2/3] block: reject writes past the zone capacity before plugging the zone
Date: Thu, 24 Dec 2026 13:01:00 +0000
Message-ID: <20261224130101.599720-3-mc@raidlab.org>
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

A new zone write plug takes its write pointer offset from the first
write to the zone. If this write starts past the zone capacity, the plug
gets a wrong offset and the zone looks full. This write and all later
writes to the zone fail.

If zoned_qd1_writes is enabled, a report zones does not correct the
offset, because the rejected write does not set
BLK_ZONE_WPLUG_NEED_WP_UPDATE. The zone then stays unusable until it is
reset. The same happens if the zone only gets REQ_NOWAIT writes.

A write past the zone capacity always fails. Reject it before getting a
zone write plug.

Fixes: fe0418eb9bd6 ("block: Prevent potential deadlocks in zone write plug error recovery")
Suggested-by: Damien Le Moal <dlemoal@kernel.org>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 block/blk-zoned.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index 587b07997585..ea3a46d42c11 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -1609,6 +1609,7 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
 {
 	struct gendisk *disk = bio->bi_bdev->bd_disk;
 	sector_t sector = bio->bi_iter.bi_sector;
+	sector_t offset = bio_offset_from_zone_start(bio);
 	struct blk_zone_wplug *zwplug;
 	gfp_t gfp_mask = GFP_NOIO;
 	unsigned long flags;
@@ -1636,6 +1637,16 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
 		return false;
 	}
 
+	/*
+	 * A new zone write plug takes its write pointer offset from the first
+	 * BIO. So fail a BIO that starts past the zone capacity before getting
+	 * a plug.
+	 */
+	if (offset >= disk_zone_capacity(disk, sector)) {
+		bio_io_error(bio);
+		return true;
+	}
+
 	if (bio->bi_opf & REQ_NOWAIT)
 		gfp_mask = GFP_NOWAIT;
 
-- 
2.53.0

