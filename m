Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630426;
	b=2vxlIsURPyTcfuU0z0lN6Vv6kyI0d9WKHkWM+FWKAzZWosyuQcn5Qh+fv5R8ufXK6ZiX
	 nphe46QPbVtcZARQpNC1UfOmGUgUvp+kObLR3sgWCBZrkUr2pAvv+wn2Lr15IiZ2Pqgl6
	 Xj3jUEKZHTdf9b2ng9FN+PU6bI8PMylncWPlEKtAC3uUVG1/DskdHExL4mBSqyIcj34c9
	 Xa4tcY1/8puIN1hU35SSgAW5Ew2O/skbMPiUoSHpPXWifXb754E8RXn/GKftyJqDWCZ7Q
	 Y3PsyZp9gg7Fbn7OJw0iXI2E+ad+Rip2ZCLua0fcuuBu4k/su+vstyQirC2tbCUIpqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630426;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/erlNZ5XRb9/xiLEsGOFyCopORfSTQI7I16p/CDkB6Y=;
	b=jB8neYi81x2MjsgeukIrrpKGKMPxAxLbB05PaEA1Y5AgeEqXcmB7h6MlxRV3/nrb9mul
	 Cy8o2u67DwbhCWN8OENeY5XdYBtegiPOOz1uKle+fKlS2p1ZyMJSKKMnNGFBBpTOQXh3h
	 3sgmEpEWP0toygUOJp7bkQ1e/deUfo7sE1ijQof0+UKnQz1asWwL2kz+IXPheJrIEaKfL
	 2yQM1OuDM/pKoDGSTKApS3F0r2gBtQBSQNu0HN684/B4VuLCyle8u/blrf7NH2B8ZdeLR
	 /QfEIrIy/QbBdPe2+cC/zrcdfuDoGxnK0VvV8dvyApntuTPshciNvbSv7wxMESSIvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AmsYoM/U";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D418E606A339;
	Fri, 18 Dec 2026 21:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D418E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AmsYoM/U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630426; x=1829166426;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/erlNZ5XRb9/xiLEsGOFyCopORfSTQI7I16p/CDkB6Y=;
  b=AmsYoM/U0Z98MoVoFuWCnhhYuWUR8HR/hzjUl61AMMJQMCKu8+55xQIy
   aYBVjZk6luYYp9Bk0K2xHGNESCLR+Cih+8wIrH67I0seM0MVFn38RUCEB
   ddysNSo6q64ZjPGcrciBcQpJf+AwG6sN5MMMc0jgoJ7slvXcXTsF20DhE
   1EcyWeMTxwh2TMt55OIbbhguyQ6lhPZFV87KjqZXopaT3Ltk+50+lRnOU
   IUv3w31caUQc/sdUtkKnrV4Y1VfPmWOPZQMV4sIs+Vj3mg/NwJl1KjH2u
   iML3eJrwzzfsuh7LD5zQ4lwyMuvToKQ925qOYU1VJnifklLHXbrY48I5i
   Q==;
X-CSE-ConnectionGUID: sHVdAhQVQ1WSaV0zhkJXAA==
X-CSE-MsgGUID: Aww8/DGqSr6Mtj4ZtJBgtA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670373"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670373"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
X-CSE-ConnectionGUID: Yvv7tohTQjm1aWoKgCzKEg==
X-CSE-MsgGUID: 5AVTe/qOT9SD9gKX/jYa8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029606"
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
Subject: [PATCH 2/4] drm/xe: Clear xe_tt->sg when unmapping a dma-buf in xe_bo_move_dmabuf()
Date: Fri, 18 Dec 2026 21:47:03 +0000
Message-ID: <20261218214701.316110-8-stuart.summers@intel.com>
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

xe_bo_move_dmabuf() unmaps the old attachment and clears ttm_bo->sg but
leaves xe_tt->sg pointing at the freed table. If the following map fails,
xe_bo_sg() returns the stale pointer and xe_bo_dma_unmap_pinned(), seeing
ttm_bo->sg NULL, unmaps and frees it again.

Clear both together, as the other dma-buf unmap paths already do.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..6ce04e409298 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -874,6 +874,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 				      false, MAX_SCHEDULE_TIMEOUT);
 		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
 		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
 	}
 
 	if (new_res->mem_type == XE_PL_SYSTEM)
@@ -882,6 +883,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 	if (ttm_bo->sg) {
 		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
 		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
 	}
 
 	sg = dma_buf_map_sgt(attach, DMA_BIDIRECTIONAL);
-- 
2.43.0

