Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458436;
	b=Z+HT8ehuWzNVEXAQx0jCWKlcSEh2wrghJHq0hpIvUeKNDHk4SABXLL49mTUyGuXJgwqH
	 rg0UBSw537tbpUtBxFG/pSTIqALVIE3pG8cDxUqXmmkRYf7ZEZAxZnsPS+HNvbajkiHS+
	 euxV9AMVOh/IPDoFTfBRwXP9nxK5CxmzKawJAuheT9MDf7zN7Yo+L1eF1X+lJzy1DJkpi
	 npPW41R9UsOP/S+PGnf3Su5WZS1q2gLmyMmR4uwkqbg3x6u/N0Y2ccO2/EnMXiKcXNWs3
	 CmiTA7FgSRLJLYW/YBTXGldqN103Awd3NO9sfJjRzgYunq7nBh81LV6DDXDloqZfNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458436;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=PF6ZQuDQtfb636onJwjlA8JliJyp/GGdTca9NLChpus=;
	b=YRhdFkE/nGleKfsFVYW7tMP74OH3tbOCzS7lG+qkPYuXOgro69eIC+wLY/MqMO+sh2Bd
	 l/l3BTXcE4RGDWYPHKISttGwIsMBCqgaJqQtUfmw8OU/7aJ+M5CmlnPsZVfQyB7KHkvqt
	 4bHqlDtd+JshqSiFE94yscYv8VVsbvDYAt7i2IkCS2siCf6bWZQdhfVh9E9He6uchgItc
	 Gml0bEw24/gx/zE9CoUOG1V0ZHdCcLNG1D4mFsvD2nZTymPthSwFJW08T3e7Sd8zLP31S
	 P542V1YAlZatQiQJ6S9nyBgze/WybmNJYzkN9EYgOhLPUTBBLMpX0zdYCBlnnX/kYhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AEwF6wUd;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57637606A321
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 22:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57637606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AEwF6wUd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797458435;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PF6ZQuDQtfb636onJwjlA8JliJyp/GGdTca9NLChpus=;
	b=AEwF6wUdCgnofmMCZso5Nu1GGWmQP3XOn1yBPi7BxdLnSjNn/djdwq6vDdco+WJuQ04mbe
	iKKWb5XFLQi9pB0QMyeOlbuk96CUHkQNO/MWMH5MPjbeXtxTTeov0O+YFJqtLNlC+TNiKN
	g4aGY8cRjNNEI+ckpkRSM49BNalywxw=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-517-nyduWPf4PPaABMzDa6RBUg-1; Wed,
 16 Dec 2026 22:00:31 +0000
X-MC-Unique: nyduWPf4PPaABMzDa6RBUg-1
X-Mimecast-MFC-AGG-ID: nyduWPf4PPaABMzDa6RBUg_1797458429
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 29D7819560B1;
	Wed, 16 Dec 2026 22:00:29 +0000 (UTC)
Received: from merkur.redhat.com (unknown [10.44.32.31])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6BCDF421;
	Wed, 16 Dec 2026 22:00:25 +0000 (UTC)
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
Subject: [RFC PATCH 3/3] virtio-blk: Support device_id and scsi_name
Date: Wed, 16 Dec 2026 23:00:02 +0100
Message-ID: <20261216220002.165095-4-kwolf@redhat.com>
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

VIRTIO_BLK_F_EXT_GET_ID enables access to two more (optional) identifier
types. If they are present on the device, add corresponding sysfs
properties to make them available in userspace.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 drivers/block/virtio_blk.c | 72 ++++++++++++++++++++++++++++++++------
 1 file changed, 61 insertions(+), 11 deletions(-)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index de7cecda494a..7996c988246c 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -809,9 +809,10 @@ static inline int virtblk_read_zoned_limits(struct virtio_blk *vblk,
 }
 #endif /* CONFIG_BLK_DEV_ZONED */
 
-/* return id (s/n) string for *disk to *id_str
+/* return id string for *disk to *id_str with '\0' at id_str[len]
  */
-static int virtblk_get_id(struct gendisk *disk, char *id_str, int len)
+static ssize_t virtblk_get_id(struct gendisk *disk, int id_type, char *id_str,
+			      int len)
 {
 	struct virtio_blk *vblk = disk->private_data;
 	struct request_queue *q = vblk->disk->queue;
@@ -819,6 +820,12 @@ static int virtblk_get_id(struct gendisk *disk, char *id_str, int len)
 	struct virtblk_req *vbr;
 	int err;
 
+	/* Unsupported? Make it empty. */
+	if (!len)
+		return 0;
+
+	id_str[len] = '\0';
+
 	req = blk_mq_alloc_request(q, REQ_OP_DRV_IN, 0);
 	if (IS_ERR(req))
 		return PTR_ERR(req);
@@ -826,7 +833,7 @@ static int virtblk_get_id(struct gendisk *disk, char *id_str, int len)
 	vbr = blk_mq_rq_to_pdu(req);
 	vbr->in_hdr_len = sizeof(vbr->in_hdr.status);
 	vbr->out_hdr.type = cpu_to_virtio32(vblk->vdev, VIRTIO_BLK_T_GET_ID);
-	vbr->out_hdr.sector = 0;
+	vbr->out_hdr.sector = cpu_to_virtio64(vblk->vdev, id_type);
 
 	err = blk_rq_map_kern(req, id_str, len, GFP_KERNEL);
 	if (err)
@@ -836,6 +843,8 @@ static int virtblk_get_id(struct gendisk *disk, char *id_str, int len)
 	err = blk_status_to_errno(virtblk_result(vbr->in_hdr.status));
 out:
 	blk_mq_free_request(req);
+	if (!err)
+		return strlen(id_str);
 	return err;
 }
 
@@ -914,14 +923,7 @@ static ssize_t serial_show(struct device *dev,
 		len = VIRTIO_BLK_ID_BYTES;
 	BUILD_BUG_ON(type_max(len) >= PAGE_SIZE);
 
-	/* Unsupported? Make it empty. */
-	if (!len)
-		return 0;
-
-	buf[len] = '\0';
-	err = virtblk_get_id(disk, buf, len);
-	if (!err)
-		return strlen(buf);
+	err = virtblk_get_id(disk, VIRTIO_BLK_ID_SERIAL, buf, len);
 
 	if (err == -EIO) /* Unsupported? Make it empty. */
 		return 0;
@@ -931,6 +933,38 @@ static ssize_t serial_show(struct device *dev,
 
 static DEVICE_ATTR_RO(serial);
 
+static ssize_t device_id_show(struct device *dev,
+			      struct device_attribute *attr, char *buf)
+{
+	struct gendisk *disk = dev_to_disk(dev);
+	struct virtio_blk *vblk = disk->private_data;
+	struct virtio_device *vdev = vblk->vdev;
+	u8 len;
+
+	virtio_cread(vdev, struct virtio_blk_config, device_id_len, &len);
+	BUILD_BUG_ON(type_max(len) >= PAGE_SIZE);
+
+	return virtblk_get_id(disk, VIRTIO_BLK_ID_DEVICE_ID, buf, len);
+}
+
+static DEVICE_ATTR_RO(device_id);
+
+static ssize_t scsi_name_show(struct device *dev,
+			      struct device_attribute *attr, char *buf)
+{
+	struct gendisk *disk = dev_to_disk(dev);
+	struct virtio_blk *vblk = disk->private_data;
+	struct virtio_device *vdev = vblk->vdev;
+	u8 len;
+
+	virtio_cread(vdev, struct virtio_blk_config, scsi_name_len, &len);
+	BUILD_BUG_ON(type_max(len) >= PAGE_SIZE);
+
+	return virtblk_get_id(disk, VIRTIO_BLK_ID_SCSI_NAME, buf, len);
+}
+
+static DEVICE_ATTR_RO(scsi_name);
+
 /* The queue's logical block size must be set before calling this */
 static void virtblk_update_capacity(struct virtio_blk *vblk, bool resize)
 {
@@ -1189,6 +1223,8 @@ static DEVICE_ATTR_RW(cache_type);
 static struct attribute *virtblk_attrs[] = {
 	&dev_attr_serial.attr,
 	&dev_attr_cache_type.attr,
+	&dev_attr_device_id.attr,
+	&dev_attr_scsi_name.attr,
 	NULL,
 };
 
@@ -1199,11 +1235,25 @@ static umode_t virtblk_attrs_are_visible(struct kobject *kobj,
 	struct gendisk *disk = dev_to_disk(dev);
 	struct virtio_blk *vblk = disk->private_data;
 	struct virtio_device *vdev = vblk->vdev;
+	u8 len;
 
 	if (a == &dev_attr_cache_type.attr &&
 	    !virtio_has_feature(vdev, VIRTIO_BLK_F_CONFIG_WCE))
 		return S_IRUGO;
 
+	if (a == &dev_attr_device_id.attr) {
+		virtio_cread(vdev, struct virtio_blk_config, device_id_len,
+			     &len);
+		if (!virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID) || !len)
+			return 0;
+	}
+	if (a == &dev_attr_scsi_name.attr) {
+		virtio_cread(vdev, struct virtio_blk_config, scsi_name_len,
+			     &len);
+		if (!virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID) || !len)
+			return 0;
+	}
+
 	return a->mode;
 }
 
-- 
2.56.1

