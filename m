Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220847;
	b=Hj4ifPxDWtL8h9g50MKB15oPLzjVcYryfC4UdU4grY8E+/1GAYUwGaYQouvQLuXL4U2o
	 gvM2wnisqiConh3OASW9DGSmmMFxzOprDiS2csV/Xrxm8XcWN6xZ++2NIVF4cNvL98/8b
	 qFsr7y7vyBwQqGmV1xeAEePHdTQDm27d/z7qn180m5i0w7lo7EQ9e+NEgJV/JgK8mNANK
	 aIZIaA2t293OBFaykwOKHDPg2csW4PVmWSe6Eq4GVwIYjltrgG/oI2zVJxS5dpSiLHmb/
	 uXzPs51tUyOlCPLRzMyBVK85tALwl+GWCAHEx4vl9Zq6UUIpfUQU6ROaZVy13SsYgaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
	b=yBE65vwC0mKDP6aO0BtGCYd9DnsEBeG/ugs2iIvU/dcuwi2vgrhje7K1t9K3I0WVESaX
	 d3Dls0lwJWba1auFwWq3U3/LaHv8QLa9BCEBP3NyiFAsSA3MLhfvivoSk6QNhz9aQl9M0
	 j584rGkq0SpqEcsBVCQ5sYqUmkXPCkDEDsQWu5PiHO3dP0fOMjSThhtBcaqdCpAv73Olk
	 yULX2NLWyzwmIxqkL+5+padlL/bI3nuZQHBzDpBgkkIn52r5ucya2ZLQNsw52h0gmrF7j
	 BIjkiisIIU/9EF9Y9EO1aJJh/N7ZNxkC9PUgHLwbTreh63INtQ2xveo+tFO8PhkHyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=FTsJthOf;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1421606A326
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 17:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1421606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=FTsJthOf
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2343310f8f.3
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 09:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220845; x=1798825645; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
        b=FTsJthOfp/vTpAH7iaRXN2Yzrv5oWEDUY3U1tyIrA34/wMSPguut0SxqoddJvA8lRN
         XRa+KXZ+YTElRxPYFpUEA5Td+iV9pfQVd4+PG+33HIyjGBxdLK0YjzTa2pCI0ssnLCYk
         db9fWaR1EIUiW2Leb6HsVeBzCCRflqnmcvNa7bqwQMz7xKv3vWYLR9JD7/Uwwn0XTukY
         KfaQJG4Xetua1KFRYVnnR1lg1f6pGO9XkK/UPDHYOlpvE3atMZUQRtAntPLdTvZOTiBx
         lX3ivTsIQCXwacS4lHdFB62EgwgcZBhvIcjQsWMGQqvSd1tLhRnGyXytyLeicgOp8ghz
         3H/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220845; x=1798825645;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
        b=2m5di8mgVQAyi4q69SnI7alI1qDufHnugnPwegu/pq+GmG0GIeZauGFv4HiyXCZfSm
         fKNoa/qUbIMryEsiu1zgcHxKREG2OoAQ0emoA6huLfpbFFCraJDLG9Qjyhfm3BIEDbZy
         GapAc2Pg4foQuvJIArHIWtuD63HJvfAU9pADytoKyRf9Do+IWc2uuG5onIjEXnyx+Gy+
         U0LGF4BT5RrcNzjXm0czTyQCQrTU51DN5CXJLIxUesDbGwozgm8hX5K9iJWjH4kA0WQW
         K0OlInrTGFKNButaGia4+V2LYKvh+NTAU260PLnBfoV+D+EzEctJkkat+0S0ERKUHbOn
         kMsg==
X-Gm-Message-State: AB4q+uELn5MxExCwk3L9Ft06b94iaDCf0f5B+hCneSGjY7jb6GCsIMZK
	ZFMIhiq0T819sFfay2hVarhU4iC+i0SfGGlbOjMT1s0M8iQxBCuGYesi/dWDEb8BIbY=
X-Gm-Gg: AZFdTZf9qpJ81xhqspzXnkxAFsDgnIaCYkhBkkfr1Yc/AmDw/C8qq4mHuAQpo3C0Kvo
	jQbOsSDAgFOwvL55CP0bXMhwMfZA3j4ViyuLMfr6YbM119/jU4cN8CAik0kQ86LjGNy3+oE7Pr8
	Cxe+Tk+nulKlDHDKk0k0xSfC1/aiW1iRgVIfdcmbv0FKg0ommsXd7K6Y7fzWyyuaRAwkcSngvpJ
	2s3rGgn8gy+i0SndICel09YJSPYlSOcM+YHVfLhxwb4YhaFRGGtIOMrUZTsuQ7HEYhL5e0GNiBY
	bUxX/ZYVM96Yp8itdoC13cw8FWVieOZTdu2gc5dcGs5zwhkdbuJPwNdHxbBZS4vCOYA14qQqgAt
	Vea3FCd41k1kCpd4jnqY93H/kmFyJNrDq/Vbc+DaX674zE94qGTv9jzGordrUfugPXJ3tSGRug2
	nvSnE+i25OJfFL5R+BYNHB/kEzZ0CS2C7hftc58/RC4QbtaJQnWAdz2b9nbu0OSZnhr9WsFyPpU
	DMMvI5lJNcEv/kjxP+/eKObrcQSaZ/iWYJ4CA8InAL0JR88xzDkIlwhWNrLdn+fMBW22xjzxerG
	y60qNWF7Yf3J1+KoFizAkUT5sHjC3W+obZPQjWUGo8aACMhXtFZAbOPv65dORBh6Nez95kAd6ql
	x+gwqgaadkEgJqMWtfuuviQ==
X-Received: by 2002:a05:6000:2383:b0:4ef:d4dd:44a6 with SMTP id ffacd0b85a97d-4effbcc1efemr21459302f8f.30.1798220845234;
        Fri, 25 Dec 2026 09:47:25 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm17950711f8f.11.2026.12.25.09.47.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:24 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:23 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 7/9] dm thin: report unmapped blocks with SEEK_DATA and
 SEEK_HOLE
Message-ID: <fee4b95b0082e3eba5b67545d0ac70c958bccec5.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A thin device reports all of its range as data, so tools that copy or
back up a thin device read and write every unprovisioned block.

Implement ->seek_hole_data() for the thin target: an unmapped block is a
hole, a mapped block is data. Holes are whole thin blocks. SEEK_DATA uses
the existing next-mapped-block lookup; SEEK_HOLE uses
dm_btree_find_next_absent() in windows of 64k blocks, so that the root
lock is dropped and fatal signals are seen during long mapped ranges.

With an external origin, an unmapped block below the origin size reads
from the origin, so the query is forwarded to the origin for that range.
A pool in fail mode returns -EIO.

dm-thin inserts a new mapping before it completes the write that
provisioned the block, so a completed write is never reported as a hole.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-thin-metadata.c | 34 +++++++++++++
 drivers/md/dm-thin-metadata.h | 15 ++++++
 drivers/md/dm-thin.c          | 90 ++++++++++++++++++++++++++++++++++-
 3 files changed, 138 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcbe53..f97ad0446cad 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -1638,6 +1638,40 @@ int dm_thin_find_mapped_range(struct dm_thin_device *td,
 	return r;
 }
 
+int dm_thin_find_next_mapped_block(struct dm_thin_device *td,
+				   dm_block_t begin, dm_block_t *result)
+{
+	int r = -EINVAL;
+	struct dm_pool_metadata *pmd = td->pmd;
+	struct dm_thin_lookup_result lookup;
+
+	down_read(&pmd->root_lock);
+	if (!pmd->fail_io)
+		r = __find_next_mapped_block(td, begin, result, &lookup);
+	up_read(&pmd->root_lock);
+
+	return r;
+}
+
+int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
+				     dm_block_t begin, dm_block_t end,
+				     dm_block_t *result)
+{
+	int r = -EINVAL;
+	struct dm_pool_metadata *pmd = td->pmd;
+	dm_block_t keys[2] = { td->id, begin };
+
+	down_read(&pmd->root_lock);
+	if (!pmd->fail_io)
+		r = dm_btree_find_next_absent(&pmd->info, pmd->root, keys,
+					      end, result);
+	up_read(&pmd->root_lock);
+
+	if (!r)
+		*result = min(*result, end);
+	return r;
+}
+
 static int __insert(struct dm_thin_device *td, dm_block_t block,
 		    dm_block_t data_block)
 {
diff --git a/drivers/md/dm-thin-metadata.h b/drivers/md/dm-thin-metadata.h
index 2f64f48b5f19..f09d0fcb1719 100644
--- a/drivers/md/dm-thin-metadata.h
+++ b/drivers/md/dm-thin-metadata.h
@@ -156,6 +156,21 @@ int dm_thin_find_mapped_range(struct dm_thin_device *td,
 			      dm_block_t *thin_begin, dm_block_t *thin_end,
 			      dm_block_t *pool_begin, bool *maybe_shared);
 
+/*
+ * Find the first mapped block at or after @begin.  Returns -ENODATA if
+ * there is none.
+ */
+int dm_thin_find_next_mapped_block(struct dm_thin_device *td,
+				   dm_block_t begin, dm_block_t *result);
+
+/*
+ * Find the first unmapped block in [@begin, @end), or @end if every block
+ * in that range is mapped.
+ */
+int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
+				     dm_block_t begin, dm_block_t end,
+				     dm_block_t *result);
+
 /*
  * Obtain an unused block.
  */
diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index e695fc356c4d..8c98f8f242ca 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -4468,6 +4468,93 @@ static void thin_status(struct dm_target *ti, status_type_t type,
 	DMEMIT("Error");
 }
 
+/* Unmapped blocks below origin_size read from the external origin. */
+static loff_t thin_origin_seek(struct thin_c *tc, loff_t pos, int whence)
+{
+	loff_t origin_end = (loff_t)tc->origin_size << SECTOR_SHIFT;
+	loff_t ret;
+
+	if (!tc->origin_dev || pos >= origin_end)
+		return whence == SEEK_DATA ? LLONG_MAX : pos;
+
+	ret = dm_bdev_seek_hole_data(tc->origin_dev->bdev, pos, whence);
+	if (ret < 0)
+		return ret;
+	if (whence == SEEK_DATA)
+		return ret < origin_end ? ret : LLONG_MAX;
+	return min(ret, origin_end);
+}
+
+/* Bounds the time that one metadata walk holds the root lock. */
+#define SEEK_WINDOW_BLOCKS (1 << 16)
+
+static int thin_next_unmapped(struct thin_c *tc, dm_block_t block,
+			      dm_block_t nr_blocks, dm_block_t *result)
+{
+	dm_block_t end;
+	int r;
+
+	do {
+		if (fatal_signal_pending(current))
+			return -EINTR;
+		end = min(nr_blocks, block + SEEK_WINDOW_BLOCKS);
+		r = dm_thin_find_next_unmapped_block(tc->td, block, end, result);
+		block = end;
+	} while (!r && *result == end && end < nr_blocks);
+
+	return r;
+}
+
+static loff_t thin_seek_hole_data(struct dm_target *ti, loff_t offset,
+				  int whence)
+{
+	struct thin_c *tc = ti->private;
+	uint32_t spb = tc->pool->sectors_per_block;
+	loff_t block_bytes = (loff_t)spb << SECTOR_SHIFT;
+	dm_block_t nr_blocks = div_u64(ti->len + spb - 1, spb);
+	dm_block_t block, next;
+	loff_t ret, mapped;
+	int r;
+
+	if (get_pool_mode(tc->pool) == PM_FAIL)
+		return -EIO;
+
+	/* Each pass looks at one unmapped range and the mapped block after it. */
+	for (;;) {
+		block = div_u64(offset >> SECTOR_SHIFT, spb);
+		if (whence == SEEK_HOLE) {
+			r = thin_next_unmapped(tc, block, nr_blocks, &block);
+			if (r)
+				goto fail;
+			if (block >= nr_blocks)
+				return LLONG_MAX;
+			offset = max_t(loff_t, offset, block * block_bytes);
+		}
+
+		r = dm_thin_find_next_mapped_block(tc->td, block, &next);
+		if (r == -ENODATA)
+			mapped = LLONG_MAX;
+		else if (r)
+			goto fail;
+		else
+			mapped = max_t(loff_t, offset, next * block_bytes);
+
+		ret = thin_origin_seek(tc, offset, whence);
+		if (ret < 0 || ret < mapped)
+			return ret;
+		if (whence == SEEK_DATA)
+			return mapped;
+
+		offset = mapped;
+		if (fatal_signal_pending(current))
+			return -EINTR;
+	}
+
+fail:
+	/* the metadata lookups return -EINVAL when the pool failed */
+	return r == -EINVAL ? -EIO : r;
+}
+
 static int thin_iterate_devices(struct dm_target *ti,
 				iterate_devices_callout_fn fn, void *data)
 {
@@ -4504,7 +4591,7 @@ static void thin_io_hints(struct dm_target *ti, struct queue_limits *limits)
 static struct target_type thin_target = {
 	.name = "thin",
 	.features = DM_TARGET_PASSES_CRYPTO,
-	.version = {1, 24, 0},
+	.version = {1, 25, 0},
 	.module	= THIS_MODULE,
 	.ctr = thin_ctr,
 	.dtr = thin_dtr,
@@ -4516,6 +4603,7 @@ static struct target_type thin_target = {
 	.status = thin_status,
 	.iterate_devices = thin_iterate_devices,
 	.io_hints = thin_io_hints,
+	.seek_hole_data = thin_seek_hole_data,
 };
 
 /*----------------------------------------------------------------*/
-- 
2.53.0

