Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458433;
	b=Nyf4mKsLHkOl5rOJKcs7Rtog9xdlKjc+yv3rst5qdo8wPSTkdfni+7Whis4R6+SioK5U
	 7JqIRJ51ybEdEQ4Il6/R+eQ2Wpfjq/Z8WN2ql9as1JVUZy585SF5fMGKb7km8C1NQARUt
	 +5qwdxp6LDZg/UvqDhrh8mfMCPgYvEva7TT4gwe7bJWX4DbhwthoeTdvatpQwSaxqqa+Q
	 lTkD8yQDkIcFFNeTIZ3LzlBJWIvRyB9cU6+XZ+rB3cILxaZee072HSjPS0vAa1uovKyqn
	 jsaYTkWofzHoaiRjz0mTmCPphtaqXqG5grfBpjV4MvFgEo7U2x2CH3WQcDxmBGQxguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458433;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Zld2qd6TBPxJPu/SNAIV9cP5hGeE7E4G56dcmE+NhFk=;
	b=KGme6Ni/J9GpK/HkcQk60u4DYPPZGjwKc7dlU83e5U+FV8ttyCAIglB4npo+Q/jr7e7y
	 rdiYsxEmtrxtgtsuvhoy4DE996gnBYDSL54UcNCQr0QpPUxm/cnXnrBPeAyGBMnkKnpbA
	 Ry9stfUxgjG7p6AK/iFCaijJD4Ng7a0dS75h3ymNnaOVvWxY85tvAE5fX/9R3yVPryTXy
	 SDRDgZk8gXBBnAkoKybCiuBI3Ynq2BpshEWtqGLyMW0HBrh/RhVqJFIZ8tYeq5glTcpse
	 RNqjC/XuPrlIksIPoB+gfKoRkWzibJ1Tx5XYSTpIFx/f0dQYW7yMQQp+Fmv/MVSEqeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KBDeUGIR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AF3606A320
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 22:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AF3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KBDeUGIR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797458432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zld2qd6TBPxJPu/SNAIV9cP5hGeE7E4G56dcmE+NhFk=;
	b=KBDeUGIRHGyJ6ULk3UQtKVQcdABvwXXJ/wMgqwXOShOSB0fgZjSY3WFOtAZNKs7OxniZP1
	41IcaZJKhlU91z4ROrePC3BAUaHKIyoiQBfbTvk6dIrmu385C3YXRfHQ5pH7Avi0RA6J2U
	Tg4BnvZT+QdojXIaqpuCFNYFetzCSDY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-374-BMYt5OFIOlaaOQcZCHcjrQ-1; Wed,
 16 Dec 2026 22:00:27 +0000
X-MC-Unique: BMYt5OFIOlaaOQcZCHcjrQ-1
X-Mimecast-MFC-AGG-ID: BMYt5OFIOlaaOQcZCHcjrQ_1797458425
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E58601956040;
	Wed, 16 Dec 2026 22:00:24 +0000 (UTC)
Received: from merkur.redhat.com (unknown [10.44.32.31])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 07DC5436;
	Wed, 16 Dec 2026 22:00:20 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: virtualization@lists.linux.dev
Cc: kwolf@redhat.com,
	mst@redhat.com,
	jasowangio@gmail.com,
	pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	rjones@redhat.com,
	borntraeger@linux.ibm.com,
	manos.pitsidianakis@linaro.org,
	xuanzhuo@linux.alibaba.com,
	axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [RFC PATCH 2/3] virtio-blk: Support long serials
Date: Wed, 16 Dec 2026 23:00:01 +0100
Message-ID: <20261216220002.165095-3-kwolf@redhat.com>
In-Reply-To: <20261216220002.165095-1-kwolf@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Enabling VIRTIO_BLK_F_EXT_GET_ID allows us to get serials that are
longer than 20 characters. Because serial_len is a __u8, we have a
natural limit of 255 bytes plus NUL terminator, which still easily fits
in a page.

With VIRTIO_BLK_F_EXT_GET_ID, the existing path for an unavailable
serial doesn't work any more (it would return VIRTIO_BLK_S_UNSUPP now if
a zero size request didn't already return -EINVAL earlier), but
serial_len == 0 can be checked to catch this case and still return an
empty string.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 drivers/block/virtio_blk.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index 2b462005cdb6..de7cecda494a 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -811,7 +811,7 @@ static inline int virtblk_read_zoned_limits(struct virtio_blk *vblk,
 
 /* return id (s/n) string for *disk to *id_str
  */
-static int virtblk_get_id(struct gendisk *disk, char *id_str)
+static int virtblk_get_id(struct gendisk *disk, char *id_str, int len)
 {
 	struct virtio_blk *vblk = disk->private_data;
 	struct request_queue *q = vblk->disk->queue;
@@ -828,7 +828,7 @@ static int virtblk_get_id(struct gendisk *disk, char *id_str)
 	vbr->out_hdr.type = cpu_to_virtio32(vblk->vdev, VIRTIO_BLK_T_GET_ID);
 	vbr->out_hdr.sector = 0;
 
-	err = blk_rq_map_kern(req, id_str, VIRTIO_BLK_ID_BYTES, GFP_KERNEL);
+	err = blk_rq_map_kern(req, id_str, len, GFP_KERNEL);
 	if (err)
 		goto out;
 
@@ -901,13 +901,25 @@ static ssize_t serial_show(struct device *dev,
 			   struct device_attribute *attr, char *buf)
 {
 	struct gendisk *disk = dev_to_disk(dev);
+	struct virtio_blk *vblk = disk->private_data;
+	struct virtio_device *vdev = vblk->vdev;
+	u8 len;
 	int err;
 
 	/* sysfs gives us a PAGE_SIZE buffer */
-	BUILD_BUG_ON(PAGE_SIZE < VIRTIO_BLK_ID_BYTES);
+	if (virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID))
+		virtio_cread(vdev, struct virtio_blk_config, serial_len,
+			     &len);
+	else
+		len = VIRTIO_BLK_ID_BYTES;
+	BUILD_BUG_ON(type_max(len) >= PAGE_SIZE);
+
+	/* Unsupported? Make it empty. */
+	if (!len)
+		return 0;
 
-	buf[VIRTIO_BLK_ID_BYTES] = '\0';
-	err = virtblk_get_id(disk, buf);
+	buf[len] = '\0';
+	err = virtblk_get_id(disk, buf, len);
 	if (!err)
 		return strlen(buf);
 
@@ -1740,7 +1752,7 @@ static unsigned int features[] = {
 	VIRTIO_BLK_F_RO, VIRTIO_BLK_F_BLK_SIZE,
 	VIRTIO_BLK_F_FLUSH, VIRTIO_BLK_F_TOPOLOGY, VIRTIO_BLK_F_CONFIG_WCE,
 	VIRTIO_BLK_F_MQ, VIRTIO_BLK_F_DISCARD, VIRTIO_BLK_F_WRITE_ZEROES,
-	VIRTIO_BLK_F_SECURE_ERASE, VIRTIO_BLK_F_ZONED,
+	VIRTIO_BLK_F_SECURE_ERASE, VIRTIO_BLK_F_ZONED, VIRTIO_BLK_F_EXT_GET_ID,
 };
 
 static struct virtio_driver virtio_blk = {
-- 
2.56.1

