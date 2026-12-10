Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898786;
	b=dDze55vRZLjpdHR0q3fZJwBO+0xxrXu5JD6i5ulipsQTlPlEgZAHQpfuLF7/pE3kYo34
	 wHhutya2qaBcGQwAqT6gPBdB79QsZtntF8Cr9KPzzRXukmGAxT7ScGcTnGykjGeRMgrR0
	 my5wt0niGeBDj0mhYU9XKG6pqOjYukwjitXTHrdKc37FlzRlZbbp9btlS0sCRbpR4j4W8
	 Ebc+oDyjPuBMUCPf3FnslJVs/U3TGUUG/7+UrDbz9seb1TmjO0WMdjX6pUlPSxSR+802K
	 JOuPU2tORT688PgdJblbyC/TYhzJ1O+HrPFpUizQ9dGxoGkLjOVtS0Xfst2cP2aW9Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898786;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dnn1WQqjIRG9nQIBFUfKUh65SMcDvMSJXs2vLbisM5Y=;
	b=tEhQOcbBuyeKIOfWr8ZJ/hAcGIApNdeYcXh/2FMw5yTZJ28AVVhFz2S6QKciJ8x0TgST
	 nFl3yx77KsFN3zyfGLIJyvQZ7rA0a3P/Q0nFvfB7LuelXBsskFKMw5jJIAWHqA8usYab3
	 055m3BfWs7E2uMFE2zPMJ8mNtWVybyqKubR3xS6w2pWVweMeqCWWFEGRTvmzaobhZJyRj
	 5bh0m3xPc/+v7KVY+fA/o92x33lGtlQ3v7J3oW/u5Kx+N1mUzdaaWN1XFaWDa0s2eCM0L
	 OXnPifKVtOmuv4aFPIn3eWfPGUfwg4jHOSF09ofZcsTwDt/5Q/VpbJ+GaUKmn6f9FHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="bOiLFdr/";
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C013E606A325;
	Thu, 10 Dec 2026 10:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C013E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=bOiLFdr/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=bOiLFdr/kQvckcEF+vMQ0J+n/c6Azrm4u32aT7xmNSgxdDeYeY6sFAw7dJlfEFvVkHy+eHmyoXCv1
	 z73QgMyVPpZ0/xvj7Csdr/Q0dDj5wtOCSmNlxeljdO/1ag27xYfU9KnPhwq2epk9XQ/8AYPW4ULm0R
	 Nh/X/gIcvFmWQtJI=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b1a7fd7195-a7f0a;
	Thu, 10 Dec 2026 18:32:55 +0800 (CST)
X-RM-TRANSID:2ee36b1a7fd7195-a7f0a
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b1a7fcae25-0a920;
	Thu, 10 Dec 2026 18:32:54 +0800 (CST)
X-RM-TRANSID:2eea6b1a7fcae25-0a920
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>,
	virtualization@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] virtio_blk: restore the cache mode after a device reset
Date: Thu, 10 Dec 2026 02:32:39 -0800
Message-ID: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

Writing to cache_type changes the wce config field of the device. The
reset on suspend or PCI function reset reverts it, but the queue limits
keep the mode the user set. After "write through" is set on a device that
defaults to writeback, the device is back in writeback mode on resume
while the block layer still sends no flushes, so fsync() returns success
for data that may only be in the host cache.

Write the mode from the queue limits back to the device before the queue
is restarted.

Found by code review. Tested in QEMU with s2idle and function reset:
before, a write and fsync() after resume reached a writeback device with
no flush; after, the device is in the mode set through cache_type.

Fixes: cd5d503862b0 ("virtio-blk: allow toggling host cache between writeback and writethrough")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
Tested on arm64 (TCG) only. Hibernation was not tested.

The issue was found with the help of an AI coding assistant.

 drivers/block/virtio_blk.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index 2b462005cdb6..8468c3f55f52 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -1688,14 +1688,20 @@ static int virtblk_freeze_priv(struct virtio_device *vdev)
 static int virtblk_restore_priv(struct virtio_device *vdev)
 {
 	struct virtio_blk *vblk = vdev->priv;
+	struct request_queue *q = vblk->disk->queue;
 	int ret;
 
 	ret = init_vq(vdev->priv);
 	if (ret)
 		return ret;
 
+	/* The reset reverted the cache mode set through cache_type. */
+	if (virtio_has_feature(vdev, VIRTIO_BLK_F_CONFIG_WCE))
+		virtio_cwrite8(vdev, offsetof(struct virtio_blk_config, wce),
+			       !!(q->limits.features & BLK_FEAT_WRITE_CACHE));
+
 	virtio_device_ready(vdev);
-	blk_mq_unquiesce_queue(vblk->disk->queue);
+	blk_mq_unquiesce_queue(q);
 
 	return 0;
 }

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.43.0



