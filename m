Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972876;
	b=Ryvg1ZVv+7ilH7rTHbYD3zrIWJ0x6IJp/S3nGFP9TrACxGZ75kNSoXUf/Yl0PQJbfIiV
	 nMzQGy3/n/0tnO7DJ5MZ/u/NS0RXy8xFjwJRCwlEvxY1ETY94Fh10WXlvCSVnGXA2iPr3
	 HV+dM3km+eDJEUxPkpRqGwfE4w0Do+1M1S9Upu6d/jktiT0hAXC3uOhEOqQYH4lzXphWl
	 7b/oDlaoOQR2xo3XbFKOF8FhzucieI1ewUWdQFVd854zitUcktttIZWv9ZKo+TG10h99d
	 rPXi3x3nEzkLDTwnhZf7Jo8wqAl2SKWS9FiVE5JWYp2ZfvNRW3eT2Qd05gAX8MDRV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972876;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Cba8fS/ZVsj+QyvAYm2ReLCTwOe+j7JjbC25csY6/oU=;
	b=WUg6PKAodp4Tub3oPLP6skegQ2sFPBNe1uZxtx85Ubs4bJBX+Gb9bPUSDk9mb02aZ3Kz
	 1ZwBI8mtmkNpI4HfHkA90GrqATgb/FWPeQU3P6mlJWPOv67nO7zjN7JcUtDC2Od2nBAow
	 1aECXO5Uf1xTdS7LqYKjIP0u0G8iGQQI9mNEZofQ0T4d+uSciQziXUSqtIvMKNIg0b7L4
	 Aob/eg7U800SJbT/bZv9YsWuRDl/cqs0VYMt7JuLVaEmwAeDFU7ctZllaOekUc8yJ3dB9
	 A7DusATCebUz3CdcukPG1cV7hq0OHmOmqZizqahRZjY7RbGAmXB1aNyvBMBieweoVMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h1coSg4C;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E09606A6AD
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E09606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h1coSg4C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796972876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cba8fS/ZVsj+QyvAYm2ReLCTwOe+j7JjbC25csY6/oU=;
	b=h1coSg4Cj7XFaU0eHV0zYjI+HgS/3I/R6W9QIR6joymivPVljhLyc8Z2usXwsnjiIlRph7
	74Pkp4rkwulUeMfqEIkf8GTe34TC0zAL/bGZ59gI3oU3cKBHJn/J2wJUyi7ivor9n+9iD3
	iH+GoJaVf57g+qndiyVMtwj6Sl5iEBc=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-595-NeEYs76uOFeAkBd8Zr3ndg-1; Fri,
 11 Dec 2026 07:07:52 +0000
X-MC-Unique: NeEYs76uOFeAkBd8Zr3ndg-1
X-Mimecast-MFC-AGG-ID: NeEYs76uOFeAkBd8Zr3ndg_1796972871
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AD0F1195609F;
	Fri, 11 Dec 2026 07:07:51 +0000 (UTC)
Received: from desktop (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EF201420;
	Fri, 11 Dec 2026 07:07:48 +0000 (UTC)
From: Alberto Faria <afaria@redhat.com>
To: linux-block@vger.kernel.org
Cc: Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>,
	Paolo Bonzini <pbonzini@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev,
	Alberto Faria <afaria@redhat.com>
Subject: [PATCH v4 2/2] vdpa_sim_blk: add support for FUA writes
Date: Fri, 11 Dec 2026 07:07:40 +0000
Message-ID: <20261211070740.318433-3-afaria@redhat.com>
In-Reply-To: <20261211070740.318433-1-afaria@redhat.com>
References: <20261211070740.318433-1-afaria@redhat.com>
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

Expose VIRTIO_BLK_F_REQ_FLAGS and VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA to
drivers. The simulator is a ramdisk, so it handles FUA and non-FUA
writes in the same way.

Signed-off-by: Alberto Faria <afaria@redhat.com>
---
 drivers/vdpa/vdpa_sim/vdpa_sim.c     | 15 ++++++++++++++-
 drivers/vdpa/vdpa_sim/vdpa_sim.h     |  1 +
 drivers/vdpa/vdpa_sim/vdpa_sim_blk.c | 14 +++++++++++++-
 3 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/vdpa/vdpa_sim/vdpa_sim.c b/drivers/vdpa/vdpa_sim/vdpa_sim.c
index 97d437d89524a..bec348d3dd7d1 100644
--- a/drivers/vdpa/vdpa_sim/vdpa_sim.c
+++ b/drivers/vdpa/vdpa_sim/vdpa_sim.c
@@ -198,7 +198,7 @@ struct vdpasim *vdpasim_create(struct vdpasim_dev_attr *dev_attr,
 	struct vdpa_device *vdpa;
 	struct vdpasim *vdpasim;
 	struct device *dev;
-	int i, ret = -ENOMEM;
+	int i, ret = -ENOMEM, ret2;
 
 	if (!dev_attr->alloc_size)
 		return ERR_PTR(-EINVAL);
@@ -209,6 +209,12 @@ struct vdpasim *vdpasim_create(struct vdpasim_dev_attr *dev_attr,
 		if (config->device_features &
 		    ~dev_attr->supported_features)
 			return ERR_PTR(-EINVAL);
+		if (dev_attr->validate_features) {
+			ret2 = dev_attr->validate_features(
+				config->device_features);
+			if (ret2)
+				return ERR_PTR(ret2);
+		}
 		dev_attr->supported_features =
 			config->device_features;
 	}
@@ -442,11 +448,18 @@ static u64 vdpasim_get_backend_features(const struct vdpa_device *vdpa)
 static int vdpasim_set_driver_features(struct vdpa_device *vdpa, u64 features)
 {
 	struct vdpasim *vdpasim = vdpa_to_sim(vdpa);
+	int ret;
 
 	/* DMA mapping must be done by driver */
 	if (!(features & (1ULL << VIRTIO_F_ACCESS_PLATFORM)))
 		return -EINVAL;
 
+	if (vdpasim->dev_attr.validate_features) {
+		ret = vdpasim->dev_attr.validate_features(features);
+		if (ret)
+			return ret;
+	}
+
 	vdpasim->features = features & vdpasim->dev_attr.supported_features;
 
 	return 0;
diff --git a/drivers/vdpa/vdpa_sim/vdpa_sim.h b/drivers/vdpa/vdpa_sim/vdpa_sim.h
index bb137e4797633..70890974b6e56 100644
--- a/drivers/vdpa/vdpa_sim/vdpa_sim.h
+++ b/drivers/vdpa/vdpa_sim/vdpa_sim.h
@@ -45,6 +45,7 @@ struct vdpasim_dev_attr {
 	u32 nas;
 
 	void (*work_fn)(struct vdpasim *vdpasim);
+	int (*validate_features)(u64 features);
 	void (*get_config)(struct vdpasim *vdpasim, void *config);
 	void (*set_config)(struct vdpasim *vdpasim, const void *config);
 	int (*get_stats)(struct vdpasim *vdpasim, u16 idx,
diff --git a/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c b/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c
index 4d3e36fb59d50..e0ed9eb729cf3 100644
--- a/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c
+++ b/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c
@@ -32,7 +32,9 @@
 				 (1ULL << VIRTIO_BLK_F_TOPOLOGY) | \
 				 (1ULL << VIRTIO_BLK_F_MQ)       | \
 				 (1ULL << VIRTIO_BLK_F_DISCARD)  | \
-				 (1ULL << VIRTIO_BLK_F_WRITE_ZEROES))
+				 (1ULL << VIRTIO_BLK_F_WRITE_ZEROES)  | \
+				 (1ULL << VIRTIO_BLK_F_REQ_FLAGS)  | \
+				 (1ULL << VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA))
 
 #define VDPASIM_BLK_CAPACITY	0x40000
 #define VDPASIM_BLK_SIZE_MAX	0x1000
@@ -371,6 +373,15 @@ static void vdpasim_blk_work(struct vdpasim *vdpasim)
 		vdpasim_schedule_work(vdpasim);
 }
 
+static int vdpasim_blk_validate_features(u64 features)
+{
+	if ((features & BIT_ULL(VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA)) &&
+	    !(features & BIT_ULL(VIRTIO_BLK_F_REQ_FLAGS)))
+		return -EINVAL;
+
+	return 0;
+}
+
 static void vdpasim_blk_get_config(struct vdpasim *vdpasim, void *config)
 {
 	struct virtio_blk_config *blk_config = config;
@@ -424,6 +435,7 @@ static int vdpasim_blk_dev_add(struct vdpa_mgmt_dev *mdev, const char *name,
 	dev_attr.nas = VDPASIM_BLK_AS_NUM;
 	dev_attr.alloc_size = sizeof(struct vdpasim_blk);
 	dev_attr.config_size = sizeof(struct virtio_blk_config);
+	dev_attr.validate_features = vdpasim_blk_validate_features;
 	dev_attr.get_config = vdpasim_blk_get_config;
 	dev_attr.work_fn = vdpasim_blk_work;
 	dev_attr.free = vdpasim_blk_free;
-- 
2.56.1

