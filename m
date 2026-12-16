Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458322;
	b=xru+YCm05aND60VllKTeKatVpFb2RFrgVqs3JMTlT6/+rbZnM4zwoF1IQsn5Azf5/M3U
	 xyHFtCNHJqTZCYUDbxsTX0sYtjpXhRk8yOM1VinV01aBW27yU2j7iatajguT1ncRnjTE9
	 H/YCYZrktSzrR7piUSwbselYnIuMafSGKGMJUVnLxwHty0eYLV2irVFTzHuV3+RAkwta0
	 NQw36ZOoGeXspB8sWOjLlI6STkM5Gh874Xt4+83QzD5rYQ//14tryZy5W8b2XEXdZXqkB
	 HvPZ4Eouvm9mhIf5Vu9wGERAOGcjkxGFR0y09I64KiJtPqYR3XXBQQVMw2xCRmQcE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
	b=Ufm6IyObB3GodMxiji2TCx4jfDFYygI6wJ4uzA1Yd8lOkoql7ZhwsWdAZ777N5HF2GjG
	 y3WxgUoFcCCE5LzzLyc2pQ8sSMVY4FwwCP//7yAvCVv9X0ad9YCYnC/KVq3qeCGStc+IM
	 vFOauZsTtpBZHLFiPWwuDp0hmYUbpgcX18ETsQPzpzhbqZXjS8QUlCeYD0lzfcUDhkF4z
	 slvF0T6cYD54OVPIHqqygRnP94UN4shas95t3sOF56BG1GweuR3OdZRcrl9/vmyv44XLU
	 CK8TU9iPdYJRM1U/uw06+yjjnWXfEn857yBjDf1+V1mqmMqAEtyH2Tj+8MPMJbxSRMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LrP4KbsR;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD29F606A324;
	Wed, 16 Dec 2026 21:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD29F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LrP4KbsR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458322; x=1828994322;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
  b=LrP4KbsRioe5sXFn0ETGMZYuQGBt4YAXy08RLybiXV4VN3PJVpubobj5
   /059KpVr5/y+16C5abn42gCENIV65w4q/qnZW3tT2+98oI3o8rfrBRXyI
   4r6Kq7uhHvfVCtB8Lk6z990Ajb2gsMiasi5kGzvuRTrNmd+DtO8Do46dt
   zxQPm5qa9JYkn5CiYSom7PZYDuH/L5gv123YPTtApAN+zFXfJcqbHlY+u
   aoVeNSp5FwfXN5b08k1WsM94Urk4AHF36bpRDp0pDKL0rjaj5MauuxK0J
   Iv07Zfs/inSOYlr8wlUXEBKh7fwWZc6j8dL0rC2FDEn0j3y17o5lr4fIn
   Q==;
X-CSE-ConnectionGUID: nYKmfsxpSzuBXuEclJZgPA==
X-CSE-MsgGUID: sewAg2InRA6lTacHCVLjww==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569632"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569632"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
X-CSE-ConnectionGUID: x0S5ETvLQrCsoivM41p2+g==
X-CSE-MsgGUID: aiNOP4eFS/ms2OyBjCgW6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17236945"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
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
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 1/3] drm/xe: Only set up media interrupts on the primary GT when media exists
Date: Wed, 16 Dec 2026 21:58:38 +0000
Message-ID: <20261216215837.89235-6-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216215837.89235-5-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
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

