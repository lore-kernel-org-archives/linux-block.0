Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888747;
	b=1bEuig9TXKlfsYvRXNdOpTULmUpR9OM69QBF5MlgVLuxEEF5jlQ4S+WBOx7DTO3PTpeB
	 G2bQUnNnsJ8abkFM/30x/U9RppPTYHKkNr3KO5Jbnl8a5wYIC0SbDEk8O34taU5CfM3+A
	 GRVt9BPwgQ97ZSDgva0EZwZTLmLGCKmABvUZFuiojyUBHKJ+PZV5AwfJEc1vhOZyvSGhc
	 Ij8pTy/AIq+qhhGWpnlTUdC+nYNadEPz7qf0m83rgH4MFgF3H2m9Qq7cmNIY/F0LbRwUX
	 f7plet7hcIKMbNY6cvE2CKChb28MedhFxx5X2Bl7WJOamDikZOjT/g8R1AUE8yKeGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:MIME-Version:Date:From:
	 To:Cc:Subject:In-Reply-To:References:Message-ID:Content-Type:
	 Content-Transfer-Encoding;
	bh=C6nWhbHT8XQS8FICh1eZmE/FbHhvF+wqgPO1ND7R/aQ=;
	b=z5ReEkhOztFswdw2uM9+gGKU8KnSXMbHbeOv28fhUeAQr0EObwKIcv+rEXCHhMnzOh/J
	 wx9QxnSoBIYl/oxvPHk4tkxAwSl9sR7VkUsEU5WpIdecCH3b66dyIVUOBsULu43+KXyde
	 5IMO0Twh6+4AnwQFMulofoNPwt10C2MbG93ooPwppt9XdxewgqvCXstrV5cmGxA7OxDEz
	 3GP92hjva7Vd9nw6ismfAQrs8ASznVsPy95mwVCOHwbAmWL1o59FJUTlN7GT3cttU5YBk
	 zRxht4PDSL6EHKsmNCvwR3tPdesPx+aHFdVkPIlsiaSBxf1AU1l2H0Ns+11WjgQGgZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=DhnY3Vj0;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9BD606A327
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9BD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=DhnY3Vj0
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 4C81B240108
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 08:45:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796888743;
	bh=C6nWhbHT8XQS8FICh1eZmE/FbHhvF+wqgPO1ND7R/aQ=;
	h=MIME-Version:Date:From:To:Cc:Subject:Message-ID:Content-Type:
	 Content-Transfer-Encoding:From;
	b=DhnY3Vj0rVTmQaKTlesZS8YODeOufS1KNFBnso6XFtAgP4HqtbAIC4Rte5VV52wKw
	 fd+/xHorDasMRArN2TdmaV+TjZrf6xR602p6WSczonMeeuoTi6/PFFzDFF/re69qnI
	 FLWPTXY0VRQDbfIR0EIDxBTelzvkO2ey4vl60OmDyh5Aw+R1o0orPMyaqNH2ohyRfd
	 WXBrQ2yO/HdkREecPABYzN1lUZT01FtvDU9LoV6HeT174FnNV3QVJxQwDD7QdgBO0A
	 SFEyaT03qqcgBIdG5gFDJBU3QBSxzoN1E5gbRwBeiPdnsc+HxmsZcCYTBI0n7zaEFM
	 JBFxs2X0vVs3g==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jlPrg6Ny8z9rxK;
	Thu, 10 Dec 2026 08:45:39 +0100 (CET)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:45:42 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Laurence Oberman <loberman@redhat.com>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>, =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel
 <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe
 <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>, Will Deacon
 <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Aigeus
 <info@aigeus.net>, regressions@lists.linux.dev
Subject: [PATCH v3] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
In-Reply-To: <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
 <sashiko-outbox-256317@kernel.org>
 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
Message-ID: <d60e17943704159e5f629243e6df682e@posteo.de>
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: quoted-printable

Intel Haswell client processors have two DMAR units, one for the
integrated graphics (dmar0) and one for all other devices (dmar1). While
the latter supports superpages, they must be disabled when the=20
integrated
graphics is enabled to avoid DMAR faults. According to section 3.1 of
volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
and 329001-007), the BIOS is required to disable superpages in this=20
case,
but unfortunately some implementations fail to do so.

This can result in DMAR faults such as:
DMAR: DRHD: handling fault status reg 3
DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE

Before v6.13-rc1, the superpage level used was the smallest common
denominator across all DMAR units. Since the Haswell graphics DMAR unit
reports SLLPS =3D 0, superpages were not used when the integrated graphics
was enabled. In this case, the BIOS exposes two DMAR units; it only
exposes one DMAR unit when integrated graphics is disabled.

Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
changed this by determining the supported superpage level independently
for each DMAR unit. So the non-graphics DMAR unit can now use superpage
mappings even though the graphics DMAR unit does not support them,
resulting in the faults described above.

Various non-graphics devices can trigger these when intel_iommu=3Don,
including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f.2).

The issue is more easily triggered with commit 9b8b84879d4a ("block:
Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the default
max_sectors limit from 2560 to 8192. Since a superpage mapping can be=20
used
for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers the=
=20
problem
on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
connected to the Intel AHCI controller due to DMAR faults.

The issue can also be reproduced with the following commands:
echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
                                                 # v6.17-rc1
echo 64 > /proc/sys/vm/nr_hugepages
fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
     --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=3Dli=
baio \
     --runtime=3D30 --time_based

Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
superpages early during boot with a PCI class fixup when a Haswell
integrated graphics device is present (using INTEL_HSW_IDS from
include/drm/intel/pciids.h ).

The issue appears to be limited to Haswell client processors: earlier
Intel Core generations do not support superpages in their IOMMUs, while
both DMAR units support superpages starting with Broadwell.

Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel Core
i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).

Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
Closes:=20
https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilicon.dev
Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
Reported-by: Aigeus <info@aigeus.net>
Closes:=20
https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.intel.co=
m
Reported-by: Tobias Laas <tobias.laas@posteo.de>
Closes:=20
https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Suggested-by: Laurence Oberman <loberman@redhat.com>
Link: https://askubuntu.com/q/1565093
Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
Link: https://bugs.debian.org/1112627
Link: https://github.com/omacom/omarchy/issues/12550
Assisted-by: LLM
Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>
Cc: stable@vger.kernel.org
---
Changes in v3:
- Minor update of the loop to only call risky_device when there is a=20
match
   to avoid warnings for devices where the quirk does not apply
   (identified by Sashiko AI review)
Changes in v2:
- Fixed a logical error in the description identified by Sashiko AI=20
review
- Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
   DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
   include/drm/intel/pciids.h as suggested by Sashiko AI review
---
  drivers/iommu/intel/iommu.c | 29 +++++++++++++++++++++++++++++
  1 file changed, 29 insertions(+)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 5a2e705a2f2e..4121656cb269 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -23,6 +23,7 @@
  #include <linux/syscore_ops.h>
  #include <linux/tboot.h>
  #include <uapi/linux/iommufd.h>
+#include <drm/intel/pciids.h>

  #include "iommu.h"
  #include "../dma-iommu.h"
@@ -4143,6 +4144,34 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL,=20
0x2e30, quirk_iommu_rwbf);
  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40,=20
quirk_iommu_rwbf);
  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90,=20
quirk_iommu_rwbf);

+#define INTEL_DEV_ID(_id, ...) (_id)
+static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
+	INTEL_HSW_IDS(INTEL_DEV_ID)
+};
+
+static void quirk_iommu_no_superpage(struct pci_dev *dev)
+{
+	int i;
+	/*
+	 * Haswell requires superpages to be disabled when integrated
+	 * graphics is enabled
+	 */
+	for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
+		    && (intel_iommu_superpage !=3D 0); i++) {
+		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
+			if (risky_device(dev))
+				return;
+
+			pci_info(dev, "Disabling IOMMU superpages\n");
+			intel_iommu_superpage =3D 0;
+			break;
+		}
+	}
+}
+
+DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
+	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16, quirk_iommu_no_superpage);
+
  #define GGC 0x52
  #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
  #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)
--=20
2.47.3
