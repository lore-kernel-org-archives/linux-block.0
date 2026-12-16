Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458323;
	b=AiXn0CmGfYPSAudqmgxyyU1rirhlD4U4W99oxnzf+wNS0H/DIK6Cg88rNQcaGunE8rGS
	 lamO+yhVnXTvFSkE1zC+687EWFI83ds7NoBtEi8yjsQ0u4xQaoOAt9y83yXTBvy2aD57T
	 Nz2lg92DJScr0bqSSz3NjSjrVD429BH2Cx5D0t7Emczr6+Kqqo3DVeJeqV4q3VSYy3jUn
	 wU4PzFZ9hUHdjj9H9vsJgydv+UWjcYbPvxf5RPLB4glbnslcNKCOI6jk600FKow/dyGIo
	 45H30bYm2d2cgZgYa6aPPFwoHJfiAo8fDXVKxG45pyFRYvtoKTnigC/ds4eL9Obdbtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458323;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQ7caRWsAP9kOBe1qnuRsjZLV4l02KmEAhAoUxPrB10=;
	b=J4UNSeASOQ9UCm/XiV8wjNH+ATpRcaGFyyDniQv9qRLFWOYHC/ya5v+M9bHSMYWw9pG8
	 HTgx6fzhrU7hUKuZbgE1nYBBb6DqM/PWAwE+1hCFgK1tunMYOsL68/q8krIj7LZwVmgF9
	 gpeRiN6ehLjAJxexBwxtk1TO+ZhFfn6aOn64fQXo8lvLy8Cs7mLdQDjIdN5yT+uJD12k8
	 aIB9n1G8jKTuNOBgNDQY725KPw16nEXxkopnm1d+lae8dEoKl6wSJ3SHm3MshlnVf0HQR
	 ggfCKXb/aFHAsoSv6NHRHp7oQ91VSF6UTUK92ilfdKUOoe5dQl+1mfgCCPNMtyT7UOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xi3ksFgN;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFDA606A333;
	Wed, 16 Dec 2026 21:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFDA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xi3ksFgN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458323; x=1828994323;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uQ7caRWsAP9kOBe1qnuRsjZLV4l02KmEAhAoUxPrB10=;
  b=Xi3ksFgNpmxTVUdHYKtjBHIKxshPeqcWwnXDcxhfDJ8JKAmI1vsM+SH+
   thH05OohGPCR+KRKA17IN5AjQu3r/UePSB28btTiRAv/MORup2b/hVDOK
   ywXG+ZeE+oCPKWPFhoGjYgZ+Vm4p5cMhM510C+SBO/s3Yw+6xR0B0aQOL
   2e1fKQDJ1EvC09rnfUlDOVyoItZI8GCqQkM8+XlYuNaWgLoXH1a6i1RAi
   gBBthVlEXD96sKnQTYXfNt8tNGEv6ZhRBY0qRG0UwaEo/MKQa24RGHdPh
   +SHVTU0sjSuR5ZN2TTA6lfV3CmyFkZejHCxb9WRKo5IUysDW8BslzCr3d
   w==;
X-CSE-ConnectionGUID: wwt8VRQlQkyZHMDLTaPEvQ==
X-CSE-MsgGUID: FyvOw1UlT2u1yVzdOzgU8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569641"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569641"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
X-CSE-ConnectionGUID: cGWj89x0SqiDj+ngCXZVMA==
X-CSE-MsgGUID: qFD+8JWxTIi+au77tvQaLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17236951"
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
Subject: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client DMA mask
Date: Wed, 16 Dec 2026 21:58:40 +0000
Message-ID: <20261216215837.89235-8-stuart.summers@intel.com>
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

PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
with no IOVA allocation or dma_capable() check. A client with a DMA mask
narrower than the provider's BAR bus address is handed an address it cannot
reach, and silently truncates it.

Return DMA_MAPPING_ERROR if the client can't support the address width
requested.

Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
 block/blk-mq-dma.c                | 16 +++++++++++-----
 drivers/dma-buf/dma-buf-mapping.c |  9 +++++++--
 drivers/iommu/dma-iommu.c         | 16 +++++++++++++---
 include/linux/pci-p2pdma.h        | 19 +++++++++++++++++--
 kernel/dma/direct.c               |  6 +++++-
 mm/hmm.c                          |  6 +++++-
 6 files changed, 58 insertions(+), 14 deletions(-)

diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index b89f4e6a17c3..c732560ee186 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -77,9 +77,15 @@ static inline bool blk_can_dma_map_iova(struct request *req,
 	return !(req_phys_gap_mask(req) & dma_get_merge_boundary(dma_dev));
 }
 
-static bool blk_dma_map_bus(struct blk_dma_iter *iter, struct phys_vec *vec)
+static bool blk_dma_map_bus(struct device *dma_dev, struct blk_dma_iter *iter,
+			    struct phys_vec *vec)
 {
-	iter->addr = pci_p2pdma_bus_addr_map(iter->p2pdma.mem, vec->paddr);
+	iter->addr = pci_p2pdma_bus_addr_map(iter->p2pdma.mem, dma_dev,
+					     vec->paddr, vec->len);
+	if (iter->addr == DMA_MAPPING_ERROR) {
+		iter->status = BLK_STS_INVAL;
+		return false;
+	}
 	iter->len = vec->len;
 	return true;
 }
@@ -183,7 +189,7 @@ static bool blk_dma_map_iter_start(struct request *req, struct device *dma_dev,
 	case PCI_P2PDMA_MAP_BUS_ADDR:
 		/* don't leave the state of an earlier mapping to the caller */
 		memset(state, 0, sizeof(*state));
-		return blk_dma_map_bus(iter, &vec);
+		return blk_dma_map_bus(dma_dev, iter, &vec);
 	case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
 		/*
 		 * P2P transfers through the host bridge are treated the
@@ -260,7 +266,7 @@ bool blk_rq_dma_map_iter_next(struct request *req, struct device *dma_dev,
 		return false;
 
 	if (iter->p2pdma.map == PCI_P2PDMA_MAP_BUS_ADDR)
-		return blk_dma_map_bus(iter, &vec);
+		return blk_dma_map_bus(dma_dev, iter, &vec);
 	return blk_dma_map_direct(req, dma_dev, iter, &vec);
 }
 EXPORT_SYMBOL_GPL(blk_rq_dma_map_iter_next);
@@ -385,7 +391,7 @@ bool blk_rq_integrity_dma_map_iter_next(struct request *req,
 		return false;
 
 	if (iter->p2pdma.map == PCI_P2PDMA_MAP_BUS_ADDR)
-		return blk_dma_map_bus(iter, &vec);
+		return blk_dma_map_bus(dma_dev, iter, &vec);
 	return blk_dma_map_direct(req, dma_dev, iter, &vec);
 }
 EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_next);
diff --git a/drivers/dma-buf/dma-buf-mapping.c b/drivers/dma-buf/dma-buf-mapping.c
index 5167cda7ea21..5f7aca8a648e 100644
--- a/drivers/dma-buf/dma-buf-mapping.c
+++ b/drivers/dma-buf/dma-buf-mapping.c
@@ -152,8 +152,13 @@ struct sg_table *dma_buf_phys_vec_to_sgt(struct dma_buf_attachment *attach,
 
 	for (i = 0; i < nr_ranges; i++) {
 		if (!dma->state) {
-			addr = pci_p2pdma_bus_addr_map(provider,
-						       phys_vec[i].paddr);
+			addr = pci_p2pdma_bus_addr_map(provider, attach->dev,
+						       phys_vec[i].paddr,
+						       phys_vec[i].len);
+			if (addr == DMA_MAPPING_ERROR) {
+				ret = -EREMOTEIO;
+				goto err_unmap_dma;
+			}
 		} else if (dma_use_iova(dma->state)) {
 			ret = dma_iova_link(attach->dev, dma->state,
 					    phys_vec[i].paddr, mapped_len,
diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 78742aeba932..aef0020173c5 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1458,17 +1458,27 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 			break;
 		case PCI_P2PDMA_MAP_NONE:
 			break;
-		case PCI_P2PDMA_MAP_BUS_ADDR:
+		case PCI_P2PDMA_MAP_BUS_ADDR: {
+			dma_addr_t bus_addr;
+
+			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
+							   dev, sg_phys(s),
+							   s->length);
+			if (bus_addr == DMA_MAPPING_ERROR) {
+				ret = -EREMOTEIO;
+				goto out_restore_sg;
+			}
+
 			/*
 			 * iommu_map_sg() will skip this segment as it is marked
 			 * as a bus address, __finalise_sg() will copy the dma
 			 * address into the output segment.
 			 */
-			s->dma_address = pci_p2pdma_bus_addr_map(
-				p2pdma_state.mem, sg_phys(s));
+			s->dma_address = bus_addr;
 			sg_dma_len(s) = s->length;
 			sg_dma_mark_bus_address(s);
 			continue;
+		}
 		default:
 			ret = -EREMOTEIO;
 			goto out_restore_sg;
diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
index 873de20a2247..942674d9c058 100644
--- a/include/linux/pci-p2pdma.h
+++ b/include/linux/pci-p2pdma.h
@@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
  * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
  *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
  * @provider:	P2P provider structure
+ * @dev:	client device performing the DMA
  * @paddr:	physical address to map
+ * @size:	length of the range
  *
  * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
+ *
+ * Such a transfer bypasses IOVA allocation and DMA address translation, so
+ * nothing else ensures that the provider's bus address fits within the
+ * client's DMA mask.
+ *
+ * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
  */
 static inline dma_addr_t
-pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
+pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
+			phys_addr_t paddr, size_t size)
 {
-	return paddr + provider->bus_offset;
+	dma_addr_t addr = paddr + provider->bus_offset;
+
+	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
+					   dev->bus_dma_limit))
+		return DMA_MAPPING_ERROR;
+
+	return addr;
 }
 
 #endif /* _LINUX_PCI_P2P_H */
diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index 25e9a86835fd..7442d6fc8726 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -616,7 +616,11 @@ int dma_direct_map_sg(struct device *dev, struct scatterlist *sgl, int nents,
 			break;
 		case PCI_P2PDMA_MAP_BUS_ADDR:
 			sg->dma_address = pci_p2pdma_bus_addr_map(
-				p2pdma_state.mem, sg_phys(sg));
+				p2pdma_state.mem, dev, sg_phys(sg), sg->length);
+			if (sg->dma_address == DMA_MAPPING_ERROR) {
+				ret = -EREMOTEIO;
+				goto out_unmap;
+			}
 			sg_dma_mark_bus_address(sg);
 			break;
 		default:
diff --git a/mm/hmm.c b/mm/hmm.c
index 2b307992f86c..dfb991bd4fe6 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -961,8 +961,12 @@ dma_addr_t hmm_dma_map_pfn(struct device *dev, struct hmm_dma_map *map,
 		pfns[idx] |= HMM_PFN_P2PDMA;
 		break;
 	case PCI_P2PDMA_MAP_BUS_ADDR:
+		dma_addr = pci_p2pdma_bus_addr_map(p2pdma_state->mem, dev,
+						   paddr, map->dma_entry_size);
+		if (dma_addr == DMA_MAPPING_ERROR)
+			return DMA_MAPPING_ERROR;
 		pfns[idx] |= HMM_PFN_P2PDMA_BUS | HMM_PFN_DMA_MAPPED;
-		return pci_p2pdma_bus_addr_map(p2pdma_state->mem, paddr);
+		return dma_addr;
 	default:
 		return DMA_MAPPING_ERROR;
 	}
-- 
2.43.0

