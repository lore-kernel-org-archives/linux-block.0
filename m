Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798497400;
	b=QqwJk6JXMiJUrSDtUq2O/5mNHYiPbDs6nRrpKn77BqTg4YJRQ6McEYJcN4ucOngS/Dht
	 8NJQSvrTJrDadTzB3GKVc/nupsRsp0pLBJxFjnoj4eByNND0fJ9n9wao/QgfzMSPLjIWe
	 yJIE94jaJGfFVKy3hE1SRV+pBgWPnokknXkfBUD8dUTEltdJvwE7uVHZGJMIBNxhr/rTF
	 ji3ZnkQeEmNts5jRUtB7ELIrVTVDGr++BJbSbfGCCAs4b/tjEOs/1f1pZQ/xEnW5Dh51W
	 pI0oCGy90bVbsPwN07TQvCVc6YpJ5JhBIrHhJ62zyb/LALiSi3SfsSUGtQ5x4Y+oZ6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497400;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+wRNCVwbFl2C9lPIeqnLuXAnULpbIuxrMbvrkjZFVNE=;
	b=bw3JM+iax3/af1AMTTGmqAYy7Lusf/qE6B+ipyXTjdSnMUrvOw/yD0CM8v0VXnaU3jbA
	 ktT6MfDWNfByWM74AjCdA0Oz4pExYlnMHYgOnlHv78WufE6o2dRF4pBgk3cm0gPYnJWTZ
	 BDWdV6UOcb2skvuvwN4/NlmkL+AMyQxmg1ZCC2fxACQnAVueNEvUhDT56rJ9M5tzZxMOR
	 vIhpCmAn9pvbUaxAKglms0+C/DUtcwLHWVF48wj2CXsz7fKD0g3x/4SCLiXEhQkHPQ3Z+
	 qNfibHkGg6tPiepAWvdMxGlvEHfYnlHY1+KsC5ZftS3HIJvv+wFmy7/ajdJPV4rW+vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgoBIsTD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D827D606A68C
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgoBIsTD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798497400;
	b=PuX06EMB8Kld9WqbR6adCJP87Bt98u8i+MMOJa2F/PygPOBlVzZjRbzwmUtl21HhdoZ6
	 uLW2iiVHGGzOqt4r4/XRtV+fKQTPUhi23gxhUc576qYhjPIkMf7+CZX99BDZHFsApIBH7
	 nBasdOd1BqMAay1fiOi7GdOpMU5W8EpDtTJrkEvjvyXcN4b7LXoRqXqk28HdCbZXY6yBa
	 Gph6NfPWHp1+RHS5KC3utTrb6bPvHZV9NZD9v0ZzBrbJDoDzWwjwd/ZbpFen9FMJMonhM
	 So18EEP5mKCXZTS8xctfZuhMxrwER5NVhu9kuYHMvbHgvBETQAaQPEgDNtT5I/XgqAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798497400;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+wRNCVwbFl2C9lPIeqnLuXAnULpbIuxrMbvrkjZFVNE=;
	b=S7GrrUJ/1AjP/PiUCeRsb7zTs0wACLxJbCvSOgYD0dnip6Dgdrb3ZAWjU/rJ2HUx4TOE
	 Qr3GDB1Ey6TFK+tEPODgbwh4MnlCRY8bdpR4VFS0E9taCF8yv/aD7lIULnkbF392v6oS7
	 EJhHbgDK2+9x64zjZYQHhZvO0UEO09hT4Pxnck0CkxPeD/Y+Yrz1atoB5XwmV0D7b17y5
	 oj5AouGlHr0vr/V+b9T3UnFVbbmfOh2vLaEqMa9YOej2vd3VVCbk1wl414k7wD1IhekYi
	 cBU/bfg0yo4SvLXD+5IZ7RqrofSqknTJMUOc+XkZNOC9z6cJRJ4+n4gkbnm4zzApNRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 124E51F000DC;
	Mon, 28 Dec 2026 22:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497400;
	bh=+wRNCVwbFl2C9lPIeqnLuXAnULpbIuxrMbvrkjZFVNE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZgoBIsTDOc8zpXZu+xnf0wI46QCeCj+FbpFLElhZZOa7n6dsZ2xm1i/fH/8Q/Ihzh
	 D2SJa75rtmuLU2o87IYkKEdR2FCQ+xcxlVQrQyHux71K+wowR5CKV3vKyaIY20ek5J
	 FNNN7/Moay5kxTv7+8bj8mfjU62IsX51bcVvNZNxrOlH8YWF4UtQdwPcbyQpMYNpN+
	 t6Zx4dPu5xX8sl4OdW1PBAKZZE3cWmodR/mAjA+1nCBzuJy0TpylM3OI6E4jGo0lam
	 MZzmfwLt/u5O+OUXBwXk+Nl/O/R78wr361SACdUeccY7F1AgFMzjrskX/LnIp6ySUt
	 Truy0xhWmRdUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94930584C2;
	Mon, 28 Dec 2026 22:36:39 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 23:36:36 +0100
Subject: [PATCH v2 1/2] null_blk: skip holes in uncached discards
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-submit-null-blk-storage-efficiency-v2-1-23a999e942fa@gmail.com>
References: <20261228-submit-null-blk-storage-efficiency-v2-0-23a999e942fa@gmail.com>
In-Reply-To: <20261228-submit-null-blk-storage-efficiency-v2-0-23a999e942fa@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>, 
 Christoph Hellwig <hch@infradead.org>, Chung-Wei Lan <zwwe1f@gmail.com>, 
 Bin Luo <luob87709@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798497398; l=2418;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=LJWy+NtXM0oNJla4iU9JqTSi8Wz1uQN+FksiEpnUswk=;
 b=zgAOqWYexyzRE9WHOAPActd/LttN+EOPHMnkAm6Po+1Qs27RwpPIwqw7HbPJJu/1gs5TJIM/5
 8DjxHSAB0NyBKy1Ojkwk2swGKkPmK1PF+hMT+XHfmemaSUU9RzQMMo4
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

A 512 MiB discard with 512-byte logical blocks does a million
XArray lookups under the storage lock even if most of the range
is empty.

Walk the populated pages with xa_for_each_range() and clear the
discarded bits once per page. Limit this to uncached devices with
512-byte blocks, where each sector has a validity bit. Keep the
per-block loop for larger blocks and for cache invalidation.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 drivers/block/null_blk/main.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index 4ab89085eb8ddd..7e36195a327bfa 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1206,8 +1206,8 @@ static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
 	}
 }
 
-blk_status_t null_handle_discard(struct nullb_device *dev,
-				 sector_t sector, sector_t nr_sectors)
+static blk_status_t null_discard_sectors(struct nullb_device *dev,
+					 sector_t sector, sector_t nr_sectors)
 {
 	struct nullb *nullb = dev->nullb;
 	size_t n = nr_sectors << SECTOR_SHIFT;
@@ -1227,6 +1227,36 @@ blk_status_t null_handle_discard(struct nullb_device *dev,
 	return BLK_STS_OK;
 }
 
+blk_status_t null_handle_discard(struct nullb_device *dev,
+				 sector_t sector, sector_t nr_sectors)
+{
+	sector_t end = sector + nr_sectors;
+	struct nullb_page *page;
+	unsigned long index;
+
+	if (null_cache_active(dev->nullb) || dev->blocksize != SECTOR_SIZE ||
+	    !nr_sectors || nr_sectors > SIZE_MAX >> SECTOR_SHIFT ||
+	    (end - 1) >> PAGE_SECTORS_SHIFT > ULONG_MAX)
+		return null_discard_sectors(dev, sector, nr_sectors);
+
+	spin_lock_irq(&dev->nullb->lock);
+	xa_for_each_range(&dev->data, index, page, sector >> PAGE_SECTORS_SHIFT,
+			  (end - 1) >> PAGE_SECTORS_SHIFT) {
+		sector_t start = (sector_t)index << PAGE_SECTORS_SHIFT;
+		unsigned int first = max(sector, start) - start;
+		unsigned int last = min_t(sector_t, end - start, PAGE_SECTORS);
+
+		bitmap_clear(page->bitmap, first, last - first);
+		if (null_page_empty(page)) {
+			xa_erase(&dev->data, index);
+			null_free_page(page);
+		}
+	}
+	spin_unlock_irq(&dev->nullb->lock);
+
+	return BLK_STS_OK;
+}
+
 static blk_status_t null_handle_flush(struct nullb *nullb)
 {
 	int err;

-- 
2.98.0


