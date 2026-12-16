Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407611;
	b=5nLOxADIxtT7FY+APVg09+OrwbS0kv9IEWA5o84giZUNPeR3/18XVcvYQXhtoMLuOAdp
	 R+VDwK3gQFgDc4FI4jsaNJmeMUID018vKKUq5hornm3NgeOtGr5A/jHiJgL/bqnORxcpC
	 FN4j9xBNnz0EGnSHYpSv0L6gpoT1ZJCv3ID8NBudiSj+/j12p704s/lf2NFgGYS42PzGC
	 qJbBTUVbuJeTyZWtPoehd7nPn8gUH8WDeVWEqAiKZiTm6lR/nE339PdKiJdDahmtBUq8/
	 4+Hy8MY1fw2wukd7P1fsIPYBgOIzGWAv/KlrLRH0KCdeQhblE+2M/NaQl3j4lNNX6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407611;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1xuPV70wweryijx40/hzPY7QbK+rwJ6m4gLhFFZlWQY=;
	b=PV5cDtdrLWyAnTM5wcMZb5dMXI3fiKGxMF0unxvUuwLH4TNhjlHS4u4qZ4M9w220i43J
	 VXa2jJ0ZhlzhU/PaT/oWDdnVq28hafFL2rip9xHdte3lY6NBOoJY52OwnJY2mInsvAGxZ
	 sVD5XN8R9mNAw7DHSeNa7VdXE7EdwmweYpb2TjYIGMny4NwXpdmS1UxNnwn5nc/tPrDip
	 6pMC3gUzLPYPdtw8Lh8kqixM8fklSVaCjQ5Di0NZi/aikFFvR3SWi/ORLjv+F/8840Gxi
	 Gi21pqxUaSgCJJXe0Oiu7QUX0P0WLbHxWJv0eTfbnZiBpGmAAl55dUELucm6TlRWU+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jrs3xFIG;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C294606A32C;
	Wed, 16 Dec 2026 07:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C294606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jrs3xFIG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797407610; x=1828943610;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=1xuPV70wweryijx40/hzPY7QbK+rwJ6m4gLhFFZlWQY=;
  b=Jrs3xFIGmgL+Yr9H43IpWJ8fWbVZJ5aZbSOAUqetz96znFAv9XLfWKFO
   qezK5rllp8/StNEKOprvEqLDUwT8yqkSwxhUw9lfBFYWykfLJ1PVQS3h1
   cPHHpBJ+3EcI0aGxKuqGOBSIjPRBjW+sa5Le6OYZ99gYZLd/E3i4Ucs7m
   PSVMZE+lPso31p3iqUgf4L315UMLnn0RKx/BXo5vf37oNReftrAWlAR45
   EkIw8/+FZoMX8sxZRs5eFM98zq+zHGCEPRdUcylVaJbB1l1wfSHWBXlZP
   4Pfjz2pJ1sIlE/UPekqO8uKNCirjm0OSdtW8N0/fn3r8cvkO80VODUzWH
   g==;
X-CSE-ConnectionGUID: LzjHsPcBRKW16SkN9LDsBA==
X-CSE-MsgGUID: uVc2MLWVS7254crECeZu+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6488738"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6488738"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:53:28 -0800
X-CSE-ConnectionGUID: GRl1fRncS5+GtZZWFw4UAw==
X-CSE-MsgGUID: +9TUoE4rSi2KV5BfcPttPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19258320"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:53:23 -0800
Message-ID: <3fbda995-3f70-4a8a-b699-76b9d7ba6a73@linux.intel.com>
Date: Wed, 16 Dec 2026 15:53:20 +0800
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
Cc: baolu.lu@linux.intel.com, =?UTF-8?Q?=C5=81ukasz_Sobala?=
 <lsobala1@gmail.com>, Baolu Lu <baolu.lu@linux.dev>,
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?=
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>,
 Bart Van Assche <bvanassche@acm.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>,
 Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>,
 Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Subject: Re: [PATCH v5] iommu/vt-d: Disable superpages on Haswell when
 integrated
To: Tobias Laas <tobias.laas@posteo.de>,
 Laurence Oberman <loberman@redhat.com>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
 <20261211230317.809355-1-lsobala1@gmail.com>
 <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
 <691caaea93878178f90805465a34c10e5f0d9538.camel@redhat.com>
 <1D6C3FC3-9A6D-4D4B-A8D9-1FC7F3D0B8A6@posteo.de>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <1D6C3FC3-9A6D-4D4B-A8D9-1FC7F3D0B8A6@posteo.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/15/2026 4:46 PM, Tobias Laas wrote:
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
> for I/O requests when max_sectors >= 4089, this change uncovers the problem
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
> Reported-by: Johnathan Chan<johnathanc@novasilicon.dev>
> Closes:https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilicon.dev
> Reported-by: Šimon Pospíchal<70sp@protonmail.com>
> Closes:https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.intel.com
> Reported-by: Aigeus<info@aigeus.net>
> Closes:https://lore.kernel.org/4jYFZS1pGVz2ScQ9@mailsubfra1001.protonmail.ch
> Reported-by: Tobias Laas<tobias.laas@posteo.de>
> Closes:https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
> Reported-by: Łukasz Sobala<lsobala1@gmail.com>
> Closes:https://lore.kernel.org/CAMmVqTEg=iT5- 
> MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com
> Suggested-by: Bart Van Assche<bvanassche@acm.org>
> Suggested-by: Laurence Oberman<loberman@redhat.com>
> Suggested-by: Łukasz Sobala<lsobala1@gmail.com>
> Suggested-by: Baolu Lu<baolu.lu@linux.intel.com>
> Link:https://askubuntu.com/q/1565093
> Link:https://bugzilla.kernel.org/show_bug.cgi?id=220693
> Link:https://bugzilla.kernel.org/show_bug.cgi?id=221545
> Link:https://bugs.debian.org/1112627
> Link:https://github.com/omacom/omarchy/issues/12550
> Link:https://github.com/omacom/omarchy/issues/14160
> Link:https://lore.kernel.org/03b47c34-ba4b-e91a-21a9-086dffdf8dce@yawk.at
> Signed-off-by: Tobias Laas<tobias.laas@posteo.de>
> Co-developed-by: Johnathan Chan<johnathanc@novasilicon.dev>
> Signed-off-by: Johnathan Chan<johnathanc@novasilicon.dev>
> Co-developed-by: Šimon Pospíchal<70sp@protonmail.com>
> Signed-off-by: Šimon Pospíchal<70sp@protonmail.com>
> Reviewed-by: Laurence Oberman<loberman@redhat.com>
> Tested-by: Łukasz Sobala<lsobala1@gmail.com>
> Tested-by: Johnathan Chan<johnathanc@novasilicon.dev>
> Cc:stable@vger.kernel.org
> ---
> Chnages in v5:
> - Move the early return from the for loop to a separate if statement for
>    better readability (suggested by Baolu Lu)
> - Skip the quirk if no iommu was detected to avoid a misleading log entry
>    (suggested by Łukasz Sobala)
> - Add Łukasz Sobala's report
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
>   drivers/iommu/intel/iommu.c | 32 ++++++++++++++++++++++++++++++++
>   1 file changed, 32 insertions(+)

Queued for iommu/next. Thanks!
