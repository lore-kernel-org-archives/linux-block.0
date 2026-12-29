Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544623;
	b=h0FfA9290SH5CH/7AWyFnwSkC1Pqjp79nXXhch11mj5cU0pEDY/54Fq2xlYtODEDJSlG
	 wqBjA42dC12uIsHwfbLtjiOFEKT1L8kU2BMyD8OOf2quxtlywyf51mYb6Ff7p/nyv3eZ/
	 c5+evVsgZw+H9m+RKnf73OKMu8SY5EDuyuuIFn06QSanqTeAzM+Seon0yo+Wr8g3yTVi/
	 yeKEZaM9s+qEvkG3M157P/fBB6blI2zVDI6RSwee23uRSRm6/rwgYLKw8/KJFzEZRhTRh
	 oV+KxzWdxOU+S9jv364rB4zodSfJwoaozwwUdvm+o05r1RZmcbEIpJPR8WYOl2VqDNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0CDfnaNVXnuNlUs0yv1+og/MrOaL+4crTaU8wEKLSk4=;
	b=wUWOH5wUIKLE17uTxvUHR+5hck7Ao6XMq+i4Ey/Lrvn4WoPmOaxJ1on/W+AudyOpUupW
	 46rEaefDeUtR1EAYjC9X/D+ftcS53lUVppoqfhPEjogCVxqPAXrG4ml1o4GvmOrumGQCD
	 fGm25WtT1yXjRv+uYbOn3ugVoWfaoNIlyYas/Hw0E0dK82akH9Zv0bawhv0GYTBTxH9um
	 2SFC8iBGN3V9k/yUTcJwfSf7AnSaOcRWjdSC1GIDqFYkNcl+qijFBrITfsWMJg+ALz3Go
	 gIrB61SyGKE91rewkeO2kp03uhtWphBKBQpL4IMfwIWI/tTZtGBw1TCUdUKUCHE1V3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7ZL867O;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C956606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 11:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C956606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7ZL867O
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f29820c39fso1718303b3a.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 03:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544623; x=1799149423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CDfnaNVXnuNlUs0yv1+og/MrOaL+4crTaU8wEKLSk4=;
        b=Q7ZL867OSDngyNjaCDbG4rGQTdm0HoICiVS/rpyNnFZQ9O1PEbHW4PxKQEJKh07Fxl
         xv1PKeEzv2HyVPXTLK15aZRPRcbcwVudqIDTZphx2C1egpQDKcwSuaDWxzP5eVa31rrg
         kXkB7cfIbxOg5TM32IP18Y5qmheWt89ppAJ997DDEs91HGOpcQwStPL21kXHulqlLms1
         bokRCpcLCB4RQLJsoqMHSqrVsIoPnSa35U9eBQZ765LkpstFJKgdZRbi4NDYlxd7OvRJ
         SQ8nNBzkdsLy7hyZMjgDJLGM+k4/io098BWmQQPgmmoItfVLodtN91TdK/6W9GI+dVYl
         5o3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544623; x=1799149423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CDfnaNVXnuNlUs0yv1+og/MrOaL+4crTaU8wEKLSk4=;
        b=JGS/c0HdAz/BZOBs7VWtj39iChR+OMbAxp4YaU2OIYBxBA2QMiTIC2lLCiQERM9l/x
         4vwdBKwxx8Dl9vKOytj/bF72b+1Vl20DnTX0wD3wfumXGVd3VLm6+Vx6m//I9QiQODOO
         dWLYD7vffx33CiVzPeAMsM59D+qXBYr5sp0N8rZWqdkZNn+YkUD7nxQeST1jHVZSPaJ0
         NdU+de7fZ68l+bXJqiYq9qtXhPpTjpopEDKKlvKUtLgz33pKJjnTPGXEH0CyloRqCRKx
         CoGd02pchByFOjx3Jslws3sdGH1cGRNysNhRuBqbD/SLxphAXuUfPvK3q060jHKGh7tn
         2y8g==
X-Gm-Message-State: AB4q+uH8ixGnrUdtCv3D/bxU+I6KT/IHh1epBFt/M81K+7vNFrA5Nj4s
	j//UsRqFOpRG2q+JCHcMT5YahVE4w/wU0oWvGZ5TgJLT+wiAAiGhM2eKgwoUGId5
X-Gm-Gg: AZFdTZeMtEex0OA9ACp9xQlOQ7RAKo2mXgEEeZ28un//Ea857Q8vdBzVkDEacwa8k1s
	UG6LA8g4gv+2G+UD1FFYcD0WTqLLId6jcB0urJr/a0mYGhf73RQ3SOxFTpX3eWsrX2ciTYv6JuD
	80GVCpFwPqMhuaNafDmMrZHyfw3BHRiDWF3FlhjMSYHS7JeOAAZdNkcqBzCScVOuP5tDZn/2r56
	vgGF0DOg8rooC4w/Emp5eLOB4Wg6nzR6HuBgoJEuPqsB4LBt08Uj0FSt1rs9x0udHFEiIV0NFn+
	80qpTVtzd6j5HKvKy3V5JjqTyL0yzhcSdnmlhSM74ctVtXjf31JdkNmC8oHvz353WDG1+3/xvq7
	hh2J/Ibe2HnsTXOKvrAOmk+a2lOaEyIE/wua0fQ3o3u1NWmOXft+js7nB5/IRtZHS6QAGQ0LmkA
	RNXg5x2lAsuNgoq+jMBclsXLBrh/J2+s9nu5smjIDBeg+NJ9c+AgDBs877UkOPZmXEnBVmaIngA
	RbIpQGuXtfQX0dWQoG2irHW2G3+l6fBDqV1zdJ5fTbTDhY6ZXwm9ExFZ4qkh7lTm0Auf2SIk1Yr
	0vLn2gtqhaCw8UrGToIflhhBEXBf6wJnffyHN9iaJ/azqmgzuFz16ycuLvb1VmLn8Y0WyaOPTL8
	=
X-Received: by 2002:a05:6a00:234b:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f274d8938dmr17119956b3a.34.1798544622457;
        Tue, 29 Dec 2026 03:43:42 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm22386063b3a.16.2026.12.29.03.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:42 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] block: split capacity change notification from set_capacity_and_notify()
Date: Tue, 29 Dec 2026 19:43:30 +0800
Message-ID: <20261229114331.694765-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261229114331.694765-1-zong.carry@gmail.com>
References: <20261229114331.694765-1-zong.carry@gmail.com>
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

set_capacity_and_notify() updates the gendisk capacity and then emits a
RESIZE=1 uevent via kobject_uevent_env(), which acquires
uevent_sock_mutex.  Drivers that must update the disk capacity while
the request queue is frozen (for example NVMe namespace revalidation,
which sets capacity to zero under blk_mq_freeze_queue() to block I/O on
unsupported metadata formats) cannot emit uevents before unfreezing
without creating a lock ordering inversion with fs_reclaim ->
q_usage_counter.

Split the logging and uevent notification out of
set_capacity_and_notify() into a new exported helper,
disk_notify_capacity_change(), so callers can update the capacity with
set_capacity() while the queue is frozen and emit the resize
notification after blk_mq_unfreeze_queue().
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 block/genhd.c          | 39 +++++++++++++++++++++++++++++----------
 include/linux/blkdev.h |  2 ++
 2 files changed, 31 insertions(+), 10 deletions(-)

diff --git a/block/genhd.c b/block/genhd.c
index 251a5b07baff..f703c9d646de 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -69,39 +69,58 @@ void set_capacity(struct gendisk *disk, sector_t sectors)
 }
 EXPORT_SYMBOL(set_capacity);
 
-/*
- * Set disk capacity and notify if the size is not currently zero and will not
- * be set to zero.  Returns true if a uevent was sent, otherwise false.
+/**
+ * disk_notify_capacity_change - log and announce a disk capacity change
+ * @disk: disk whose capacity was changed with set_capacity()
+ * @old_capacity: capacity before the change, in 512-byte sectors
+ * @new_capacity: capacity after the change, in 512-byte sectors
+ *
+ * Send a RESIZE=1 uevent unless the capacity changed from or to zero.  This
+ * may sleep and allocate memory with GFP_KERNEL, so it must not be called
+ * while the queue of @disk is frozen.
+ *
+ * Return: true if a uevent was sent, otherwise false.
  */
-bool set_capacity_and_notify(struct gendisk *disk, sector_t size)
+bool disk_notify_capacity_change(struct gendisk *disk, sector_t old_capacity,
+				 sector_t new_capacity)
 {
-	sector_t capacity = get_capacity(disk);
 	char *envp[] = { "RESIZE=1", NULL };
 
-	set_capacity(disk, size);
-
 	/*
 	 * Only print a message and send a uevent if the gendisk is user visible
 	 * and alive.  This avoids spamming the log and udev when setting the
 	 * initial capacity during probing.
 	 */
-	if (size == capacity ||
+	if (new_capacity == old_capacity ||
 	    !disk_live(disk) ||
 	    (disk->flags & GENHD_FL_HIDDEN))
 		return false;
 
 	pr_info_ratelimited("%s: detected capacity change from %lld to %lld\n",
-		disk->disk_name, capacity, size);
+		disk->disk_name, old_capacity, new_capacity);
 
 	/*
 	 * Historically we did not send a uevent for changes to/from an empty
 	 * device.
 	 */
-	if (!capacity || !size)
+	if (!old_capacity || !new_capacity)
 		return false;
 	kobject_uevent_env(&disk_to_dev(disk)->kobj, KOBJ_CHANGE, envp);
 	return true;
 }
+EXPORT_SYMBOL_GPL(disk_notify_capacity_change);
+
+/*
+ * Set disk capacity and notify if the size is not currently zero and will not
+ * be set to zero.  Returns true if a uevent was sent, otherwise false.
+ */
+bool set_capacity_and_notify(struct gendisk *disk, sector_t size)
+{
+	sector_t capacity = get_capacity(disk);
+
+	set_capacity(disk, size);
+	return disk_notify_capacity_change(disk, capacity, size);
+}
 EXPORT_SYMBOL_GPL(set_capacity_and_notify);
 
 static void part_stat_read_all(struct block_device *part,
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 888da05da931..0e2104c7f1d8 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -845,6 +845,8 @@ static inline bool bdev_read_only(struct block_device *bdev)
  */
 #define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> SECTOR_SHIFT)
 
+bool disk_notify_capacity_change(struct gendisk *disk, sector_t old_capacity,
+				 sector_t new_capacity);
 bool set_capacity_and_notify(struct gendisk *disk, sector_t size);
 void disk_force_media_change(struct gendisk *disk);
 void bdev_mark_dead(struct block_device *bdev, bool surprise);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.49.0

