Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630427;
	b=BATWsis+5yCHnOH+AC/xjKMrAzdj1htKaIOaQhkJS93q9uqTrzZaVab4x985qaRAg+OL
	 d/OqkylFiGEeGbApkfXNp5rGgQsFo0Tno50xTyMlqdyKsP2h1Prxl0nbMHuvEmleZ78sN
	 nVU4N0+AIKLw5cs4TziCdTUC0GICfBPqmjD4n2If6WwWsY52FTIe5Kn4H03KAA18wiY4H
	 ZqUW349bk7BLUAHl/L1X9n6KXXL7kIO1g0cog3P7K+yrkNo10phXk6d8ZXt396kLrMiHK
	 VNTfoCjz/PwwpI1WwQQwvqHucWKmyF04bcwRFPEbHyLbb4aoF18+EDZHWIncsFaRtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630427;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XNFIBjFCTCXGnDN09Vi6zHVvUuiywuLmYJl2jyAOAjg=;
	b=TuCVrkD+BxLv46WRWPR+X/QRGmGQZ0mI7JzMLEGtKKI/WvxNDNyAeV8vW0JBePtnl/2v
	 Xfn3K9DWxbv3d1wM0UJcIj8H0gvwB9aSlv49XTE1OLfTPmwsMO65cN46Ky/Lc+RxQdF21
	 F4Mu8j49cwlrGtRcWT4uUrb8jJuxCr+7+XPYMGrNV/DOfyD7b9nHcGDCPHE9udZH0041M
	 ONl7+F4pH5fsv0suxlif+HzVdiQqXadsUxpnFGSf/ymdGa8zDAs7wIoSkFAu/qCPl6QZD
	 DYwCJdLd3OJFfE6BN+ZpzW44acnGTLyODZJeQ58mfQD2TXWSSSbQNwrBs/A5pP58PWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dLXZ6Q79;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D83606A688;
	Fri, 18 Dec 2026 21:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D83606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dLXZ6Q79
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630426; x=1829166426;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XNFIBjFCTCXGnDN09Vi6zHVvUuiywuLmYJl2jyAOAjg=;
  b=dLXZ6Q79gsnkI92LPsuh7bNubW95FOPBmwLtg/rlHO/7kuBSBrVwbT6m
   +47X/41w/cmkUBa6Md1K5RM6VypFZ6VFGef/0QMlxUk0ZfBqephfCz2pR
   Qt74DTWhA+6hyuVeoNthMiMRjbzFVtQd8WU7rytg73Vb0ME/J45VAp5K5
   xesWPURF9ub76fkYX8IaQXfKGDA3XcABPNTjfajRB81CQf/sg8IqVNLFM
   xzczcGbZAupstkGp2q4CB0LQfFbOkQfFCS+m39JJTA6wvaYco1aEMaUz0
   yjlQIGcj4lt2ZtxTpcAONoee8ObbYLbOMvtalDIDSxSlWjLPWZnNPjE2h
   A==;
X-CSE-ConnectionGUID: qC7Yv2ByTTaNv1xauj73iw==
X-CSE-MsgGUID: /5+FWVHnT42cPo3eb89clg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670402"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670402"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:05 -0800
X-CSE-ConnectionGUID: 4MLAPnJXQ8e1eU6+vMtx3g==
X-CSE-MsgGUID: ZVXdtb2jQbqPJ4Pghn2k1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029612"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:05 -0800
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
Subject: [PATCH 4/4] PCI/P2PDMA: Reject bus addresses beyond the client DMA mask
Date: Fri, 18 Dec 2026 21:47:05 +0000
Message-ID: <20261218214701.316110-10-stuart.summers@intel.com>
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

PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
with no IOVA allocation or dma_capable() check. A client with a DMA mask
narrower than the provider's BAR bus address is handed an address it cannot
reach, and silently truncates it.

Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the address width
requested.

Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
v2:
 - Move the calculation up to pci_p2pdma_map_type() to prevent clients
   from attempting to map.
 - Drop bus_dma_limit check.
---
 drivers/pci/p2pdma.c       | 11 ++++++++++-
 include/linux/pci-p2pdma.h |  2 ++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 9e6e22542a92..a6558bbaef73 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -286,6 +286,8 @@ int pcim_p2pdma_init(struct pci_dev *pdev)
 		p2p->mem[i].owner = &pdev->dev;
 		p2p->mem[i].bus_offset =
 			pci_bus_address(pdev, i) - pci_resource_start(pdev, i);
+		p2p->mem[i].bus_end =
+			pci_resource_end(pdev, i) + p2p->mem[i].bus_offset;
 	}
 
 	ret = devm_add_action_or_reset(&pdev->dev, pci_p2pdma_release, pdev);
@@ -1149,7 +1151,14 @@ enum pci_p2pdma_map_type pci_p2pdma_map_type(struct p2pdma_provider *provider,
 	rcu_read_unlock();
 
 	if (type == PCI_P2PDMA_MAP_UNKNOWN)
-		return calc_map_type_and_dist(pdev, client, &dist, true);
+		type = calc_map_type_and_dist(pdev, client, &dist, true);
+
+	if (type == PCI_P2PDMA_MAP_BUS_ADDR &&
+	    provider->bus_end > dma_get_mask(dev)) {
+		pci_dbg(client, "cannot reach P2PDMA bus address %#llx of %s within its DMA mask\n",
+			provider->bus_end, pci_name(pdev));
+		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
+	}
 
 	return type;
 }
diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
index 873de20a2247..58f2d1ce936e 100644
--- a/include/linux/pci-p2pdma.h
+++ b/include/linux/pci-p2pdma.h
@@ -22,10 +22,12 @@ struct scatterlist;
  * A p2pdma provider is a range of MMIO address space available to the CPU.
  * @owner: Device to which this provider belongs.
  * @bus_offset: Bus offset for p2p communication.
+ * @bus_end: Last bus address of the BAR backing this provider.
  */
 struct p2pdma_provider {
 	struct device *owner;
 	u64 bus_offset;
+	u64 bus_end;
 };
 
 enum pci_p2pdma_map_type {
-- 
2.43.0

