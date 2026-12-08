Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717637;
	b=wlqkVJEroplrJpV1ZUcawKnxi78rMHxVRYVOIGXQ0rVT9tcy2tROyNtqbC8AxPjFS8Ez
	 +YrctlwELgCfff3iMFXDmVhmDoSeB4kXOz4dIJgVDtUs24uXK//ho8oIHZWAUBnfLYqaX
	 DD3EON5JcePD9RStThuZr39Gpzv2sa2qMXLx5lToCiedsKVJQedRmJpu3ATXN9D+F4Ydo
	 /xCYL5fc2/vDE+4kKs/ik9lK1FRDLC5iFEYX/iajQlTcGCib2OP+GiYBxtdDW2abHeWtI
	 wY69wNKEuncQJxXdOednJ4m6nrFE0eweD/o/vG0oPpswOb7GL+ZENlBKPd/t+jfmQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5WYXik36l5vxo1t9XFVPk4lOH8qwWfFm3PQPQEntp5o=;
	b=X6yg9orW3pdkhKOtBpTsK4/Li7+QBd4I/GckzZtw9e8Zrp3S+SJA3TYL73xrC67G+Tpy
	 iYabyK9cV0rtu1zdE0kG8pimD33k+s+mzb+rWR4a5mY7YfV0npWJkZ43v2izA1mYefrsK
	 0rh94qBdlgDJEe0IaL/bUxzhOhe9aAjdYOvwsmUM72lfkaGFNNq65EURoBy5FJVd/51u7
	 9VSkMH4bEV3GEbuEdfiNv26xYV397/rYsp7zdZRQFFS0VdA+meSXJjuQ+1Z0jGN5COOZD
	 s4DSvNKpAHUpN7QIVh7jwjy+p5+cHg3boRKA3iOuROs0Qnb1sz1CQdEnnAif2+K1FXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=lU9ehDyW;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E935606A335
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 08:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E935606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=lU9ehDyW
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id D1A73240103
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 09:13:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796717627;
	bh=5WYXik36l5vxo1t9XFVPk4lOH8qwWfFm3PQPQEntp5o=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=lU9ehDyWdRiLLR4g0r5H8Qwy1Tda8r9JCq8rPedpRvt3Jqmve+7i93U0Dh4gNNKFk
	 dtgtq0SdzMFFxdWDAM5aRSWMwvm/UzdVQg33MQZtKuja1FFyKkvD8rv+gI6g2BEBUG
	 kBaarEFs3zMVGyHGqeOCiyPXMobtXqk8oxRHREwA+lZfXUMMcOcz8axPmViVSqJTKc
	 /YUbP1NKA7MZfhWqIANGJv9U6GL+9PlkjXkLaItxLwXMq97xoHQXvwxlDP///slFXT
	 Xasf00LTI15M0qCUZU+dLp96oQNJQBF0b099WbrEoY6xujovNLDbx/IWySYyyT7WEe
	 7vOWBezoT0aHA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jkBZ05Y2tz9rxV;
	Tue,  8 Dec 2026 09:13:44 +0100 (CET)
Date: Tue, 08 Dec 2026 08:13:47 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Johnathan Chan <johnathanc@novasilicon.dev>, 70sp <70sp@protonmail.com>
CC: Laurence Oberman <loberman@redhat.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 regressions@lists.linux.dev, linux-block@vger.kernel.org,
 linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>,
 Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>
Subject: =?US-ASCII?Q?Re=3A_=5BREGRESSION=5D_DMAR_fault_?=
 =?US-ASCII?Q?by_Intel_H97_SATA_controller_?=
 =?US-ASCII?Q?since_=22block=3A_Increase_BLK=5FDE?=
 =?US-ASCII?Q?F=5FMAX=5FSECTORS=5FCAP=22_=286=2E17-rc1=29?=
In-Reply-To: <7ba600ae-656b-4bb8-af69-cf28c022b1e1@slotpi09m36>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev> <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info> <82B1AB2F-EC1F-4A79-B791-9C14FAFD6F62@posteo.de> <b60754d048d6eea9bcf8efcbc17fa3b822a374e5.camel@redhat.com> <8be5db5c24af59ff7f83a1b9de978953@posteo.de> <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com> <2DB1AA7A-ED46-4E7B-83CC-3DE5483D0DFB@posteo.de> <24bdde86205142ec5e6b08546a12c297e311126a.camel@redhat.com> <mEStaAe060mxlGEykVSPwUbNwvKyYIPJ1D_SaA8YJFSAP7sWV_o7pt7bKjk_-s_y6gMHdbq8u6dECQjigRASsktL8lvxWep5syPEIkfuXoA=@protonmail.com> <7ba600ae-656b-4bb8-af69-cf28c022b1e1@slotpi09m36>
Message-ID: <10E793F0-D57B-4F28-A449-DA5C8BFC9E1A@posteo.de>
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

Am 08=2E12=2E2026 03:54 schrieb Johnathan Chan:
> On 07=2E12=2E2026 16:01, =C5=A0imon Posp=C3=ADchal wrote:
>> Tobias should post it formally since he made the final touches=2E If he
>> doesn't want to, I'll be happy to do it=2E
>=20
> Hi all,
>=20
> Thanks everyone for pushing this forward, and Tobias especially for
> the testing and the bisect=2E
>=20
> Tobias, I agree: please go ahead and post it, and treat my earlier
> patch as superseded by yours=2E
>=20
> =C5=A0imon, thanks for offering=2E If Tobias would rather not send it, I=
'm
> also happy to post it as a v2 with his ID list and the corrected
> Fixes: tag, with Tobias as Co-developed-by (Tobias, I'd need your
> Signed-off-by then)=2E Whichever of us Tobias prefers is fine with me=2E
>=20
> Tobias, your bisect also shows that my Fixes: tag was wrong=2E It
> should be c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()"),
> as Bart's patches already have=2E That commit removed the recomputation
> that limited a domain's superpage level to what all DMAR units
> support=2E The changelog of my patch also blames 7c204426b818, so that
> paragraph needs the same correction if you reuse it=2E
>=20
> Since your version builds on mine, you're welcome to add these above
> your own Signed-off-by:
>=20
>     Co-developed-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
>     Signed-off-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
>=20
> but I'm happy either way=2E If you keep my code or changelog text,
> please carry over the Assisted-by: LLM tag from my patch too=2E

Hi Johnathan, hi =C5=A0imon,

thanks=2E I have prepared the patch below and would be happy to send it ou=
t=2E =C5=A0imon, are you fine if I add
Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
?
Best regards,=20
Tobias Laas

iommu/vt-d: Disable superpages on Haswell when integrated graphics is enab=
led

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
was enabled=2E In this case, the BIOS only exposes one DMAR unit=2E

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

Tested on a ASRock H97M Pro4 mainboard (BIOS P2=2E30) with an Intel Core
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
Suggested-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Link: https://askubuntu=2Ecom/q/1565093
Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D220693
Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D221545
Link: https://bugs=2Edebian=2Eorg/1112627
Link: https://github=2Ecom/omacom/omarchy/issues/12550
Assisted-by: LLM
Signed-off-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Co-developed-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Signed-off-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Tested-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Cc: stable@vger=2Ekernel=2Eorg

diff --git a/drivers/iommu/intel/iommu=2Ec b/drivers/iommu/intel/iommu=2Ec
index 5a2e705a2f2e=2E=2E28ead5dfa009 100644
--- a/drivers/iommu/intel/iommu=2Ec
+++ b/drivers/iommu/intel/iommu=2Ec
@@ -4143,6 +4143,76 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e3=
0, quirk_iommu_rwbf);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwbf);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwbf);

+static void quirk_iommu_no_superpage(struct pci_dev *dev)
+{
+	if (risky_device(dev))
+		return;
+	pci_info(dev, "Disabling IOMMU superpages\n");
+	intel_iommu_superpage =3D 0;
+}
+
+/* Haswell requires superpages to be disabled when integrated graphics is=
 enabled */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A02, quirk_iommu_no_supe=
rpage); /* ULT GT1 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A06, quirk_iommu_no_supe=
rpage); /* ULT GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0A, quirk_iommu_no_supe=
rpage); /* ULT GT1 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0B, quirk_iommu_no_supe=
rpage); /* ULT GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0E, quirk_iommu_no_supe=
rpage); /* ULX GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0402, quirk_iommu_no_supe=
rpage); /* GT1 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0406, quirk_iommu_no_supe=
rpage); /* GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040A, quirk_iommu_no_supe=
rpage); /* GT1 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040B, quirk_iommu_no_supe=
rpage); /* GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040E, quirk_iommu_no_supe=
rpage); /* GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C02, quirk_iommu_no_supe=
rpage); /* SDV GT1 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C06, quirk_iommu_no_supe=
rpage); /* SDV GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0A, quirk_iommu_no_supe=
rpage); /* SDV GT1 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0B, quirk_iommu_no_supe=
rpage); /* SDV GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0E, quirk_iommu_no_supe=
rpage); /* SDV GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D02, quirk_iommu_no_supe=
rpage); /* CRW GT1 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D06, quirk_iommu_no_supe=
rpage); /* CRW GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0A, quirk_iommu_no_supe=
rpage); /* CRW GT1 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0B, quirk_iommu_no_supe=
rpage); /* CRW GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0E, quirk_iommu_no_supe=
rpage); /* CRW GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A12, quirk_iommu_no_supe=
rpage); /* ULT GT2 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A16, quirk_iommu_no_supe=
rpage); /* ULT GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1A, quirk_iommu_no_supe=
rpage); /* ULT GT2 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1B, quirk_iommu_no_supe=
rpage); /* ULT GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1E, quirk_iommu_no_supe=
rpage); /* ULX GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0412, quirk_iommu_no_supe=
rpage); /* GT2 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0416, quirk_iommu_no_supe=
rpage); /* GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041A, quirk_iommu_no_supe=
rpage); /* GT2 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041B, quirk_iommu_no_supe=
rpage); /* GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041E, quirk_iommu_no_supe=
rpage); /* GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C12, quirk_iommu_no_supe=
rpage); /* SDV GT2 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C16, quirk_iommu_no_supe=
rpage); /* SDV GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1A, quirk_iommu_no_supe=
rpage); /* SDV GT2 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1B, quirk_iommu_no_supe=
rpage); /* SDV GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1E, quirk_iommu_no_supe=
rpage); /* SDV GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D12, quirk_iommu_no_supe=
rpage); /* CRW GT2 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D16, quirk_iommu_no_supe=
rpage); /* CRW GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1A, quirk_iommu_no_supe=
rpage); /* CRW GT2 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1B, quirk_iommu_no_supe=
rpage); /* CRW GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1E, quirk_iommu_no_supe=
rpage); /* CRW GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A22, quirk_iommu_no_supe=
rpage); /* ULT GT3 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A26, quirk_iommu_no_supe=
rpage); /* ULT GT3 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2A, quirk_iommu_no_supe=
rpage); /* ULT GT3 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2B, quirk_iommu_no_supe=
rpage); /* ULT GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2E, quirk_iommu_no_supe=
rpage); /* ULT GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0422, quirk_iommu_no_supe=
rpage); /* GT3 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0426, quirk_iommu_no_supe=
rpage); /* GT3 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042A, quirk_iommu_no_supe=
rpage); /* GT3 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042B, quirk_iommu_no_supe=
rpage); /* GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042E, quirk_iommu_no_supe=
rpage); /* GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C22, quirk_iommu_no_supe=
rpage); /* SDV GT3 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C26, quirk_iommu_no_supe=
rpage); /* SDV GT3 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2A, quirk_iommu_no_supe=
rpage); /* SDV GT3 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2B, quirk_iommu_no_supe=
rpage); /* SDV GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2E, quirk_iommu_no_supe=
rpage); /* SDV GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D22, quirk_iommu_no_supe=
rpage); /* CRW GT3 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D26, quirk_iommu_no_supe=
rpage); /* CRW GT3 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2A, quirk_iommu_no_supe=
rpage); /* CRW GT3 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2B, quirk_iommu_no_supe=
rpage); /* CRW GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2E, quirk_iommu_no_supe=
rpage); /* CRW GT3 reserved */
+
 #define GGC 0x52
 #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
 #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)




> In case they're useful, here are two other reports of the same 0x0c
> fault (HD Audio on an ASRock Z97 board, and a dGPU plus AHCI SSD on a
> Crystal Well MacBook Pro):
>=20
>     https://bugs=2Edebian=2Eorg/1112627 (archived, no fix)
>     https://github=2Ecom/omacom/omarchy/issues/12550 (open)
>=20
> Once it's posted I'll test it on my i5-4690K (Z97, iGPU 8086:0412
> enabled, AHCI) and reply with a Tested-by=2E
>=20
> Thanks,
> Johnathan
