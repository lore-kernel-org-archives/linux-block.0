Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324371;
	b=Z2urKdNBGFVOayrJ4VMdg0DHpQMWsTMMmlmHa+k3up/UqLPGTcC9cx0NdyIpDSv/wEPE
	 882hXRdyajsrOTmViYwvGS3ExW/k8CwDthydKXit8Lt7YYOALwGsAIkjyPjQqpFNS+OSA
	 7Kh6mRMIAx2rWw0A/ELoTJuopij+/nG5q/qkFB7i1slijbqKbDFofrr/SQVuVIX13HDK+
	 gFUThHqFGuweNFHR3tl/a/S64GJZxO6gg0uk4h+DvKyvyz7z/vauluRGim+amrPuE3pBy
	 33eNqU8onguWYJfCDY67AkCqfIaEX5jVe0NUPyfs17cC+DW6vaIl3dqMcdnF0jyv6XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JhHW9mdiy9DOrkrtz5Vq5pngLx+gHYcRSR3PckXdpmo=;
	b=Ff1tRcyzncp+Ej/b/evSXLZbb8iia+Cj6PlM14gPKmQ96NI3h93FYwPOzVhiUqPTmpyU
	 03wMxnHFEcCQ0gAnH71l8/Gr4wpuWOi6oK1sr1z2lN/Wp/Wkwz+H4GfhG66x3T8nIydGM
	 z8pAg4v+CEso0+sXfOnY4REj7lve77R//eq4UB8ke+y6DwFrSEBK49WxXEJl1G6xylhi1
	 tPfTYLhLFNMFVcy09906ZLHheO/v3UeeBfgCK2w1xjEnvCSxUWDA5oY+F3IhAUre3k50h
	 jerEGvoZtU89l5ut1/ZgKbSUXesUwl1kDnQHee23iDc/4Mm60SWMrttA6OKc6COv8+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=D9qq3cj1;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F16606A31F
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 08:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=D9qq3cj1
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 8D46C240104
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 09:46:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797324368;
	bh=JhHW9mdiy9DOrkrtz5Vq5pngLx+gHYcRSR3PckXdpmo=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=D9qq3cj1hIsecfgtDtNeQZspMb1HNvXPaevxWF0HXYzvkZXuc8MPcx924G+AsT8pw
	 JwZrvfg/73+E4ZTnCpu6OU5c3D/FpLP5hMACYN9kWlDQ7a45KthHQIAo+ka7xFvCLn
	 W7fx3IZsPAjPGyjohQ9O4DwFJKW95UxtSWP4c6jzT/DicRRr4a7Zwo/4XK6rD/2UTG
	 oWMo5zLiUDjNBSpvWyNhROIV4bHoQ2ydSWPTRHzXZG2PnKDJPfSffaFY8VlOX5cv+o
	 VJmMPkW8vjeTy4g7ZDrXqvNe82JB02aqDsOu7WYXaLxh9NCPGkSNaH8YN+rfAFe+iJ
	 wN6D55fV1RYNQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jpVy41cGVz9rxF;
	Tue, 15 Dec 2026 09:46:04 +0100 (CET)
Date: Tue, 15 Dec 2026 08:46:07 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Laurence Oberman <loberman@redhat.com>
CC: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>,
 Baolu Lu <baolu.lu@linux.dev>, linux-block@vger.kernel.org,
 linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: [PATCH v5] iommu/vt-d: Disable superpages on Haswell when integrated
In-Reply-To: <691caaea93878178f90805465a34c10e5f0d9538.camel@redhat.com>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de> <20261211230317.809355-1-lsobala1@gmail.com> <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com> <691caaea93878178f90805465a34c10e5f0d9538.camel@redhat.com>
Message-ID: <1D6C3FC3-9A6D-4D4B-A8D9-1FC7F3D0B8A6@posteo.de>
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
for I/O requests when max_sectors >=3D 4089, this change uncovers the prob=
lem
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
Closes: https://lore=2Ekernel=2Eorg/56ce85d5-e0b9-407c-9a86-708111a8a509@l=
inux=2Eintel=2Ecom
Reported-by: Aigeus <info@aigeus=2Enet>
Closes: https://lore=2Ekernel=2Eorg/4jYFZS1pGVz2ScQ9@mailsubfra1001=2Eprot=
onmail=2Ech
Reported-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Closes: https://lore=2Ekernel=2Eorg/5ad27a97aafbc08a8702d5b90d09cd59@poste=
o=2Ede
Reported-by: =C5=81ukasz Sobala <lsobala1@gmail=2Ecom>
Closes: https://lore=2Ekernel=2Eorg/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJ=
jB6ihbuFLbxAJBQ@mail=2Egmail=2Ecom
Suggested-by: Bart Van Assche <bvanassche@acm=2Eorg>
Suggested-by: Laurence Oberman <loberman@redhat=2Ecom>
Suggested-by: =C5=81ukasz Sobala <lsobala1@gmail=2Ecom>
Suggested-by: Baolu Lu <baolu=2Elu@linux=2Eintel=2Ecom>
Link: https://askubuntu=2Ecom/q/1565093
Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D220693
Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D221545
Link: https://bugs=2Edebian=2Eorg/1112627
Link: https://github=2Ecom/omacom/omarchy/issues/12550
Link: https://github=2Ecom/omacom/omarchy/issues/14160
Link: https://lore=2Ekernel=2Eorg/03b47c34-ba4b-e91a-21a9-086dffdf8dce@yaw=
k=2Eat
Signed-off-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Co-developed-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Signed-off-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Reviewed-by: Laurence Oberman <loberman@redhat=2Ecom>
Tested-by: =C5=81ukasz Sobala <lsobala1@gmail=2Ecom>
Tested-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Cc: stable@vger=2Ekernel=2Eorg
---
Chnages in v5:
- Move the early return from the for loop to a separate if statement for
  better readability (suggested by Baolu Lu)
- Skip the quirk if no iommu was detected to avoid a misleading log entry
  (suggested by =C5=81ukasz Sobala)
- Add =C5=81ukasz Sobala's report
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
 drivers/iommu/intel/iommu=2Ec | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/iommu/intel/iommu=2Ec b/drivers/iommu/intel/iommu=2Ec
index 5a2e705a2f2e=2E=2Ed4a9301c0cac 100644
--- a/drivers/iommu/intel/iommu=2Ec
+++ b/drivers/iommu/intel/iommu=2Ec
@@ -23,6 +23,7 @@
 #include <linux/syscore_ops=2Eh>
 #include <linux/tboot=2Eh>
 #include <uapi/linux/iommufd=2Eh>
+#include <drm/intel/pciids=2Eh>

 #include "iommu=2Eh"
 #include "=2E=2E/dma-iommu=2Eh"
@@ -4143,6 +4144,37 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e3=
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
+
+	if (!iommu_detected || !intel_iommu_superpage)
+		return;
+	/*
+	 * Haswell requires superpages to be disabled when integrated
+	 * graphics is enabled
+	 */
+	for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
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
+DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL, PCI_ANY_ID,
+			       PCI_BASE_CLASS_DISPLAY, 16,
+			       quirk_iommu_no_superpage);
+
 #define GGC 0x52
 #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
 #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)
--=20
2=2E47=2E3
