Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630426;
	b=02x30n2pRYAXougJ+U8kGJg4YrEgELkBs3wHpxbu5DOMCXnxKSgXXGaxHo/6c5BfKNLK
	 BcvPmB/H5ysyzygrVVKjgN5Kwmb/6IoZq5QL6+IEUU8JHZSbMeop5pt8o5EOeg5JD58vW
	 FNKHJlFUCowrSfbM6hKIoj3Kd9vw0z73Gx15+UZzm2OJS01DSS8CIA4HD5fHfE6rZsQkY
	 reoDf0Up+LvdirSxerx4tdeHHDNjXicwbkk32DVloXB6jY5NDKpcbUdGhnDqDYqsrEXVS
	 ttP1UvGfs/PnblHbRRQDTFYCkPQtRs/EPV8BQ7aPaiiYnK9Hr4RHtF9r6BHbdY53xiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630426;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
	b=weYh1Ksp+5wkGxWX1aXMtKtKvJn+MWxGk2yTNWtgJLOhUQCsdCLXdb31LhKqLZRwBF58
	 +eimt/XKA3xzLkzXeehbNNJ7fQdJsXB38NBFLqCE6dfHiIAy67FG8WoZvBOSNMOg6ce8F
	 BmJmqJzCvnQeNPFDZQovJnRQ2iRezD6ehFLxa2CkJaBhqe9KxodruV9md4k4RiLo43TPQ
	 lHSfrsZzOR34kKNKgYnG80Y/jTBqs8ynQ1mq8uGV1h9O6zXOCxfaZXzLbTXrU/gBMDqt9
	 +Ws+AiLuyBcCu27qs2RhXztUtnGaW+2LIemZSrK/ng0od5oDJTGc6c7tikABbnYRxHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MypkxXec;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8084B606A334;
	Fri, 18 Dec 2026 21:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8084B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MypkxXec
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630425; x=1829166425;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
  b=MypkxXecn8JAqFagNUJs6aaVTtqwB1WW7ZauTNKBSYwArL09MNlgvXR1
   LaDZpfYQBloYwxcO40oQW5qLdLwsuwsiBhfXn3biriRbook9/BjqDmO5v
   HPsZ7ihAmd4YkotQVY0I6S26UT+YQXI+JDtUu6CHDwPzFhECJE2/HIGic
   xO6eZkzgvZ1KFxbb+anWTu16f4Zu3y2pTKnMDVxcJFdKxfLPn54UvvnGk
   9Q9cwpNy3OEL6Yt1fnx0YELO5TJwDg+YG0EA+OsnOg7kb0ZZFXMiQ8CSA
   aG3McDijsXKQH8xZuzjzyQl7wtcb0hPiV+XTxizUWBmE5zw6gKiITNObN
   w==;
X-CSE-ConnectionGUID: jchlnILzTzOb2c2Q8b8Gaw==
X-CSE-MsgGUID: hThbPNB7RDyWVPi8O1pB9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670362"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670362"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
X-CSE-ConnectionGUID: Ya1PkmJDTw6jiUgNWHcHMw==
X-CSE-MsgGUID: ZM9A8OcaRlGSDOiqZzym8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029600"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com,
	anoop.c.vijay@intel.com,
	riana.tauro@intel.com,
	matthew.d.roper@intel.com,
	matthew.brost@intel.com,
	leonro@nvidia.com,
	logang@deltatee.com,
	jgg@ziepe.ca,
	lukas@wunner.de,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 1/4] drm/xe: Only set up media interrupts on the primary GT when media exists
Date: Fri, 18 Dec 2026 21:47:02 +0000
Message-ID: <20261218214701.316110-7-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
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

Media can be disabled with configfs which causes the media version
to show 0. This media version is checked when setting up the interrupts
for platforms that integrate the media into the primary GT.

Split the HECI/GSCFI (which sit on the primary GT) out and add an
explicit non-zero media GMDID check here.

Fixes: 3e29c149b3d8 ("drm/xe: Replace xe_gt_irq_postinstall with xe_irq_enable_hwe")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_irq.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93..5d7c98e2cf7a 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -211,7 +211,11 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 			xe_mmio_write32(mmio, CCS2_CCS3_INTR_MASK, val);
 	}
 
-	if (xe_gt_is_media_type(gt) || MEDIA_VER(xe) < 13) {
+	/*
+	 * Media engines are on the primary GT before Xe_LPM+.  MEDIA_VER is 0
+	 * when there is no media at all, including when it is disabled.
+	 */
+	if (xe_gt_is_media_type(gt) || (MEDIA_VER(xe) && MEDIA_VER(xe) < 13)) {
 		u32 vcs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_DECODE);
 		u32 vecs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_ENHANCE);
 		u32 other_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_OTHER);
@@ -247,16 +251,7 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 		if (other_fuse_mask) {
 			gsc_mask = common_mask | GSC_ER_COMPLETE;
 			heci_mask = GSC_IRQ_INTF(1);
-		} else if (xe->info.has_heci_gscfi) {
-			gsc_mask = GSC_IRQ_INTF(1);
-		}
-
-		if (gsc_mask) {
-			xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
-			xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
 		}
-		if (heci_mask)
-			xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
 
 		if (xe_pxp_is_supported(xe)) {
 			u32 kcr_mask = KCR_PXP_STATE_TERMINATED_INTERRUPT |
@@ -267,6 +262,17 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 			xe_mmio_write32(mmio, CRYPTO_RSVD_INTR_MASK, ~(kcr_mask << 16));
 		}
 	}
+
+	/* HECI GSCFI is on the primary GT, even on platforms without media */
+	if (!gsc_mask && xe_gt_is_main_type(gt) && xe->info.has_heci_gscfi)
+		gsc_mask = GSC_IRQ_INTF(1);
+
+	if (gsc_mask) {
+		xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
+		xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
+	}
+	if (heci_mask)
+		xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
 }
 
 static u32
-- 
2.43.0

