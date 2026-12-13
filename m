Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150057;
	b=LutLFZQf2O6fqkBmun4RJi586uz4kZUUl6/PJUIkSMf7YdGxLkUJFtJehjXXusbNGxGG
	 wNZbzZvBUbzawM6o2MrvVB3ZavB+4CThoGsE0G3qkHNucbPifIvrJWez2YnzoU+PruwBV
	 ts2JxBVq7Wi+KkkCC2sLwbFoaiosP4ZuLYSz+lYoqLaOfQD6GBdDaV2N7P/Fs25FSAI+I
	 ydS/5VkPPiMlS5q5v6Bm+6MpbXnLIRAqKOJ5VIjKE3yVLlHe2MF0mFH+AZasz3AbvTy+/
	 90w4iUGR9T6VFlcYkT1TB272e6dGynBs936x8JznUeCowkFbN3DkrrGiJeJ0sZcpvhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150057;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aro8+UyJY3j2zb8qP8VtU4mVoVhvsDIjvdaxjTjDVWw=;
	b=VKL1F9ejF3fLMhMFBF3E9fRrbFM3kVKmM3ItBOSOM0sPuqTQdnlFbqVSMXp4EB77w0Ya
	 p73UVU6LrHHdn91JqjRseXiu9uxprde/q2ED4gVuqcsUODpyVU8NKS2IAgY06M7Z1Z93f
	 jRkWq4QMoyfk6voPpD8BPuk44SjVUr14X5gJsElv6WzUEs7vQphwVyHci7GPtab55Q0P/
	 CqYCrHQUqF0flg4uEvn4pkHEPZZVglZXIg7kFwUonmJb30rHwCnU+v9xHTL5H2CIwqRnt
	 ciIG14L3v0kvhu8INzolfdnB4XYN/3FdfQG6PhDd5rVaKwQ+VEkPnTR0Ha5fFbEihBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OqKPVAnk;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF55606A327;
	Sun, 13 Dec 2026 08:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF55606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OqKPVAnk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797150056; x=1828686056;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=aro8+UyJY3j2zb8qP8VtU4mVoVhvsDIjvdaxjTjDVWw=;
  b=OqKPVAnkz2ggtMV7L5tOD3l92pMb2OF9zEF6Tpn/SYyu2k8KLbuVwDBo
   j2Bdc1Oq6UeVJ0/Csl4hItAInd/E2OFbuids0nvjH3IDbOSjA+/R8oHHM
   Imy7aXlhr1o5VZhfVRxr4Gd7RDHBZkooYxw0wBk46yBJEKX47GWyu0YAr
   Q9cBtM7UvUe2kNu6ZrIkDBkcy9AWsl4H7FTJMBBW4Kz2ZRuAHCTgtwz3B
   ja3JEdC7lUj77ge0X2WemzX2+qaFfUKNhOrd+N/2NGEwEw7/AnSjWjSmH
   +hvpOI0xsZYmWy82Db1kZG9xeQ46K9sJ/z8CVxFqVHdguEMUoFFPkph9w
   w==;
X-CSE-ConnectionGUID: OBmEbZ5TTqisSHJUyQOFkQ==
X-CSE-MsgGUID: 2Jikf8YnSEKPRnP0P/4GVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6048579"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6048579"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 00:20:55 -0800
X-CSE-ConnectionGUID: z6JJ2TvxT32mQZplExGYdQ==
X-CSE-MsgGUID: ccm+LcyoShWxsHKrez6P7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16102068"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 00:20:50 -0800
Message-ID: <c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com>
Date: Sun, 13 Dec 2026 16:20:47 +0800
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: baolu.lu@linux.intel.com, linux-block@vger.kernel.org,
 linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu
 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
To: Tobias Laas <tobias.laas@posteo.de>,
 Laurence Oberman <loberman@redhat.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
 <sashiko-outbox-256317@kernel.org>
 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
 <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/10/2026 4:00 PM, Tobias Laas wrote:
> Intel Haswell client processors have two DMAR units, one for the
> integrated graphics (dmar0) and one for all other devices (dmar1). While
> the latter supports superpages, they must be disabled when the integrated
> graphics is enabled to avoid DMAR faults. According to section 3.1 of
> volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
> and 329001-007), the BIOS is required to disable superpages in this case,
> but unfortunately some implementations fail to do so.
> 
> This can result in DMAR faults such as:
> DMAR: DRHD: handling fault status reg 3
> DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
> 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
> 
> Before v6.13-rc1, the superpage level used was the smallest common
> denominator across all DMAR units. Since the Haswell graphics DMAR unit
> reports SLLPS = 0, superpages were not used when the integrated graphics
> was enabled. In this case, the BIOS exposes two DMAR units; it only
> exposes one DMAR unit when integrated graphics is disabled.
> 
> Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> changed this by determining the supported superpage level independently
> for each DMAR unit. So the non-graphics DMAR unit can now use superpage
> mappings even though the graphics DMAR unit does not support them,
> resulting in the faults described above.
> 
> Various non-graphics devices can trigger these when intel_iommu=on,
> including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
> an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f.2).
> 
> The issue is more easily triggered with commit 9b8b84879d4a ("block:
> Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the default
> max_sectors limit from 2560 to 8192. Since a superpage mapping can be used
> for I/O requests when max_sectors ≥ 4089, this change uncovers the problem
> on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
> connected to the Intel AHCI controller due to DMAR faults.
> 
> The issue can also be reproduced with the following commands:
> echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
>                                                  # v6.17-rc1
> echo 64 > /proc/sys/vm/nr_hugepages
> fio --name=sp --filename=/dev/sda --direct=1 --readonly \
>      --rw=read --bs=2M --iomem=mmaphuge --iodepth=8 --ioengine=libaio \
>      --runtime=30 --time_based
> 
> Since booting with intel_iommu=on,sp_off avoids the problem, disable
> superpages early during boot with a PCI class fixup when a Haswell
> integrated graphics device is present (using INTEL_HSW_IDS from
> include/drm/intel/pciids.h ).
> 
> The issue appears to be limited to Haswell client processors: earlier
> Intel Core generations do not support superpages in their IOMMUs, while
> both DMAR units support superpages starting with Broadwell.
> 
> Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel Core
> i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
> 
> Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Closes: https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilicon.dev
> Reported-by: Šimon Pospíchal <70sp@protonmail.com>
> Reported-by: Aigeus <info@aigeus.net>
> Closes: https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.intel.com
> Reported-by: Tobias Laas <tobias.laas@posteo.de>
> Closes: https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
> Suggested-by: Bart Van Assche <bvanassche@acm.org>
> Suggested-by: Laurence Oberman <loberman@redhat.com>
> Link: https://askubuntu.com/q/1565093
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=220693
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=221545
> Link: https://bugs.debian.org/1112627
> Link: https://github.com/omacom/omarchy/issues/12550
> Assisted-by: LLM
> Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Co-developed-by: Šimon Pospíchal <70sp@protonmail.com>
> Signed-off-by: Šimon Pospíchal <70sp@protonmail.com>
> Reviewed-by: Laurence Oberman <loberman@redhat.com>
> Cc: stable@vger.kernel.org

I would like to express my sincere thanks to everyone who helped report,
test, root-cause, and ultimately put together this fix. Great team
effort across the community!

> ---
> Changes in v4:
> - Resending because my email client broke the lines incorrectly
> Changes in v3:
> - Minor update of the loop to only call risky_device when there is a match
>    to avoid warnings for devices where the quirk does not apply
>    (identified by Sashiko AI review)
> Changes in v2:
> - Fixed a logical error in the description identified by Sashiko AI review
> - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
>    DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
>    include/drm/intel/pciids.h as suggested by Sashiko AI review
> ---
>   drivers/iommu/intel/iommu.c | 29 +++++++++++++++++++++++++++++
>   1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..4121656cb269 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -23,6 +23,7 @@
>   #include <linux/syscore_ops.h>
>   #include <linux/tboot.h>
>   #include <uapi/linux/iommufd.h>
> +#include <drm/intel/pciids.h>
> 
>   #include "iommu.h"
>   #include "../dma-iommu.h"
> @@ -4143,6 +4144,34 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e30, quirk_iommu_rwbf);
>   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwbf);
>   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwbf);
> 
> +#define INTEL_DEV_ID(_id, ...) (_id)
> +static const unsigned short intel_haswell_igfx_dev_ids[] = {
> +	INTEL_HSW_IDS(INTEL_DEV_ID)
> +};
> +
> +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> +{
> +	int i;
> +	/*
> +	 * Haswell requires superpages to be disabled when integrated
> +	 * graphics is enabled
> +	 */
> +	for (i = 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> +		    && (intel_iommu_superpage != 0); i++) {
> +		if (dev->device == intel_haswell_igfx_dev_ids[i]) {
> +			if (risky_device(dev))
> +				return;
> +
> +			pci_info(dev, "Disabling IOMMU superpages\n");
> +			intel_iommu_superpage = 0;
> +			break;
> +		}
> +	}

One minor suggestion: could we return early if
"intel_iommu_superpage == 0"? For example:

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 4121656cb269..2b9e6351d56f 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -4152,12 +4152,15 @@ static const unsigned short 
intel_haswell_igfx_dev_ids[] = {
  static void quirk_iommu_no_superpage(struct pci_dev *dev)
  {
         int i;
+
+       if (!intel_iommu_superpage)
+               return;
+
         /*
          * Haswell requires superpages to be disabled when integrated
          * graphics is enabled
          */
-       for (i = 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
-                   && (intel_iommu_superpage != 0); i++) {
+       for (i = 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
                 if (dev->device == intel_haswell_igfx_dev_ids[i]) {
                         if (risky_device(dev))
                                 return;

> +}
> +
> +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16, quirk_iommu_no_superpage);
> +
>   #define GGC 0x52
>   #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
>   #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)

If you respin this as v5, could you also address the findings from
"./scripts/checkpatch.pl --strict"?

Thanks,
baolu
