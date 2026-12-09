Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798786;
	b=z/iNjamF8f/T6vtO9YR6aio4GpOm61V4v7E4qMd0DSSi954znlyXftAneAxDEql0ZEdC
	 9LAsjJF0VTs4MpMRuD7B6kcAFyv7UkjAnyTY7C+EGQU4qS0iNoqKu+FNy2fnOGvIJwAum
	 iIGPWw8KSTyoIUJJgIf3NxHB1e+Vse0yFAnyAJwp++9qk+zJ6mBnX63adZye3J581ArGb
	 G7tlytHPVlS/PDMkOBlWZIRNMLsgTSlmJEfv22/cRb98O6iBXdHW/8P5AcFs75tFoBRnK
	 ldklHWMqOgR9v3vg+rmQInwT8G0qs83nk02LA17ZgXSlIWeNCYS+ZqTi6gRtOKQLTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
	b=HsMBpqNd/hUrtRPD+/6HRTKhifeqDZuZxaxvdg6c/81OgRUFH5SsQAsO7F1hgH0FWD3v
	 1nhy1RSdyUftF+cjgnGKQO+JQo4pfqyjNKsvsFwA1pKopjlV6V5SJBjsY/L0Og/9bck1E
	 G3LQRs8es9Ndv+4S4NJkTAOue/ZF5w7b6fHrzJ0eEU86T9tIl7c8/k3CdBcxdDw9AReey
	 lpvu4pOEs/KOfVxxn+n6JZv+WCnrMEw9V0F6LDp9KipEaoj2lWaEAIqxSzqdjr7aZTuEH
	 kKtXSA9jzHFYorSNeLbZuyjZQO8Xamz43GeZHiRCkRJUC11jg/9vTXer6FXos1NExng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CFY2qkGF;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D44606A334
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 06:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D44606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CFY2qkGF
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f052ae3c86so2715995ad.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 22:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798785; x=1797403585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
        b=CFY2qkGFr+a7NTijLnCkfp1NbbegJwWPfUeMtLQ8c/t341hEsnCukiSNgT+lLC0pXg
         DHt/XSVOZ+zve29bbVAhdM5mLTeTFvqFJfBSEiWxSP2Askl6yit7N+gPMYR/RlGLuDCE
         qXkZAVu+fmlusiDeXzu/DyMY0nikdB1vJ9r04=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798785; x=1797403585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
        b=gJ2dmxaUp0lLMSRAdE/Dqch0dSnUKvE/qYYF3JaeBmUfN+rMVQCRh0wqVKt/gMu4gS
         IGUclpeWm0ipVPIGi2/fpyHmpA9fhCjZ4ErwtDDh7kFrgMmgLReji4OtmizNySBmaRZ+
         CPH8vSxrkWvPIkxHTvDNmNWPFqVQZV8pfpJVj8DDyncHT1VYWHxjiUCDk2hUMxamjuOQ
         WsuGYq5HusaRsCu7MccG9QqBR0XYWCdT/kosWJ/s9GGH7WzRJY1snD4+xL7QOdC/48zk
         L4nKJgBVnJPQX5BJAbikM2jPiIBqV4uU59YUZa5ibljOrfn5+7VBI9y/zQC/IzNWQR5H
         9OTQ==
X-Forwarded-Encrypted: i=1; AL+hErGzccbd6wX25DaiRMfQ3wpaSrwOHkUkQfthZBU9f1RHBgJO8c26IOXxqW4obadq3fckY3imz5FpJd9fFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFx2Z7VE4l2k7++sHg79NGBGHdRl2PNKZGDsaKipI7nkvNqmZcr
	R2LJJKnODKqfEG1FdkEPdIw0SRKFMBtyvvpwkBn2vpkRPyOoywbIpe8DieY7M5v5HQ==
X-Gm-Gg: AZFdTZe/DkL9/BJ6jLwLGHB3i9wtlLLggIDsPe7Qi/1RpRMVdOhggua5GHafuY5ruKx
	XuGppMxoMiIzgzuVxGOnN/Mai47d4OWpPaau2TUH1gvxs5q/g14SfUdVHq1K8UhZj3BQ23gcVr5
	ojwQhQ+vG0TdcUk72r/airr9D9qIkX5kDnY1ocyDHsmMT0EIYX+kNmTzaJTnoo15Bioj9GW/FQw
	qw5OAlsbzetU7sj4KCyJFuXAQbo81x5n2Qpj5aFICPMKj2f3+b+39W265a740/IhNQvIyVE5TPZ
	B15JRj1JBozQRFdWlEvDdaxsy2YFBxgd3Fxo+0zZAu3uyz88yoorfus/c++g02FaDVE51ZHFQzR
	/1Ixw9zOh9pjzPKl29TFACXzgfKIZCbFeqrHBuqEWhqnCb3Db/xbl7BtrRn6ilOx+0sFylrqtor
	S0OH3CEq8duwTzO/X0jY0vaFlHoXWWE7mjBNCXNTKPGpMv5wvjvNsvufpdOI6gQk/tdRTx7n35r
	yewsxHidd+ZUHkR1hhVDude2Sgbz80m7pqyL3dvfCfoj+TM6Ojf7XFR9PG8ry8BEKjfUfD9IDZg
	fyRsxaKbpQFm20OXVyIsawLqySVXFNjfHhzA0wkr/DxoXO5u8gb2nUUdd0/ZVyX7Y+vnKzYX8tl
	QpQR+mzf4NFOZ1gAp
X-Received: by 2002:a17:903:1986:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f42c57702fmr19454405ad.22.1796798784888;
        Tue, 08 Dec 2026 22:46:24 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:24 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 4/5] zram: add compact_threshold sysfs attribute
Date: Wed,  9 Dec 2026 15:45:41 +0900
Message-ID: <20261209064551.1637354-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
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

Add a per-device sysfs attribute, compact_threshold, to configure
zsmalloc's deferred compaction threshold percentage at runtime.  Also
disable deferred compaction in zram_meta_free() before bulk-freeing
slots so background compaction does not run during device teardown.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 Documentation/ABI/testing/sysfs-block-zram  |  9 +++++
 Documentation/admin-guide/blockdev/zram.rst |  2 ++
 drivers/block/zram/zram_drv.c               | 39 +++++++++++++++++++++
 drivers/block/zram/zram_drv.h               |  1 +
 4 files changed, 51 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/ABI/testing/sysfs-block-zram
index 1ea9018a627f..9b3041d71407 100644
--- a/Documentation/ABI/testing/sysfs-block-zram
+++ b/Documentation/ABI/testing/sysfs-block-zram
@@ -57,6 +57,15 @@ Description:
 		allocator zrm uses. The allocator moves some objects so that
 		it could free fragment space.
 
+What:		/sys/block/zram<id>/compact_threshold
+Date:		December 2026
+Contact:	Sergey Senozhatsky <senozhatsky@chromium.org>
+Description:
+		The compact_threshold file is read-write and specifies the
+		zsmalloc pool fragmentation percentage threshold for deferred
+		background compaction. Valid values are 0..99, where 0 disables
+		deferred compaction. Default is 5. Can be changed at runtime.
+
 What:		/sys/block/zram<id>/io_stat
 Date:		August 2015
 Contact:	Sergey Senozhatsky <sergey.senozhatsky@gmail.com>
diff --git a/Documentation/admin-guide/blockdev/zram.rst b/Documentation/admin-guide/blockdev/zram.rst
index db256c53b127..0c18b7fd144a 100644
--- a/Documentation/admin-guide/blockdev/zram.rst
+++ b/Documentation/admin-guide/blockdev/zram.rst
@@ -254,6 +254,8 @@ compressed_writeback	RW	show and set compressed writeback feature
 comp_algorithm    	RW	show and change the compression algorithm
 algorithm_params	WO	setup compression algorithm parameters
 compact           	WO	trigger memory compaction
+compact_threshold	RW	show and set fragmentation threshold (%) for
+				deferred background compaction
 debug_stat        	RO	this file is used for zram debugging purposes
 backing_dev	  	RW	set up backend storage for zram to write out
 idle		  	WO	mark allocated slot as idle
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0d585f01e7c2..87398c6bba90 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1971,6 +1971,37 @@ static ssize_t compact_store(struct device *dev, struct device_attribute *attr,
 	return len;
 }
 
+static ssize_t compact_threshold_show(struct device *dev,
+				      struct device_attribute *attr,
+				      char *buf)
+{
+	struct zram *zram = dev_to_zram(dev);
+	u32 val;
+
+	guard(rwsem_read)(&zram->dev_lock);
+	val = zram->compact_threshold;
+
+	return sysfs_emit(buf, "%u\n", val);
+}
+
+static ssize_t compact_threshold_store(struct device *dev,
+				       struct device_attribute *attr,
+				       const char *buf, size_t len)
+{
+	struct zram *zram = dev_to_zram(dev);
+	u32 val;
+
+	if (kstrtou32(buf, 10, &val) || val >= 100)
+		return -EINVAL;
+
+	guard(rwsem_write)(&zram->dev_lock);
+	if (init_done(zram))
+		zs_set_compact_threshold(zram->mem_pool, val);
+	zram->compact_threshold = val;
+
+	return len;
+}
+
 static ssize_t io_stat_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
@@ -2046,6 +2077,9 @@ static void zram_meta_free(struct zram *zram, u64 disksize)
 	if (!zram->table)
 		return;
 
+	/* Stop deferred compaction before bulk-freeing all slots */
+	zs_set_compact_threshold(zram->mem_pool, 0);
+
 	/* Free all pages that are still in this zram device */
 	for (index = 0; index < num_pages; index++)
 		slot_free(zram, index);
@@ -2071,6 +2105,7 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		zram->table = NULL;
 		return false;
 	}
+	zs_set_compact_threshold(zram->mem_pool, zram->compact_threshold);
 
 	if (!huge_class_size)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
@@ -2907,6 +2942,7 @@ static void zram_reset_device(struct zram *zram)
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 
 	set_capacity_and_notify(zram->disk, 0);
 	part_stat_set_all(zram->disk->part0, 0);
@@ -3050,6 +3086,7 @@ static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
 static DEVICE_ATTR_WO(compact);
+static DEVICE_ATTR_RW(compact_threshold);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
 static DEVICE_ATTR_WO(reset);
@@ -3077,6 +3114,7 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_initstate.attr,
 	&dev_attr_reset.attr,
 	&dev_attr_compact.attr,
+	&dev_attr_compact_threshold.attr,
 	&dev_attr_mem_limit.attr,
 	&dev_attr_mem_used_max.attr,
 	&dev_attr_idle.attr,
@@ -3155,6 +3193,7 @@ static int zram_add(void)
 	device_id = ret;
 
 	init_rwsem(&zram->dev_lock);
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_batch_size = 32;
 	zram->compressed_wb = false;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index bcf4280940a9..3abb1fb1cad8 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -144,6 +144,7 @@ struct zram {
 	 * the number of pages zram can consume for storing compressed data
 	 */
 	unsigned long limit_pages;
+	u32 compact_threshold;
 
 	struct zram_stats stats;
 	struct zram_pcpu_stats __percpu *pcpu_stats;
-- 
2.56.1.987.g2ec0ab4260-goog

