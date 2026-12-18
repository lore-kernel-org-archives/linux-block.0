Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630425;
	b=wIDEaqOOc/0WrZ3hFt+qpVuu+d3v3AkyoaM6fH1sWAVDJPDo5N0X6FKUNh51Mp9ubAnj
	 +jcbY2BsVtaJ8lk/NpUlaTGcsg7mReYwwUHp2ErUY3Smvvschv7YCh5iWCzOOJKwiaO1K
	 z7Hpusnkn+DZMopcFpsLcK4rggsmmZaGBsUiwHL0qNYrFNbRFxi1UDN8faQWQax8x0go0
	 P4xAN2UOZbEBYvxJps+qvHyONjJ1/krfhqycm7rleyt2bkYKgQYxraDx/xgbzsouZvwEX
	 3+CCkJlNFpbu0XExhXnbSTA1cDpj+e+Z025cry/tGRKWAguXKXOUL+KmA8OFM4MOtOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630425;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uYyXNLhg19m8cOLEATy5zt+A7of5KOQxjw29q9UeIY8=;
	b=lh60vmMTo/DDCJP8s34JgT4krc+ZZ0mwhj0KyzVOpbBhKkwFhS8vN39sYzMQ53OJ7wJ3
	 vrsNc3yB5TQg+0oST3Ujy3b7H2LwSLB884FLWyP01skp+SmjUISKDUapRhLRq2saTvSO5
	 b9qTpun9XHVcD5cWqjX+eP+CSfPJUVZbNT6hQEa5iyFhMSS+FIjQmve/8w0pZQCxE4fTY
	 g1Nkk+w9E532Jf5HPShAC+7ZPPvtPzdqLqQc8zK6imJ/9WlFTS/3YgYtYI2rr0MDjbVsZ
	 vynLqn396U3L7Sdxm4UHFS+bJmtfdY5NBMuN7bY3MVmfClCXJi+BtBvgeivMoxhOsdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cnm3qJjc;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C802F606A32D;
	Fri, 18 Dec 2026 21:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C802F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cnm3qJjc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630425; x=1829166425;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=uYyXNLhg19m8cOLEATy5zt+A7of5KOQxjw29q9UeIY8=;
  b=Cnm3qJjccbsiTb+mAGa/9cy3vnxQvOJFGpy3m50IZdWYP6IM4fAOFdx5
   zYbScJlwf+oCsFphneW7HZYq04shjZxmIdbXrMMs39anBa1vF9+CIKNo3
   eGiwP7v8edcYTCbf6KNRSsdD0neuU5ImsL5z2yQ/JIq2fVNrTgFBfynGQ
   NCcjfAMPCGGFZFC1nuVNrD2KGJtWLWc0+OyxF2OXSEvJ2Qnxub/x41Azs
   wjwZP9MVyyjgmBvhp17RkpE3GzTYndk8MLXjirAsVctWyDeNc3SzuhFFe
   nRf6+xr+RFEo7CMlhOJ4hMaMKZXATB8No4ekDeBegL4UsRbdIeV2LjnMe
   g==;
X-CSE-ConnectionGUID: NzxJdOzRRS+Hcr2+FCD2BA==
X-CSE-MsgGUID: ho4gKUVrTE66lEnA0QYrsg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670352"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670352"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:03 -0800
X-CSE-ConnectionGUID: ibQnEVlVTZSVc6pw9ukY7w==
X-CSE-MsgGUID: JXBg2VT4Rhyv773Oo3ToAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029596"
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
Subject: [PATCH 0/4] Work around 52-bit limitation in CRI media
Date: Fri, 18 Dec 2026 21:47:01 +0000
Message-ID: <20261218214701.316110-6-stuart.summers@intel.com>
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

Casting a bit of a wide net on the review here since this workaround
is now touching a few things in the IOMMU subsystem. More details
on the overall series below. Let me know if there are any questions
or concerns here.

Previous revision is here: https://patchwork.freedesktop.org/series/181705/

Individual commits have the detail of the workaround. Essentially
we are now disabling media by default on CRI devices to give a more
consistent user experience given that media can only be used in
specific configurations. To enable, there is certain criteria
that must be met, but essentially this means host addresses above
46 bits must be translated down to within 46 bits before being
sent into the media IP. Compute GT address width is kept at 52 bits
where possible. If the KMD cannot guarantee this, media is disabled.

Where the IOMMU comes in to play here, we are relying on the IOMMU
to translate down to 46 bits for us and determining this with
use_dma_iommu(). Sashiko correctly called out that we can
hit a p2p case where a device with higher than 46 bits can be
added to the same PCI switch and the p2pdma sg list imported
in a device driver can forward an address that is essentially
invalid for the peer device.

I'm doing two things to solve this here - the first is in the
xe driver, in our sg buffer object allocation, I'm walking the
list and ensuring everything requested fits. This will at least
allow the device to work here. Then in a separate patch I'm adding
similar functionality to the p2pdma driver itself to prevent
forwarding these addresses (top patch in the series). This is
where I'm hoping to get feedback.

I'm hoping we can merge these first two patches early if there is
concern about the approach in p2pdma and I'll follow up with the
core subsystem separately. This also will allow us to more easily
add these changes to the various backport kernels supported for
CRI.

I tested this on a Xeon based CRI that was seeing the original
issue and confirmed this is no longer present with the workaround
and the appropriate changes in the IFWI.

The series overall was codeveloped with claude opus 5.5.

v2: Addressed the review feedback from Rodrigo and Sashiko.
    I decided to go with an upleveled macro for the architecture
    physical limit.
    Using the GMD ID instead of the media_gt structure to
    determine media presence now.
    Moved a few of the logs from xe_info to xe_dbg. I had
    them mistakenly as info for debugging, but no need to
    spam here.
    I didn't remove the module parameter for now. I know
    there is still some ongoing discussion there. I'd like
    to conclude on that before making any changes.
    Retested all the basic cases here on a 52-bit system
    that was previously hitting the issue and it isn't
    reproducible.
v3: Address more review feedback from Rodrigo and Sashiko.
    For the max physical address, I'm using iomem_resource.end
    and checking for the encryption bits now as recommended
    by Sashiko. This should ensure we are covered here over
    the previous macro.
    Handle the invalid parameter flag from the gfsp response
    message.
    Still keeping the module parameter while that discussion
    concludes on the first series revision...
v4: More sashiko feedback addressed.
    Dropped the modparam patch after some internal discussion.
    This required moving the configfs for the gt_types_allowed
    around a bit to support the CRI defaults.
v5: Address more sashiko review feedback:
    - Send ATS disable on teardown to re-enable media so it
      doesn't get stuck behind an SBR.
    - Reorder some of the error logging so it shows up consistently
      on VF and PF.
    - Send media disable on every resume now just to simplify the
      code without the need for extra documentation on the expected
      FW/HW behavior.
v6: More sashiko feedback... The most interesting change here is
    a move to use the use_dma_iommu() function over the previous
    "device uses the IOMMU" check. The main reason I was avoiding
    this previously is because of a worry about using an inline
    function from the iommu driver, even though it is available
    from the header. I don't think the corner cases Sashiko was
    bringing up were really valid for CRI, but just to avoid
    those cases in the potential future we do need them, going
    with this approach for now.
v7: Use the correct WA number and split the change for MEDIA_VER == 0
    from the engine fuse check into it's own patch.
    Also now send the media ATS disable system controller message
    on teardown for a best effort to re-enable media for the next
    driver load.
v8: Cover case where a device on the same PCI switch has a higher
    address width than 46 bits.
v9: One more sashiko feedback addressed around protecting the xe_tt->sg
    list...
    Reworked the patch in the iommu driver to do the check a little
    earlier during initial mapping.

Stuart Summers (4):
  drm/xe: Only set up media interrupts on the primary GT when media
    exists
  drm/xe: Clear xe_tt->sg when unmapping a dma-buf in
    xe_bo_move_dmabuf()
  drm/xe: Work around media 52-bit limitation on CRI
  PCI/P2PDMA: Reject bus addresses beyond the client DMA mask

 drivers/gpu/drm/xe/xe_bo.c                    |  38 +++
 drivers/gpu/drm/xe/xe_configfs.c              |  59 +++-
 drivers/gpu/drm/xe/xe_configfs.h              |   4 +-
 drivers/gpu/drm/xe/xe_device.c                |  26 ++
 drivers/gpu/drm/xe/xe_device.h                |   1 +
 drivers/gpu/drm/xe/xe_device_types.h          |   2 +
 drivers/gpu/drm/xe/xe_device_wa_oob.rules     |   1 +
 drivers/gpu/drm/xe/xe_irq.c                   |  26 +-
 drivers/gpu/drm/xe/xe_pci.c                   | 100 ++++++-
 drivers/gpu/drm/xe/xe_pm.c                    |  17 +-
 drivers/gpu/drm/xe/xe_sysctrl.c               | 251 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_sysctrl.h               |   3 +
 drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  35 +++
 drivers/gpu/drm/xe/xe_sysctrl_types.h         |   6 +
 drivers/pci/p2pdma.c                          |  11 +-
 include/linux/pci-p2pdma.h                    |   2 +
 16 files changed, 544 insertions(+), 38 deletions(-)

-- 
2.43.0

