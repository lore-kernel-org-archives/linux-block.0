Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181443;
	b=Ayr9Vks5PKBgIEBPKmlOT6wd5vDJIuzLL8bQIikMWBG0mhtEY+YygfcyEQZ3YRIaNBPh
	 iOgBwJ2M/CnXF9YUD+GZ92zKvb7c+x6h/e8ny1puf+gqWkH+3fHZ3NWAedgZ/gDADJ8WV
	 6XQIyx1i7X9hkP1Ujl9+k9qGvlnvlysk2OZsnce1sdFFWGNeHvluFlXZD/BFNPgb9lguy
	 NHwKm05ZRftetfwLN44iq6+qSRRLZOfyU1hl0d5uMJFBkUZlN3VT7zdWaaQy57RwEWFbL
	 N8SDBWlBRVpDJV+byfTy6cCoEl1CHXLdLqHNl6XB6mgUR1sb0t3KYLm80ypMUnWYjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bbSxxNH8sArDHcuxohUCOAY1rFOSzDCQ4zlfJOJu/OA=;
	b=gHWjXlJt7wsK95kDXnGL3pgCjKGkrdNh+KoxSBAAMHGH5Tw9brHE77f9YCxQarcN7cFC
	 upLRHTT7U9eXdL88ykru9MMaqcJ/Oq7iCAiR+h6tV+LZ6R9oSTVmGU2b7oUGkl8AEXM8h
	 cncAEWpXt/q67icRNAg86Y7bgP+P//qY3vBiAGHqZcwlWWK5+dl7L7lTUuZx9P/SDokS9
	 qXiTE1J3td96p/eqs2rwf36hyePvp2L8q4H33/5Ayl9rUT76t+EF9/CXc5mBTN+hP8Pgh
	 wzSLxXTx0SlsbjEgcPouEha3lgUejnA9ahj8WgFIPTlxjrRZOeTUevemOSdx3sn3Lpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bA8iXQfk;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609A660A3816
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 03:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609A660A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bA8iXQfk
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11141125f8f.2
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 19:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181442; x=1796786242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bbSxxNH8sArDHcuxohUCOAY1rFOSzDCQ4zlfJOJu/OA=;
        b=bA8iXQfk4ZXV2v3YSDUvRgiw+BPNxSg577zN7NS1JY6p9sAemrzwpAYGD6GuS/zFa4
         7Ya6v21ILiEndNbhFs036wpQali1ACmmwhI0fncJADCmfpVr8RsVTM2GY11OLj5ZZT9v
         yNtMf3kd3nB48nk52zI89HD3QS/vFfq0GNdRI84Al8dGRGGY6G3+B3byC9DXRmeAUEYN
         zkIKB/e5Y2baMZJlTiMTf8Dnv9dEIYusihYVQQQrOhhtADeFt/R+i7FxnRb1K7IjwWKv
         t2flmJhtLmcLBM8xDhlVJAW0C5pU0aAqhxBm2HIa4CjhiE73RL+yXI1JXLVUhfVI+taa
         kbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181442; x=1796786242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bbSxxNH8sArDHcuxohUCOAY1rFOSzDCQ4zlfJOJu/OA=;
        b=M69xlLGe8kLYYZ3HYaKQ+FmkXv7QPXGSgxrul4lVbSBTza4tH0URaggRS64sn40Ebj
         7BtPlmHhJ2r3fNLkunqHnsUdLpfLsW2Ys3iBFMlL2oAI17FJ7qyMwqnMlMHd4MnEYZ+1
         JWdLsUTCfkQ+clMxJfArUpKugqhUTwtEHV2lrXpiYqn3wsmCGcGKdLgIwsQ5EvPFNr1x
         GhPz5gewyHIAYTbAd3R6XLMFvICt5WWK1Oucg0h8wUaz1teKV8eyWEmdoa/SlcRDl5xl
         00Fy2E6ZHvfi1yYovPSyujjD84EZaVq/tvNW3xLg+PoViLAgqJqgyDVwmFxA6iBU4GT5
         Snng==
X-Forwarded-Encrypted: i=1; AL+hErG65Esv//Bo5fbHXj+JZiKBEXnMwL8u2K30cOF1vZrBCsU0u5DhZFNjcIztRsPBR1xTM6Ay0A1qNnLWzA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CpAvKIJtAUTS5v02l7UkWnaQsDvDtvw0QZlg8y1GXehlLaEVt
	5RSnI8u+WzA1c/cRqck0T+lrHXnCnYpaQOqnYL8kPCkMugbDcTKeFrg1
X-Gm-Gg: AZFdTZciupNiSiiJ9fnNRwFsYc3lCWzScHr5t/uNs2LeymjMabg79bVnp6Hdup3C0fq
	nkemufzXTvIQkE87HFhDBgFkPAOqy6oXKEQdYwuTg5migb3WqqMJ9vW02RlqeVo5RsTEOLQbRvz
	f7TLkc8ooxbhjdgPkOaXt6mQbQ463YkBNn1nz5KuFsuM5zC1/TlALXx2duAZcA1naoATWYSb+9H
	zy/1BYPyUR/bfYkwRpqxRWML0sZaTIydDyYlS4Ewxmx2iaM2KkIZKI1YmoKxOeX+FN0MopCq53m
	p0JiUxnsxF5tMkTRxlSRyujcmHpy692GrGtWEWGkZPjivncORdjAg2OIRxywAj72Mg2ul8PHuvn
	/ivTUNtLqeZs5vH8PKwLDRIH27c5IaejHA74riC8a3OUFn7XI/K6FZ3H+4y15+gjxbgPNktMJoa
	Tbk3ajLelcErRaw6dP5zdReekyp611h31510QOse5TIzMOdriiTSdEshliR5uC1QJsUknOAESCr
	zib26su/gyATa7/1lDZsCqazNHMK0uh53h956lDM89QFasqUgauR7JP0SH8hlkHh0MpTtT/O2Q0
	RFrcNL5/qeB7tGCvCeGsxdsK1Tl4xwueY0mr3A==
X-Received: by 2002:a05:6000:4545:b0:492:dddc:64df with SMTP id ffacd0b85a97d-4abb400bcbemr47998521f8f.16.1796181441711;
        Tue, 01 Dec 2026 19:17:21 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:20 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Jens Axboe <axboe@kernel.dk>,
	David Hildenbrand <david@kernel.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Christian Schoenebeck <linux_oss@crudebyte.com>,
	virtualization@lists.linux.dev,
	linux-block@vger.kernel.org,
	v9fs@lists.linux.dev
Subject: [RFC PATCH v2 11/13] virtio: Handle boot-time PAGE_SIZE in balloon, blk and 9p transport
Date: Wed,  2 Dec 2026 03:16:32 +0000
Message-ID: <20261202031647.1690622-12-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant.

- virtio_blk: check the serial_show() buffer size against PAGE_SIZE_MIN.
- virtio_balloon: check PAGE_SHIFT_MIN in page_to_balloon_pfn(), and
  compare the new VIRTIO_BALLOON_PAGES_PER_PAGE_MAX, based on
  PAGE_SIZE_MAX, with VIRTIO_BALLOON_ARRAY_PFNS_MAX in set_page_pfns().
  Select the free page reporting order of 5 with a run-time
  PAGE_SIZE == SZ_64K test on arm64, instead of
  CONFIG_ARM64_64K_PAGES.
- 9p: define p9_virtio_trans with DEFINE_GLOBAL_PAGE_SIZE_VAR() so that
  it is initialised at boot.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/virtio_blk.c      |  2 +-
 drivers/virtio/virtio_balloon.c | 10 ++++++----
 net/9p/trans_virtio.c           |  4 ++--
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index 2b462005cdb6..c1b26c60ccfb 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -904,7 +904,7 @@ static ssize_t serial_show(struct device *dev,
 	int err;
 
 	/* sysfs gives us a PAGE_SIZE buffer */
-	BUILD_BUG_ON(PAGE_SIZE < VIRTIO_BLK_ID_BYTES);
+	BUILD_BUG_ON(PAGE_SIZE_MIN < VIRTIO_BLK_ID_BYTES);
 
 	buf[VIRTIO_BLK_ID_BYTES] = '\0';
 	err = virtblk_get_id(disk, buf);
diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index 8c1b47ec17a2..a2c9429586fb 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -26,6 +26,7 @@
  * page units.
  */
 #define VIRTIO_BALLOON_PAGES_PER_PAGE (unsigned int)(PAGE_SIZE >> VIRTIO_BALLOON_PFN_SHIFT)
+#define VIRTIO_BALLOON_PAGES_PER_PAGE_MAX (unsigned int)(PAGE_SIZE_MAX >> VIRTIO_BALLOON_PFN_SHIFT)
 #define VIRTIO_BALLOON_ARRAY_PFNS_MAX 256
 /* Maximum number of (4k) pages to deflate on OOM notifications. */
 #define VIRTIO_BALLOON_OOM_NR_PAGES 256
@@ -139,7 +140,7 @@ static u32 page_to_balloon_pfn(struct page *page)
 {
 	unsigned long pfn = page_to_pfn(page);
 
-	BUILD_BUG_ON(PAGE_SHIFT < VIRTIO_BALLOON_PFN_SHIFT);
+	BUILD_BUG_ON(PAGE_SHIFT_MIN < VIRTIO_BALLOON_PFN_SHIFT);
 	/* Convert pfn from Linux page size to balloon page size. */
 	return pfn * VIRTIO_BALLOON_PAGES_PER_PAGE;
 }
@@ -231,7 +232,7 @@ static void set_page_pfns(struct virtio_balloon *vb,
 {
 	unsigned int i;
 
-	BUILD_BUG_ON(VIRTIO_BALLOON_PAGES_PER_PAGE > VIRTIO_BALLOON_ARRAY_PFNS_MAX);
+	BUILD_BUG_ON(VIRTIO_BALLOON_PAGES_PER_PAGE_MAX > VIRTIO_BALLOON_ARRAY_PFNS_MAX);
 
 	/*
 	 * Set balloon pfns pointing at this page.
@@ -1040,8 +1041,9 @@ static int virtballoon_probe(struct virtio_device *vdev)
 		 * host's base page size. However, it needs more work to report
 		 * that value. The hard-coded order would be fine currently.
 		 */
-#if defined(CONFIG_ARM64) && defined(CONFIG_ARM64_64K_PAGES)
-		vb->pr_dev_info.order = 5;
+#if defined(CONFIG_ARM64)
+		if (PAGE_SIZE == SZ_64K)
+			vb->pr_dev_info.order = 5;
 #endif
 
 		vb->pr_dev_info.capacity = capacity;
diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf67..181ed87f703f 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -795,7 +795,7 @@ static struct virtio_driver p9_virtio_drv = {
 	.remove		= p9_virtio_remove,
 };
 
-static struct p9_trans_module p9_virtio_trans = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct p9_trans_module, p9_virtio_trans, {
 	.name = "virtio",
 	.create = p9_virtio_create,
 	.close = p9_virtio_close,
@@ -814,7 +814,7 @@ static struct p9_trans_module p9_virtio_trans = {
 	.def = true,
 	.supports_vmalloc = false,
 	.owner = THIS_MODULE,
-};
+});
 
 /* The standard init function */
 static int __init p9_virtio_init(void)
