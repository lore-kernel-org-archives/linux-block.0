Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727536;
	b=LUmveZ0kiIleJUkWUuksqQqVPERrKsZoZKLXAdAM+2xaZLm2eYwIjXV+u5yA0xxcWU5a
	 vIDOAqo75egx5fO6atvHFMS9LrChIgnEKKF5ihinvk3zPiOq8R+wGo+TGdL/DLPHSXFTm
	 C/aX2LZnZvHsFdeA5zz42OIqsBTyoVFX1j4AKnasjEnaF4mXlcpRSRRQOmziRQEfwCO6F
	 rdhgRDMPvTThQvbSlnqsq6gIRrnrMQOHmoWhnShG7KyO2s2FU5ibsBU9yR2csFGTVJYrl
	 pn4L7Mwo4OqAyTjz6pWi4dMY+hx883uxuKFpniK3wRSFWg2MNrAqbgFCqLOmCjynG9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727536;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eoLeAm0vt9G8GuQFrafotNq/howTaB4MMyhZBJ7EdPE=;
	b=hwsY+HIZAFhZgjCv/CgWw28rC1QDaHPKmbxOOxiCyEcGSiafmlEVBaTBPO40Vof2pjYl
	 qLwCl6PgZQIQQQ/RsGTisVBSEQspzPaw/YC/FwP0iDjlMs07r2gNZvO/hzldx4ntZdnUv
	 Dqf6Q9m2U2h5sSgGDNUNQLYPPs3f6Hn8Ahu0NBIXDMPbI57emdfsKiloHoeD8Q9JSbDqb
	 WNFAJLtEl+DabDO09VTL6QrNhG1EBO5WJxNkmwvyU3upq91VM9AglRSht5Eyo+bTschfH
	 r9mpO7nVSq32vhKKvSeZyjtQBdP4P9Cq8z9Zz8d25Ams3YGzpyMbZYVZ9Zzy4tjakRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=gofr9S3h;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC541606A32D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 10:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC541606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=gofr9S3h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796727531; x=1796986731;
	bh=eoLeAm0vt9G8GuQFrafotNq/howTaB4MMyhZBJ7EdPE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gofr9S3hJmfCWjQhRPP0XtFgFWdssTZFDpptKpltlRm4wD23l7pa3DuIK43bbyoFB
	 8hFuJYOfGRnUzd2AqWCqDzIKAV+anzEMDEW9M3IxqD4QpKhsoc036sd11ZWP7c3akn
	 t8tt+VOJeLjEIIO9NZhEk0nuSzEw+6AfOMQJv0cn47HzUVupgWCRBWn/bfZfYi4tHX
	 YcajfORoRmX/dbn/tgpRSjztJEU52t0KnWJT4WTGzlKcHRJ23oCum1ByWOOncTBZ+l
	 vbg6H4QSEl/ENTzBYz/hiq4T0TDnEWUfB2Zj0UCBWnpu89tLAEqU7eKKq4fEi0tlO0
	 dpooOG5VzJiyA==
Date: Tue, 08 Dec 2026 10:58:47 +0000
To: Tobias Laas <tobias.laas@posteo.de>
From: 70sp <70sp@protonmail.com>
Cc: Johnathan Chan <johnathanc@novasilicon.dev>, Laurence Oberman <loberman@redhat.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev, linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
Message-ID: <yLWmSi8HaPDvUVIX3KtSjCcST1xCLjJ1XlPOKbNt_xnXWOBS3YFde5fXqrcERVQP_Bb08w0nyGsEvIytGaUerHPrb3nDNcf6zWk30gse1Os=@protonmail.com>
In-Reply-To: <10E793F0-D57B-4F28-A449-DA5C8BFC9E1A@posteo.de>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <b60754d048d6eea9bcf8efcbc17fa3b822a374e5.camel@redhat.com> <8be5db5c24af59ff7f83a1b9de978953@posteo.de> <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com> <2DB1AA7A-ED46-4E7B-83CC-3DE5483D0DFB@posteo.de> <24bdde86205142ec5e6b08546a12c297e311126a.camel@redhat.com> <mEStaAe060mxlGEykVSPwUbNwvKyYIPJ1D_SaA8YJFSAP7sWV_o7pt7bKjk_-s_y6gMHdbq8u6dECQjigRASsktL8lvxWep5syPEIkfuXoA=@protonmail.com> <7ba600ae-656b-4bb8-af69-cf28c022b1e1@slotpi09m36> <10E793F0-D57B-4F28-A449-DA5C8BFC9E1A@posteo.de>
Feedback-ID: 144929603:user:proton
X-Pm-Message-ID: b11710b4263646db00ae986aee0da0be0396ce39
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, December 8th, 2026 at 9:13 AM, Tobias Laas <tobias.laas@posteo.=
de> wrote:

> Am 08.12.2026 03:54 schrieb Johnathan Chan:
> > On 07.12.2026 16:01, =C5=A0imon Posp=C3=ADchal wrote:
> >> Tobias should post it formally since he made the final touches. If he
> >> doesn't want to, I'll be happy to do it.
> >
> > Hi all,
> >
> > Thanks everyone for pushing this forward, and Tobias especially for
> > the testing and the bisect.
> >
> > Tobias, I agree: please go ahead and post it, and treat my earlier
> > patch as superseded by yours.
> >
> > =C5=A0imon, thanks for offering. If Tobias would rather not send it, I'=
m
> > also happy to post it as a v2 with his ID list and the corrected
> > Fixes: tag, with Tobias as Co-developed-by (Tobias, I'd need your
> > Signed-off-by then). Whichever of us Tobias prefers is fine with me.
> >
> > Tobias, your bisect also shows that my Fixes: tag was wrong. It
> > should be c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")=
,
> > as Bart's patches already have. That commit removed the recomputation
> > that limited a domain's superpage level to what all DMAR units
> > support. The changelog of my patch also blames 7c204426b818, so that
> > paragraph needs the same correction if you reuse it.
> >
> > Since your version builds on mine, you're welcome to add these above
> > your own Signed-off-by:
> >
> >     Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> >     Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> >
> > but I'm happy either way. If you keep my code or changelog text,
> > please carry over the Assisted-by: LLM tag from my patch too.
>=20
> Hi Johnathan, hi =C5=A0imon,
>=20
> thanks. I have prepared the patch below and would be happy to send it out=
. =C5=A0imon, are you fine if I add
> Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> ?
> Best regards,
> Tobias Laas
>=20
> iommu/vt-d: Disable superpages on Haswell when integrated graphics is ena=
bled
>=20
> Intel Haswell client processors have two DMAR units, one for the
> integrated graphics (dmar0) and one for all other devices (dmar1). While
> the latter supports superpages, they must be disabled when the integrated
> graphics is enabled to avoid DMAR faults. According to section 3.1 of
> volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
> and 329001-007), the BIOS is required to disable superpages in this case,
> but unfortunately some implementations don't.
>=20
> This can result in DMAR faults like:
> DMAR: DRHD: handling fault status reg 3
> DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
> 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
>=20
> Before v6.13-rc1, the superpage level used was the smallest common
> denominator across all DMAR units. Since the Haswell graphics DMAR unit
> reports SLLPS =3D 0, superpages were not used when the integrated graphic=
s
> was enabled. In this case, the BIOS only exposes one DMAR unit.
>=20
> Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> changed this by determining the supported superpage level independently
> for each DMAR unit. So the non-graphics DMAR unit can now use superpage
> mappings even though the graphics DMAR unit does not support them,
> resulting in the faults described above.
>=20
> Various non-graphics devices can trigger these when intel_iommu=3Don,
> including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
> an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f.2).
>=20
> The issue becomes easier to trigger with commit 9b8b84879d4a ("block:
> Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the default
> max_sectors limit from 2560 to 8192. Since a superpage mapping can be use=
d
> for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers th=
e problem
> on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
> connected to the Intel AHCI controller due to DMAR faults.
>=20
> The issue can also be reproduced with the following commands:
> echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
>                                                 # v6.17-rc1
> echo 64 > /proc/sys/vm/nr_hugepages
> fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
>     --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=3Dl=
ibaio \
> =09--runtime=3D30 --time_based
>=20
> Since passing intel_iommu=3Don,sp_off avoids the problem, disable superpa=
ges
> early during boot with a PCI fixup when a Haswell integrated graphics
> device is present (with IDs from include/drm/intel/pciids.h ).
>=20
> The issue appears to be limited to Haswell client processors: earlier
> Intel Core generations do not support superpages in their IOMMUs, while
> both DMAR units support superpages starting with Broadwell.
>=20
> Tested on a ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel Core
> i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
>=20
> Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> Closes: https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasil=
icon.dev
> Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Closes: https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linu=
x.intel.com
> Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Reported-by: Aigeus <info@aigeus.net>
> Closes: https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.d=
e
> Reported-by: Tobias Laas <tobias.laas@posteo.de>
> Suggested-by: Bart Van Assche <bvanassche@acm.org>
> Suggested-by: Laurence Oberman <loberman@redhat.com>
> Suggested-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Link: https://askubuntu.com/q/1565093
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> Link: https://bugs.debian.org/1112627
> Link: https://github.com/omacom/omarchy/issues/12550
> Assisted-by: LLM
> Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Tested-by: Tobias Laas <tobias.laas@posteo.de>
> Cc: stable@vger.kernel.org
>=20
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..28ead5dfa009 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -4143,6 +4143,76 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e=
30, quirk_iommu_rwbf);
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwbf);
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwbf);
>=20
> +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> +{
> +=09if (risky_device(dev))
> +=09=09return;
> +=09pci_info(dev, "Disabling IOMMU superpages\n");
> +=09intel_iommu_superpage =3D 0;
> +}
> +
> +/* Haswell requires superpages to be disabled when integrated graphics i=
s enabled */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A02, quirk_iommu_no_sup=
erpage); /* ULT GT1 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A06, quirk_iommu_no_sup=
erpage); /* ULT GT1 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0A, quirk_iommu_no_sup=
erpage); /* ULT GT1 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0B, quirk_iommu_no_sup=
erpage); /* ULT GT1 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0E, quirk_iommu_no_sup=
erpage); /* ULX GT1 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0402, quirk_iommu_no_sup=
erpage); /* GT1 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0406, quirk_iommu_no_sup=
erpage); /* GT1 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040A, quirk_iommu_no_sup=
erpage); /* GT1 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040B, quirk_iommu_no_sup=
erpage); /* GT1 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040E, quirk_iommu_no_sup=
erpage); /* GT1 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C02, quirk_iommu_no_sup=
erpage); /* SDV GT1 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C06, quirk_iommu_no_sup=
erpage); /* SDV GT1 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0A, quirk_iommu_no_sup=
erpage); /* SDV GT1 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0B, quirk_iommu_no_sup=
erpage); /* SDV GT1 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0E, quirk_iommu_no_sup=
erpage); /* SDV GT1 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D02, quirk_iommu_no_sup=
erpage); /* CRW GT1 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D06, quirk_iommu_no_sup=
erpage); /* CRW GT1 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0A, quirk_iommu_no_sup=
erpage); /* CRW GT1 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0B, quirk_iommu_no_sup=
erpage); /* CRW GT1 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0E, quirk_iommu_no_sup=
erpage); /* CRW GT1 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A12, quirk_iommu_no_sup=
erpage); /* ULT GT2 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A16, quirk_iommu_no_sup=
erpage); /* ULT GT2 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1A, quirk_iommu_no_sup=
erpage); /* ULT GT2 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1B, quirk_iommu_no_sup=
erpage); /* ULT GT2 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1E, quirk_iommu_no_sup=
erpage); /* ULX GT2 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0412, quirk_iommu_no_sup=
erpage); /* GT2 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0416, quirk_iommu_no_sup=
erpage); /* GT2 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041A, quirk_iommu_no_sup=
erpage); /* GT2 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041B, quirk_iommu_no_sup=
erpage); /* GT2 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041E, quirk_iommu_no_sup=
erpage); /* GT2 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C12, quirk_iommu_no_sup=
erpage); /* SDV GT2 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C16, quirk_iommu_no_sup=
erpage); /* SDV GT2 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1A, quirk_iommu_no_sup=
erpage); /* SDV GT2 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1B, quirk_iommu_no_sup=
erpage); /* SDV GT2 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1E, quirk_iommu_no_sup=
erpage); /* SDV GT2 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D12, quirk_iommu_no_sup=
erpage); /* CRW GT2 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D16, quirk_iommu_no_sup=
erpage); /* CRW GT2 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1A, quirk_iommu_no_sup=
erpage); /* CRW GT2 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1B, quirk_iommu_no_sup=
erpage); /* CRW GT2 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1E, quirk_iommu_no_sup=
erpage); /* CRW GT2 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A22, quirk_iommu_no_sup=
erpage); /* ULT GT3 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A26, quirk_iommu_no_sup=
erpage); /* ULT GT3 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2A, quirk_iommu_no_sup=
erpage); /* ULT GT3 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2B, quirk_iommu_no_sup=
erpage); /* ULT GT3 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2E, quirk_iommu_no_sup=
erpage); /* ULT GT3 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0422, quirk_iommu_no_sup=
erpage); /* GT3 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0426, quirk_iommu_no_sup=
erpage); /* GT3 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042A, quirk_iommu_no_sup=
erpage); /* GT3 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042B, quirk_iommu_no_sup=
erpage); /* GT3 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042E, quirk_iommu_no_sup=
erpage); /* GT3 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C22, quirk_iommu_no_sup=
erpage); /* SDV GT3 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C26, quirk_iommu_no_sup=
erpage); /* SDV GT3 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2A, quirk_iommu_no_sup=
erpage); /* SDV GT3 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2B, quirk_iommu_no_sup=
erpage); /* SDV GT3 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2E, quirk_iommu_no_sup=
erpage); /* SDV GT3 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D22, quirk_iommu_no_sup=
erpage); /* CRW GT3 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D26, quirk_iommu_no_sup=
erpage); /* CRW GT3 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2A, quirk_iommu_no_sup=
erpage); /* CRW GT3 server */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2B, quirk_iommu_no_sup=
erpage); /* CRW GT3 reserved */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2E, quirk_iommu_no_sup=
erpage); /* CRW GT3 reserved */
> +
>  #define GGC 0x52
>  #define GGC_MEMORY_SIZE_MASK=09(0xf << 8)
>  #define GGC_MEMORY_SIZE_NONE=09(0x0 << 8)
>=20
>=20
>=20
>=20
> > In case they're useful, here are two other reports of the same 0x0c
> > fault (HD Audio on an ASRock Z97 board, and a dGPU plus AHCI SSD on a
> > Crystal Well MacBook Pro):
> >
> >     https://bugs.debian.org/1112627 (archived, no fix)
> >     https://github.com/omacom/omarchy/issues/12550 (open)
> >
> > Once it's posted I'll test it on my i5-4690K (Z97, iGPU 8086:0412
> > enabled, AHCI) and reply with a Tested-by.
> >
> > Thanks,
> > Johnathan
>=20

Hello,

I really appreciate the offer to also be included. Yes, you may include me =
and thank you very much.

The patch note you wrote is really good. Summarizes our findings perfectly.=
 Basically every useful information is in there.

I am really glad that we managed to shed more light on this. Also, it's gre=
at that this actually got somewhere, when I started my regression thread, i=
t seemed like I was the only one with this.

I am sorry that I messed up Johnathan's name in my last message.

Thanks to everybody who wrote anything in these regression threads.

I hope this is the good ending and won't backfire one day in some unforesee=
n circumstances.

Best regards,
=C5=A0imon Posp=C3=ADchal
