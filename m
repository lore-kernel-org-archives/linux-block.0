Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819274;
	b=VsP+uD9r+nhLeIo30abwNCP17aBFJ9pili6j7YUrGM/ZMC1ZgTJgFf4+4G7IZcG+eZ2G
	 C39V4Ds6ICSG5khaXjYBkVh4aSqRpCmI+ekb58ZkY5zPDb40V2CIKgtJKg7htw0hgupZS
	 n4dMW66A5hBmmpxYDsz3irhnu1xCP9+BOYIt7eq9nDV4OoH+d/o+qrJm0PFUM5R+nduWo
	 9qF076mtjYTGra5xBcALMIpEQYfJILfdEmi2jLQW2paSQtOhZYbiZ6T+LwQle1ynUI0RA
	 YVokIOT/1GMSRNqtA1Hq9zaTOllyyPHrc/i33kLjchC3mdDMzfY3JxGVAllpmczThxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4Yq9xjP1rQXwzHCVjBJoDcaC2dp7H6R5e/lKvevSfb8=;
	b=4sVBhjZkT5UrPYWZ3YBm3ny7iw4n22FNNJTxNZyjxbcgLpv9cca6tgHL0z5LKjPY8eol
	 amdIVLTZq9yyGioMvHt2sPon+7yVxwikjyxfn1srDY+HLd/QMsn65UaF+re2DooZ+tS81
	 7gtusgYc0ucQWt//KjWtkdfuZ2EFMbz4kAifqdLKXctt0Z5/6hotmHPfNdjokuLrZJwLm
	 g4jdUGD9bVl2ohw4rUKy5xoHV/nq4FW7wnC7BY5Q8Zm5qkfOVyk7nvpLWCp/NwasoG7wY
	 UDrzRaHq1mDr7ReN8/3riVu/mRbKoBYWsQOWbbhtDxok6TKAWcHaPd5CzprAvIMAdLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=GAXbYst6;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36E9606A334
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 12:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F36E9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=GAXbYst6
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 77AA6240101
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 13:27:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796819265;
	bh=4Yq9xjP1rQXwzHCVjBJoDcaC2dp7H6R5e/lKvevSfb8=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=GAXbYst60qOUDGvUCkq42oqB8t/p0eoYxb/j+P/2zG2VHeioYdbW2myk1SE1YdXYZ
	 tYWx/0iW0BYY2vb0w0tH0xWKJABmcw3AdOW8xZAgop6mun4Kt8U1xADVN2LvfQS/v0
	 S+QzoG4bZLPkDIxGaEA0aXWkwiccMlVWKAMcdUfmszMh+b48iaMILeDcphu6PkBbHA
	 SAPKgQRBX4FgGfrz2qKzlXkzcCtO+Bdf1ZrxaoToeTAwxJWFm0YFCB20aU4D0HWSML
	 yvPsl2PJr/VIqJLhoPbsEo4CmuxmKGruWDKFImpTiDR09Yz4Teq2yRWsKnzUrnWDSI
	 n1tpZWgwVxuEg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jkw8Y3BDsz6v0p;
	Wed,  9 Dec 2026 13:27:40 +0100 (CET)
Date: Wed, 09 Dec 2026 12:27:44 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org
CC: sashiko-reviews@lists.linux.dev, Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Laurence Oberman <loberman@redhat.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: =?US-ASCII?Q?=5BPATCH_v2=5D_iommu/vt-d=3A_Disable_superpages_on?=
 =?US-ASCII?Q?_Haswell_when_integrated_graphics_is_enabled?=
In-Reply-To: <sashiko-outbox-256317@kernel.org>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de> <sashiko-outbox-256317@kernel.org>
Message-ID: <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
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
but unfortunately some implementations don't=2E

This can result in DMAR faults like:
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

The issue becomes easier to trigger with commit 9b8b84879d4a ("block:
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

Since passing intel_iommu=3Don,sp_off avoids the problem, disable superpag=
es
early during boot with a PCI fixup when a Haswell integrated graphics
device is present (with IDs from include/drm/intel/pciids=2Eh )=2E

The issue appears to be limited to Haswell client processors: earlier
Intel Core generations do not support superpages in their IOMMUs, while
both DMAR units support superpages starting with Broadwell=2E

Tested on an ASRock H97M Pro4 mainboard (BIOS P2=2E30) with an Intel Core
i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q)=2E

Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
Closes: https://lore=2Ekernel=2Eorg/20260929151832=2E80069-1-johnathanc@no=
vasilicon=2Edev
Reported-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Closes: https://lore=2Ekernel=2Eorg/56ce85d5-e0b9-407c-9a86-708111a8a509@l=
inux=2Eintel=2Ecom
Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Reported-by: Aigeus <info@aigeus=2Enet>
Closes: https://lore=2Ekernel=2Eorg/5ad27a97aafbc08a8702d5b90d09cd59@poste=
o=2Ede
Reported-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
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
Cc: stable@vger=2Ekernel=2Eorg
---
Changes in v2:
- Fixed a logical error in the description identified by Sashiko AI review
- Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
  DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
  include/drm/intel/pciids=2Eh as suggested by Sashiko AI review
---
 drivers/iommu/intel/iommu=2Ec | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iommu/intel/iommu=2Ec b/drivers/iommu/intel/iommu=2Ec
index 5a2e705a2f2e=2E=2E7c1ccaea7016 100644
--- a/drivers/iommu/intel/iommu=2Ec
+++ b/drivers/iommu/intel/iommu=2Ec
@@ -23,6 +23,7 @@
 #include <linux/syscore_ops=2Eh>
 #include <linux/tboot=2Eh>
 #include <uapi/linux/iommufd=2Eh>
+#include <drm/intel/pciids=2Eh>

 #include "iommu=2Eh"
 #include "=2E=2E/dma-iommu=2Eh"
@@ -4143,6 +4144,33 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e3=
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
+	if (risky_device(dev))
+		return;
+	/*
+	 * Haswell requires superpages to be disabled when integrated
+	 * graphics is enabled
+	 */
+	for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
+		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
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
