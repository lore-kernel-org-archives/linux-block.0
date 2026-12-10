Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889618;
	b=KOmB2PKM9Lguj5LfpyfMQDLk4Sm+DzJWIRhsBU9NFflYU58X44d6sCxZfZ6gpvpXnmzj
	 AXMozzUOcZnXZQdjViwrgPwuLx8x64toyTlaCQu4K7AH0ITSCL4JJVR7NzhhAgagQ9a7b
	 QhXeoGllx1ASjCFJ3T0uGFzREvXoRVEqL9sURzOM5m9YPF8rbtf5vNfHiX2t3gbIwENDa
	 Zss7rfU0U27wWyjl5yZEOUcU5YCcSHx6maL/HRYXSKvq3NRGbeyCberfqBRSZwsq5piIK
	 eDP+Uoej3pNkxyhmbYxpM/m4yCv/Ws46GxCq4BPTDVnvzGEz5fbOLR/fGkx/2B8AgxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IOBtkvMzCqrgvesoYKi8YqhWOISVMw19Q0LqENXs6Ew=;
	b=EUKrDXVrFZkqChWlofG3cLbG/d5C4yKEXO68Xc1xWVKBUgIIzXH7uh4xpv5AxaX9rH/D
	 UQWjHZgt8i7XvOazXbvgzNZMAIjTChic+9K2KuO+blj6ZLAAXn9jUAQDL+7fcZfREe9yP
	 AFVv31TIpj6zUjTquVa3B/NtmrFmEuvF4ecgX3z8zipsXFocxccQvqDWqrysH+6975eUu
	 yeT84y75kbkGBMTrinc7R33UxXxFNkCHArEsfgTnZNyK+bak1yWh3wvJKFtKjBxpZqxhC
	 KBa/R/f3dSfTMdDS3HPAaKoyVLzBbEw53gB9A3PmsEdtw0L3OHURmhI3AkFK2+Mrvjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=B90o3ulD;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B86606A323
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 08:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B86606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=B90o3ulD
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id CE7B6240105
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 09:00:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796889614;
	bh=IOBtkvMzCqrgvesoYKi8YqhWOISVMw19Q0LqENXs6Ew=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=B90o3ulDMhjUs+r89gnrRW0M+ovBS9uolgxsQbhDUsyiS+0yaa9L84J7KZnKamuoa
	 Jmb+xuQglXhEevi1AaC79c4ayLaf5s0QKr7LJft1VJKBAx1lNHiBU/K61Y/mRlgbGR
	 5ypXhdo0w5nohvfcgC9QYUfgO7hjGq0dfR9KRinZpjcIjs962sY81sEgs74bRTm3Ey
	 BbIYsQrzv2yRP6UFB+nDkS81mmTzgFq9qe/6IduYrUFeUhbb4DTZjLFG9h34jrlKzI
	 GCZLgyiF78bAW4zWjG4E1lkntvvA1BcUOJFKdJED1wPLtowXJ8DNYAYyErOBtpKTBi
	 WHvHLM2HwnbOg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jlQ9S4QQtz9rxB;
	Thu, 10 Dec 2026 09:00:12 +0100 (CET)
Date: Thu, 10 Dec 2026 08:00:14 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Laurence Oberman <loberman@redhat.com>
CC: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: =?US-ASCII?Q?=5BPATCH_v4=5D_iommu/vt-d=3A_Disable_superpages_on?=
 =?US-ASCII?Q?_Haswell_when_integrated_graphics_is_enabled?=
In-Reply-To: <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de> <sashiko-outbox-256317@kernel.org> <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de> <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
Message-ID: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Intel Haswell client processors have two DMAR units, one for the
integrated graphics (dmar0) and one for all other devices (dmar1)=2E While
the latter supports superpages, they must be disabled when the integrated
graphics is enabled to avoid DMAR faults=2E According to section 3=2E1 of
volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
and 329001-007), the BIOS is required to disable superpages in this case,
but unfortunately some implementations fail to do so=2E

This can result in DMAR faults such as:
DMAR: DRHD: handling fault status reg 3
DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f=2E2] fault addr
0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE

Before v6=2E13-rc1, the superpage level used was the smallest common
denominator across all DMAR units=2E Since the Haswell graphics DMAR unit
reports SLLPS =3D 0, superpages were not used when the integrated graphics
was enabled=2E In this case, the BIOS exposes two DMAR units; it only
exposes one DMAR unit when integrated graphics is disabled=2E

Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
changed this by determining the supported superpage level independently
for each DMAR unit=2E So the non-graphics DMAR unit can now use superpage
mappings even though the graphics DMAR unit does not support them,
resulting in the faults described above=2E

Various non-graphics devices can trigger these when intel_iommu=3Don,
including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f=2E2)=2E

The issue is more easily triggered with commit 9b8b84879d4a ("block:
Increase BLK_DEF_MAX_SECTORS_CAP") 6=2E17-rc1, which increased the default
max_sectors limit from 2560 to 8192=2E Since a superpage mapping can be us=
ed
for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers the=
 problem
on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
connected to the Intel AHCI controller due to DMAR faults=2E

The issue can also be reproduced with the following commands:
echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
                                                # v6=2E17-rc1
echo 64 > /proc/sys/vm/nr_hugepages
fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
    --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=3Dli=
baio \
    --runtime=3D30 --time_based

Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
superpages early during boot with a PCI class fixup when a Haswell
integrated graphics device is present (using INTEL_HSW_IDS from
include/drm/intel/pciids=2Eh )=2E

The issue appears to be limited to Haswell client processors: earlier
Intel Core generations do not support superpages in their IOMMUs, while
both DMAR units support superpages starting with Broadwell=2E

Tested on an ASRock H97M Pro4 mainboard (BIOS P2=2E30) with an Intel Core
i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q)=2E

Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
Reported-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Closes: https://lore=2Ekernel=2Eorg/20260929151832=2E80069-1-johnathanc@no=
vasilicon=2Edev
Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Reported-by: Aigeus <info@aigeus=2Enet>
Closes: https://lore=2Ekernel=2Eorg/56ce85d5-e0b9-407c-9a86-708111a8a509@l=
inux=2Eintel=2Ecom
Reported-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Closes: https://lore=2Ekernel=2Eorg/5ad27a97aafbc08a8702d5b90d09cd59@poste=
o=2Ede
Suggested-by: Bart Van Assche <bvanassche@acm=2Eorg>
Suggested-by: Laurence Oberman <loberman@redhat=2Ecom>
Link: https://askubuntu=2Ecom/q/1565093
Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D220693
Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D221545
Link: https://bugs=2Edebian=2Eorg/1112627
Link: https://github=2Ecom/omacom/omarchy/issues/12550
Assisted-by: LLM
Signed-off-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Co-developed-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Signed-off-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Reviewed-by: Laurence Oberman <loberman@redhat=2Ecom>
Cc: stable@vger=2Ekernel=2Eorg
---
Changes in v4:
- Resending because my email client broke the lines incorrectly
Changes in v3:
- Minor update of the loop to only call risky_device when there is a match
  to avoid warnings for devices where the quirk does not apply
  (identified by Sashiko AI review)
Changes in v2:
- Fixed a logical error in the description identified by Sashiko AI review
- Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
  DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
  include/drm/intel/pciids=2Eh as suggested by Sashiko AI review
---
 drivers/iommu/intel/iommu=2Ec | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/iommu/intel/iommu=2Ec b/drivers/iommu/intel/iommu=2Ec
index 5a2e705a2f2e=2E=2E4121656cb269 100644
--- a/drivers/iommu/intel/iommu=2Ec
+++ b/drivers/iommu/intel/iommu=2Ec
@@ -23,6 +23,7 @@
 #include <linux/syscore_ops=2Eh>
 #include <linux/tboot=2Eh>
 #include <uapi/linux/iommufd=2Eh>
+#include <drm/intel/pciids=2Eh>

 #include "iommu=2Eh"
 #include "=2E=2E/dma-iommu=2Eh"
@@ -4143,6 +4144,34 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e3=
0, quirk_iommu_rwbf);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwbf);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwbf);

+#define INTEL_DEV_ID(_id, =2E=2E=2E) (_id)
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
2=2E47=2E3

