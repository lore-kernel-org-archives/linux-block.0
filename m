Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645629;
	b=0ALDEjyxjAPOwQzrnPhgOkdpD3JqAylKNqAOhoTuWvA+UgK6vhImT4v7pj3kdRr/b9cT
	 0Wemm6IQRNIRAqNfRM0iRrPwgpzJUwlE7n1JZNmMG8aqU5pnErM5ISS4hAfksXk3vNqmh
	 Y+uTFRFqay1cCbxHnjz5qtXzP+e47FvWMh1qqSqwXZ2jLM3JEKravbEtKOTx3NDz66BN5
	 exsSPtPNFuqnyQL66Ef6QKwZb0mznecp4Mc0pDMWisIm2qJIMf0Q6+nojUgpK2dZuIrxU
	 YiWeGFns0EI7CzU08FpJMneFXxSPsC0SFT8UueXN0jJGnfEs1JZ/OeN1hgCA32YEGCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6Vp9v20ZZMW8PbRIMl0YxcC7wrjIG67vxBtz6vBe4w=;
	b=t0xUn1HDQSrIwQI0XKa4C64eNNA+8oSg/IcddQJyjyCEH1PZz5NA/CynWxuFB0Z1Xp9o
	 pxwQNkJ8nAuxti7ueTVjgkKrCbB7edwiZvVfC6MwrIlOOGdNMabu7nRXhJDdYyUlL9Pst
	 c2ycF/TJvESzV9c9YazkyEklk/W/QzLbD66Kg9gtxwjVzI71Alm7a3xl9+9DxU9Za1Nvz
	 Rb/f8ATmsQg5m0jDNsXA8KGRhwn65Ka1musKUIXjhHDn6CvTTX2Ihn86W4t6YGl3YVtO5
	 OCHZ4WrTSd0jvQiGcCdCqQBh1Fv6k4LNVjBPySwYYt3ybsnXaiGDiigA7xB/fE99omQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtnPvFIN;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA68606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 15:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtnPvFIN
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce15a8f9bbeso145772a12.1
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 07:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645629; x=1799250429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6Vp9v20ZZMW8PbRIMl0YxcC7wrjIG67vxBtz6vBe4w=;
        b=CtnPvFINbqms7wEQS+KKbCuROmREqMHmpyj+axlgbpILY9cnWqyvWBQ9MB/0P2LHvu
         uKaXpTH1XQAxrqZBqsY/j+Ww1eayqnbYOmMffYyYbqVDmq7hkqzNhKRguyoV/7PIM8C1
         m0Snrmt5pIsy0FJOG9k+7oCTYBiGIxMdCRP9gHpjPAhA8+VFwInDYj2Nmh2dnuw1I1gE
         9UNR4K6aw/vJotc5Vb1togKPym7ylrSMzb75Me9LHa8V3o1hJLJ/KUkFR/Yx3n58XBat
         uoBEqmENdqpfBnuFaCri21V1IvxzUzcxMZl0NXQeMUJeancMVlNlvdL9reR1t+yA+FfR
         2eFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645629; x=1799250429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6Vp9v20ZZMW8PbRIMl0YxcC7wrjIG67vxBtz6vBe4w=;
        b=tpmSAfqHasLUDcDu9c6z1DGkLG2M7xV4RXhwjM1rOy2U/Ip1jvCpuw8zG2zjNQHaja
         bYZbf9sVLc4urHUhFphzJFPyNw3ZER4HK4sd8qNIusTu/M20WV9JGPyu34ubLxjA2O2C
         ySgu6BrwrRycEtIMpB5IVPulkvS6U3SUAF+v6WQ9AJY8RQH2okSViKNLLKbYZc2L5aZZ
         t6WPs/n96Aqrc1+stmnPZ8wlGRHrU6ocZgcPl5Kr7Nm3GfBAm+0rHoXQkfPv/2la4wra
         zyXGfXc3o+PQMmR7Heyemxb1OwvZ2d+7N6qPfBvQJUctI0Pm1K6DgNZI5sMcjLn5AqSF
         OvFQ==
X-Forwarded-Encrypted: i=1; AL+hErHx/kPgERdGgAmv7Tl99QO0PDsNfbHtZWhxYvaFmpJHhAyB6nlSh75T0vG9Gp65wEWs1+2x7LkyPEubxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPOAT0jKKoo62MKy2VuapGyvk6Ay6QH1i8u2ct/QlD4IuLsPlf
	eBqxhl13nmZFmwTQnJOIpq3ol5u6THj+qZ0picfm1r0qN5uA+Balw2yq
X-Gm-Gg: AZFdTZctS/rNddaTizDpeu286HhvufB9xIVjoQn0gJlqOc5n1mzVWhlIUDB3dbDcl4i
	RI5+msplQLQLUXl6l+rcCls4dvsafsbhpgsjsFiRLON8rpJiu+nChusJh8AW+WsxGWitzba21Mt
	FB64YIDRPTmAYB8+KE0HD3GT1v1tNCio9cvGdGHp5Iacap9xJFeUIfyZe6UhH0elBew+U1lg7Qh
	Ma0Yn7I+Psn46KnpOVY4hRXpFd7OLCJvOC5/Gpicpr63DowvPL2v2chh+XagSIe1Loxh8rSLi0q
	G2puoNaL+Iiwjt5kw3UHZNFEyEkyJ3eJ1CLcD+cCUXqdJnNv4uUs0wiBZtAw7Y5Vpl5L3zboeFz
	HMTHB96nP0IqJ5+DQIE1xGojdOrdthqPXdRFkyadkICBBHG+Cv4Wp9reuSGHQXvvIiVBa3uK+N0
	3380tkoL7vqo+foC4Vwo0j5kT0sqgPwR3Ylx8x5rXEkVwUMrzNSNtF8Mk7+N+oLSbUddIxWFHtb
	EBOL2QZkPr+oviVYkwZwc5+V/OCoSNboNqPlkF606wH/sFr6pEpB9h1kcSzq6i23PRZB5r0ZU80
	aPhqzBPGFbFqOBwyppGapIJ0HWp6SJDxWL/US2TZnZCgc74NH5D4ecO2l1g/ffqCvkhWUEDe6GU
	k8P1lqWwLXbl3s5T8rihz0nXncwsq1Pp7hyWa/qwMzY7Rn7hdqw2C+xRWFu1TNCNLE9XiBO7cFj
	H8ZeujXXPIDu2U
X-Received: by 2002:a05:6a00:6604:b0:8a0:8863:4427 with SMTP id d2e1a72fcca58-8f274dc8b42mr23692272b3a.3.1798645628553;
        Wed, 30 Dec 2026 07:47:08 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm25111330b3a.24.2026.12.30.07.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:47:08 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v3 4/5] zloop: do not implicitly close a zone with running writes
Date: Wed, 30 Dec 2026 21:16:39 +0530
Message-ID: <20261230154640.59673-5-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
In-Reply-To: <20261230154640.59673-1-namsingh419@gmail.com>
References: <20261230154640.59673-1-namsingh419@gmail.com>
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

When the max_open_zones limit is reached, a write to an empty or closed
zone implicitly closes another zone. zloop_close_imp_open_zone() chooses
the least recently used zone, but it does not check if a write to that zone
is still running. The zone is then reported as closed and is not counted as
open, while data is still written to it. So more zones than the limit
allows can be written at the same time.

This happens if there are more writers than allowed open zones, or if a
writer moves to another zone while an older write is still running. A
counter added for a test found at least 63528 such cases among about 1.2
million implicitly closed zones.

Count the writes to a zone from the implicit open until the completion, and
do not close zones that have running writes. The counter is incremented
with open_zones_lock held, so the zone cannot be closed between the open
and the start of the write. It is decremented before the request is
completed, so a writer that waits for its write can go to another zone
right away.

If all open zones have running writes or are explicitly open, a write to
another zone now fails with an I/O error. Before, it failed only if all of
them were explicitly open. Writers that do not use more zones at the same
time than the limit allows are not affected.

Without a limit, the writes are not counted.

Fixes: b2a78fec344e ("zloop: add max_open_zones option")
Suggested-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
New in v3.

Test results with 4 CPUs and zone files on tmpfs and ext4:

- 1, 2 and 4 threads, limit of 2 or 4 zones, not more threads than allowed
  open zones, each thread moves to another zone after 1 to 3 writes: no
  failed write.
- 3 threads that write to one zone each, max_open_zones=2: 0.3 % (4 KiB
  writes, tmpfs) to 55 % (256 KiB writes, ext4) of the writes failed with
  EIO. Without this patch, none failed.

The numbers for the trylock in the notes of v2 were misleading, sorry. After
a failed write, the block layer fails all writes to that zone until the zone
is reported, reset or finished. My test did not do that, so it mostly counted
these errors. For the numbers above, the test reports the zone after each
error.

This also means that a writer cannot simply try again after such an error. If
these errors are not wanted, the write could wait for a zone that can be
closed instead. I kept the simple version, as zloop already returns EIO if it
cannot open a zone.

 drivers/block/zloop.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 21abcfb..0c5eb37 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -135,6 +135,7 @@ struct zloop_zone {
 	enum blk_zone_cond	cond;
 	sector_t		start;
 	sector_t		wp;
+	atomic_t		nr_writes;	/* only used with a limit */
 	loff_t			flushed_size;
 	unsigned int		wr_se_id;
 	unsigned int		rd_se_id;
@@ -187,6 +188,7 @@ struct zloop_cmd {
 	sector_t		sector;
 	sector_t		nr_sectors;
 	long			ret;
+	struct zloop_zone	*busy_zone;
 	struct kiocb		iocb;
 	struct bio_vec		*bvec;
 };
@@ -225,7 +227,8 @@ static inline bool zloop_can_open_zone(struct zloop_device *zlo)
 /*
  * If we have reached the maximum open zones limit, attempt to close an
  * implicitly open zone (if we have any) so that we can implicitly open another
- * zone without exceeding the maximum number of open zones.
+ * zone without exceeding the maximum number of open zones. A zone with writes
+ * that are not completed yet cannot be closed.
  */
 static bool zloop_close_imp_open_zone(struct zloop_device *zlo)
 {
@@ -237,7 +240,8 @@ static bool zloop_close_imp_open_zone(struct zloop_device *zlo)
 		return true;
 
 	list_for_each_entry(zone, &zlo->open_zones_lru_list, open_zone_entry) {
-		if (zone->cond == BLK_ZONE_COND_IMP_OPEN) {
+		if (zone->cond == BLK_ZONE_COND_IMP_OPEN &&
+		    !atomic_read(&zone->nr_writes)) {
 			zone->cond = BLK_ZONE_COND_CLOSED;
 			list_del_init(&zone->open_zone_entry);
 			zlo->nr_open_zones--;
@@ -316,6 +320,13 @@ static bool zloop_do_open_zone(struct zloop_device *zlo,
 
 	ret = zloop_set_zone_open(zone, explicit);
 
+	/*
+	 * An implicit open is always for a write. Count it before releasing the
+	 * lock, so that the zone stays open until the write completes.
+	 */
+	if (!explicit)
+		atomic_inc(&zone->nr_writes);
+
 unlock:
 	spin_unlock(&zlo->open_zones_lock);
 
@@ -639,6 +650,10 @@ static void zloop_rw_complete(struct kiocb *iocb, long ret)
 {
 	struct zloop_cmd *cmd = container_of(iocb, struct zloop_cmd, iocb);
 
+	/* From now on, the zone can be implicitly closed. */
+	if (cmd->busy_zone)
+		atomic_dec(&cmd->busy_zone->nr_writes);
+
 	kiocb_end_write_iter(iocb);
 	cmd->ret = ret;
 	zloop_put_cmd(cmd);
@@ -777,6 +792,8 @@ static int zloop_seq_write_prep(struct zloop_cmd *cmd)
 		ret = -EIO;
 		goto out_unlock;
 	}
+	if (zlo->max_open_zones)
+		cmd->busy_zone = zone;
 
 	/*
 	 * Advance the write pointer. If the write fails, the write pointer
@@ -806,6 +823,7 @@ static void zloop_rw(struct zloop_cmd *cmd)
 	cmd->sector = blk_rq_pos(rq);
 	cmd->nr_sectors = nr_sectors;
 	cmd->ret = 0;
+	cmd->busy_zone = NULL;
 
 	if (WARN_ON_ONCE(is_append && !zlo->zone_append))
 		goto out;
@@ -1619,6 +1637,7 @@ static int zloop_init_zone(struct zloop_device *zlo, struct zloop_options *opts,
 	mutex_init(&zone->lock);
 	INIT_LIST_HEAD(&zone->open_zone_entry);
 	spin_lock_init(&zone->wp_lock);
+	atomic_set(&zone->nr_writes, 0);
 	zone->start = (sector_t)zone_no << zlo->zone_shift;
 
 	/* If we are emulating storage elements, assign one to the zone. */
-- 
2.43.0.windows.1

