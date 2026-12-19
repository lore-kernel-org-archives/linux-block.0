Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667359;
	b=iGJEm7D3FCt9KqtEJ7GYJ1JzOxaSTs9s12r7odRwh1+cdLiDxbkiDYnq2eG8S6itacAL
	 yd6f0ANqJOnDaMrzkWK3dhhOx+G14C5UToy5yBemqDoP7ZKbyWM6oZzz9M2YMvtuPjAgJ
	 Pqp9lYqctCHgFiNy8opnDkEslINcnKdIeYTcM4Uogq6O+mwlXG6fLinomdCDwnVznWoVH
	 o7v5mLH9pOjPh86zLVCyq6k3dvm5Y3vEb3RbnmgM1XblkFTqH4CFUyFi2zN8ry/1yMH9l
	 25W3dXJ9CcmeBPu90pkSqFFgdis3/GS3L49tqpQ0OEfMIt36XgijQSur4GJ2il2Es9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gEPKvKsgE7vr9nrKLb+xYBrpR/zzAmfSHaqX3NA5djI=;
	b=tjPS6ldEtsdcn9+ORD3aQ8ZpLYWBG4FzoLde7UkwlvLhjhcORdIiPHT7B+B2W7h0rZ6W
	 cax3mO4rdXvgrl5lTRrokV/T0L/JkY0bCLYQYIZDOMAWBtX9jOmAediq4pgciK3V2om8E
	 GWZhHtnpVcRUBADNQrQnI9Y0I/oII8osQFuZGTvjwpcatqYkNHkl4rh3xvXqN2wja8EQS
	 Dy+93hYY/j7m6SPQ9+XO7uERO1lWYJw6XgjaNHzsc4Qe8phE+d0kXAvoCtiOwkKqtqmip
	 GjaDTvwGbaKL+4pzD1COj5MqcyNaeF5fKETUFghIoMqJvVuIMOBc6hF1pXKqXYDZGcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GoLzppVj;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81494606A32F
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 08:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81494606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GoLzppVj
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9b386a93aso158794a91.0
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 00:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797667358; x=1798272158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEPKvKsgE7vr9nrKLb+xYBrpR/zzAmfSHaqX3NA5djI=;
        b=GoLzppVjExaNHIR7VteAQvzgPWTz6RitjGmCWGyBq0DJBKbx4KQFVtu/p+FOloO8M1
         kK1/tZQAD19uDsrcZV2A5x7HV2u1d4ezsbds5bsUOP24rtSeyNmU1NqYurxdScVAZBRr
         MMJq5NN0b0OHykdoO5be5cqr7jEf4ycvutCODC4PoqtmAoue6GhOFFrGLsfikRsCQj78
         w8kYVs3OmWvlWdPZporeeFQ6eC4Wmh2KtDk+BPxV4MbRHQEQ0g3Eg9Kjz4YInd2hmuQd
         pZb+BSyJL86Eev7LNBlulwBll6yJXZr+v3bGl8erwpIy/PvdFRjTbSSK+jaySkoP172U
         agHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667358; x=1798272158;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gEPKvKsgE7vr9nrKLb+xYBrpR/zzAmfSHaqX3NA5djI=;
        b=tYaNZHSi/ppohVHLtqY1HzWyJl4vGnRzdTkIiJnMe6Lh+9EiwQv8+35QN9LxUw9SFu
         HoTN/P682rNT3ozJF0p0yZuvopryaTOtZ5G+PTHSc+82j27k9KFSVCojZgeaVB3Nx+GZ
         wrAitQ6uUIVEOMA2yGyeQbKwoAn1x1Itr9JH+rck8cPDjg0S8/9XbxTkXM0nDdlHZSfy
         6aLKXMuBIpFXKejOy1ebhMnsjMOfShJrDCznC0mBUdeRqsaZRy0nr24JkJrJDkPzbkJZ
         w6LrHKe/hhWsOxQFq/P2ccN6PqeQ9FhxYszFQ+d/UW61YTvh8VefbSwUy2U8ZJQrgqZN
         9JBw==
X-Gm-Message-State: AB4q+uGvIGEnndQHKeMWiDL7JjGpUXxuzt2GCuDykidNCDIglV1SI9cr
	tbLFSSZB2bJrNwnB4cPeSWoqXncgfQdGMpnhDuNebJy6lz0qawQPvCETknQU61astsWt8/NYmq9
	oOKrfs2E=
X-Gm-Gg: AZFdTZcUpSE/cd1P9tie83ENxyW+SHc/Ga11YeAVZvkpv39Cq2cI9KINYl4tAg7INfI
	yXOPtguhair0eM37NUPlGB4V7fMN33t38NvqXUKW3FIOF5Du31aNZTLpmXpKaH6QmWDDT5BKgFz
	39h1O/tD/UpNj0r40KEXjkIMYBVKS2gexzboJDlMULRMA2leKf1VuQ37J51jVQG9+R3befyBp48
	Lu6PyNDp9dp9O1Xi2t2DfwDxIotHasCDHr3shWlmkw33NOyugCcor/XHGj8QVgVIBubiT+c+Vg0
	FqhdvcckXWlWb5O3rF/TAuj3cIIePA3iW4+XblNLLgdVossosWvi0SShcdeXRiYclhThPV8HQiC
	Gg0J7RDfeuaBwkSKV+J9BqulyITD+EfFeD9YlIvBmzuDZ1PaXthVtXSTF/YaLr8QMvn+kqnJmEq
	fUJ2KAWLFEo+1OBFsn+JENSVRiZsiaz7bo3LTMoU5htwxgxjqhXa6nhdPz3q7a9/jNQmq4yaPiU
	zkWWm8d51TJoxk1DpA/oaxFchpG2K3NpdKimiyvQRSHkEw7PvmYwuuYpKpAvkKKCYFbnTIjOLHn
	d6f85Mis1ju5MmOrfYPg1k0QDSbDox0Dh+w4uzv8UarmVxfcvbQbtug=
X-Received: by 2002:a17:90a:2cc5:b0:3b9:b515:3032 with SMTP id 98e67ed59e1d1-3b9b51531e6mr546876a91.20.1797667357691;
        Sat, 19 Dec 2026 00:02:37 -0800 (PST)
Received: from localhost ([116.132.239.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm3254931a91.4.2026.12.19.00.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:02:37 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	hch@lst.de
Subject: [PATCH] block: pre-sync bdev outside disk->open_mutex before partition scan
Date: Sat, 19 Dec 2026 16:02:31 +0800
Message-Id: <20261219080231.623450-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

disk_scan_partitions() sets GD_NEED_PART_SCAN and opens the disk via
bdev_file_open_by_dev() -> bdev_open(), which calls bdev_disk_changed()
-> sync_blockdev(disk->part0) while holding disk->open_mutex. When the
whole-disk page cache has a large dirty backlog on a slow device, this
can hold disk->open_mutex for minutes and stall concurrent openers. We
observed this in production, where smartd hit hung task warnings waiting
on disk->open_mutex while systemd-udevd ran BLKRRPART.

Following the same pattern as commit b849dd84b6cc ("bdev: Reduce time
holding bd_mutex in sync in blkdev_close()"), pre-sync disk->part0 in
disk_scan_partitions() after bd_prepare_to_claim() and before setting
GD_NEED_PART_SCAN, skipping unopened or dead disks. bdev_disk_changed()
still syncs under disk->open_mutex for final consistency.

Verified on mainline (v7.4-rc7): the disk->open_mutex stall reproduces
under BLKRRPART on a throttled disk with dirty data and is eliminated by
this patch.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 block/genhd.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/block/genhd.c b/block/genhd.c
index 69204d44adae..a00908bc9b6d 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -383,6 +383,15 @@ int disk_scan_partitions(struct gendisk *disk, blk_mode_t mode)
 			return ret;
 	}
 
+	/*
+	 * Flush pre-existing dirty data before setting GD_NEED_PART_SCAN so
+	 * neither this caller nor a racing opener holds disk->open_mutex across
+	 * bulk writeback in bdev_disk_changed().  bdev_disk_changed() still
+	 * syncs under disk->open_mutex for final consistency.
+	 */
+	if (disk_openers(disk) && !test_bit(GD_DEAD, &disk->state))
+		sync_blockdev(disk->part0);
+
 	set_bit(GD_NEED_PART_SCAN, &disk->state);
 	file = bdev_file_open_by_dev(disk_devt(disk), mode & ~BLK_OPEN_EXCL,
 				     NULL, NULL);
-- 
2.39.5

