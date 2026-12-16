Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458426;
	b=4vIX38srJQgUBYYdnH6T3yV7n8VK6wL1Cn1X2Az9sf6jRBvvzeQsHNhTih0D88B1DS3U
	 d2lHorHyqeIrcS3UYVcvU1gFQersT9GOLvMI1MgNGDQXGSeQ4889sS+DdROvoF+DwZIql
	 rKjdUdpbvSKPiTfx4R7H5vTGtkdPt9et5lOsQAQKBIie3I/0KyyADonqQqrYiRHrUzk20
	 USmdLzBVdTo4L+I9mM0isexaowDLpB6Nt+2fHewQO9L5y8+9ySK+AKDeyJzCfT5Lx2TuF
	 2rg/Ph3YND3hz0TSRVo5a2lfUxOey75OAV2j2YL9FkQ9v27eseiaY3/DwmDZGZsuDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458426;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=NrSSpbbYqRE/VhmUX1gm/qXYql2mgBeUSvMxZZw15sw=;
	b=e+YvYsGeYy5A21X1Rhx3mJXjYq2Jpj0oDco2Dl4JOZAeaC6ikcNbQEx2gonKdjD3U4Vo
	 NFdtwTG9IY10pc9bREqBYRUK8N5uMZ63ZJPd+uTNZGyhUR6ifKoXLtGl51V9P1g/qr/SG
	 1R3pRsYZ6nRVKXP3qLA3hs2Q+nFho4bkiV/PUuBb+ouTEKwpCIqjLHGpJz8syJeLx8qPr
	 0uq3kRFJerp9pPf9VzOp/GjaTlrHICJXYHcgwVScg4LD2LTCWE1AdcxonspSSJrkyQfDK
	 VDnDPvTwSjBU0/crebpJ8k84OPSAf9js6GwaRLiM59XtZ4izMe9scvcQez3GbchbbHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QwqHh6sR;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE3F606A33B
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 22:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE3F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QwqHh6sR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797458424;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NrSSpbbYqRE/VhmUX1gm/qXYql2mgBeUSvMxZZw15sw=;
	b=QwqHh6sRoipHxyhXwcBIZEnNs1C7kJAshW78IJ1gG/chlLVuqGFNKlEHavO4OPvzn7r3Ea
	mTi+bP80URWMVIyUeMMp0eXj/sYhuf2lHplIljTpWuFimKGPxFbc7yV4C+iv8gknOdT8vQ
	BvoWGq4ME5M3HE86KUc/PiZC/SnF+eg=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-689-L2jbRefrP52eLbSoHXyjBg-1; Wed,
 16 Dec 2026 22:00:22 +0000
X-MC-Unique: L2jbRefrP52eLbSoHXyjBg-1
X-Mimecast-MFC-AGG-ID: L2jbRefrP52eLbSoHXyjBg_1797458420
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9A385180054E;
	Wed, 16 Dec 2026 22:00:20 +0000 (UTC)
Received: from merkur.redhat.com (unknown [10.44.32.31])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A28B2420;
	Wed, 16 Dec 2026 22:00:16 +0000 (UTC)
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
Subject: [RFC PATCH 1/3] virtio-blk: Update header for VIRTIO_BLK_F_EXT_GET_ID
Date: Wed, 16 Dec 2026 23:00:00 +0100
Message-ID: <20261216220002.165095-2-kwolf@redhat.com>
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

Add the definitions that were added to the virtio spec for
VIRTIO_BLK_F_EXT_GET_ID.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 include/uapi/linux/virtio_blk.h | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/virtio_blk.h b/include/uapi/linux/virtio_blk.h
index 3744e4da1b2a..2b1ad857fa0d 100644
--- a/include/uapi/linux/virtio_blk.h
+++ b/include/uapi/linux/virtio_blk.h
@@ -42,6 +42,7 @@
 #define VIRTIO_BLK_F_WRITE_ZEROES	14	/* WRITE ZEROES is supported */
 #define VIRTIO_BLK_F_SECURE_ERASE	16 /* Secure Erase is supported */
 #define VIRTIO_BLK_F_ZONED		17	/* Zoned block device */
+#define VIRTIO_BLK_F_EXT_GET_ID	20	/* Long serials, additional IDs */
 
 /* Legacy feature bits */
 #ifndef VIRTIO_BLK_NO_LEGACY
@@ -55,7 +56,10 @@
 #endif
 #endif /* !VIRTIO_BLK_NO_LEGACY */
 
-#define VIRTIO_BLK_ID_BYTES	20	/* ID string length */
+#define VIRTIO_BLK_ID_BYTES	20	/* Legacy ID string length */
+#define VIRTIO_BLK_ID_SERIAL	0
+#define VIRTIO_BLK_ID_DEVICE_ID	1
+#define VIRTIO_BLK_ID_SCSI_NAME	2
 
 struct virtio_blk_config {
 	/* The capacity (in 512-byte sectors). */
@@ -122,7 +126,10 @@ struct virtio_blk_config {
 	 */
 	__u8 write_zeroes_may_unmap;
 
-	__u8 unused1[3];
+	/* the next 3 entries are guarded by VIRTIO_BLK_F_EXT_GET_ID */
+	__u8 serial_len;
+	__u8 device_id_len;
+	__u8 scsi_name_len;
 
 	/* the next 3 entries are guarded by VIRTIO_BLK_F_SECURE_ERASE */
 	/*
-- 
2.56.1

