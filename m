Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200296;
	b=UGgHD3NW507JqJqM8zLweZHmOdK4AWgTtp9GAZbNM/fO5OP05ACSTYIWep62eD5IhUxC
	 8Prg38i+BQ60bZ8LEMx6a+ZtYXP/sBScTcyhkd3afRilX0rZo85mCHPJzscVT5rfVENDP
	 QkM/Z3Y6q3XS6zDt539h1itPE+zuP5gi68FjnlrObclJ95Ss3ITn46u4mvkyW9ukPOTOQ
	 Cmcexr9qL+MiUlwJr0e1HDRbKSTjM3vXxF4VGpRyUYWJ9rGEMCP6jpCxrxHyfY2485bMB
	 HCbHqG2zJ1hQReW71804Itfcr/8EBv16W6zR/Mg76xshicLTkxrNSlJIT6Cnq4YCFAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GhWXoX+UPZD0FkgzQB/FI3HgjDJNA6BET1a2dHft5k4=;
	b=muflB9I4ZO6R2A/4iceezq+GohGO1+ya0UNngWl/Jfnrrtg0MtCYDSCyxCI2vAcGI35+
	 4XIVn1AoyAXnPB15DWxD3YTo6ivtP9ga+haxg/0k1OS9mAzthALhLSYswOaahAln7eC3A
	 TTk3p0jcwujtmUPicIBiUK8qYwTG8chYs5JS8fUxbs/Yp+FPRlyPyL2KivSDhtQhEqadT
	 0dmMuv49OPFxggqCmPt7BI7ZyDCZ3gRAvFeTJ1T3jtuxVSkbxGZkhu9TI8zzTocirShTC
	 wAk5I1rEiiJK6nz9s4eDv8/i6z/GWbdG+tuDBRtMHji17KxzN0h9ggjmPG/OPJPYf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=eesu2Elp;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F706606A31D
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 22:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F706606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=eesu2Elp
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id D8E89240029
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 23:18:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797200282;
	bh=GhWXoX+UPZD0FkgzQB/FI3HgjDJNA6BET1a2dHft5k4=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=eesu2ElpfOMaL1SIJ3aeIGwVaTzyNzNyMnfAueEDdSnCwfXohHJZRjQALkIgvIzqn
	 ONCIDwJ4NaVjCy42i6tiNorArlOnvKxcaamBA7gS3hkbDCJihf77e4JfRjhMcKQ0Jz
	 f5VkHXkcUH3I78pfl12BJdeScB0LM1QfoWOgIg0CzVYCtWeJ7dX0JTijINXb5s5f7u
	 3Wl6V01nLjMkZnlXQb/1uJ8HTWnP1T8BRg8ahMQmLLsr58H91Vy/ij2t7XDeUcAbXm
	 jci9ILwrVwMNmBSE+d6q1ytVUtJXwIsS/WIdQVXi4xjH4fnr2Uxv/j9iPHpJOORU+U
	 p5BOXtSaCV8qA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jnd3q59Ltz6v4D;
	Sun, 13 Dec 2026 23:17:59 +0100 (CET)
Date: Sun, 13 Dec 2026 22:18:01 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: David Laight <david.laight.linux@gmail.com>
CC: Baolu Lu <baolu.lu@linux.intel.com>, Laurence Oberman <loberman@redhat.com>,
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev, Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>,
 Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>,
 Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v4=5D_iommu/vt-d=3A_Disable_superpages_?=
 =?US-ASCII?Q?on_Haswell_when_integrated_graphics_is_enabled?=
In-Reply-To: <20261213103130.4117b1ae@pumpkin>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de> <sashiko-outbox-256317@kernel.org> <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de> <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com> <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de> <c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com> <20261213103130.4117b1ae@pumpkin>
Message-ID: <0F1E398F-1347-4554-B354-768F696F8FA3@posteo.de>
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

Am 13=2E12=2E2026 11:31 schrieb David Laight:
> On Sun, 13 Dec 2026 16:20:47 +0800
> Baolu Lu <baolu=2Elu@linux=2Eintel=2Ecom> wrote:
>=20
>> On 12/10/2026 4:00 PM, Tobias Laas wrote:
>> > Intel Haswell client processors have two DMAR units, one for the
>> > integrated graphics (dmar0) and one for all other devices (dmar1)=2E =
While
>> > the latter supports superpages, they must be disabled when the integr=
ated
>> > graphics is enabled to avoid DMAR faults=2E According to section 3=2E=
1 of
>> > volume 1 of the Intel Haswell client datasheets (328897-010, 328901-0=
06
>> > and 329001-007), the BIOS is required to disable superpages in this c=
ase,
>> > but unfortunately some implementations fail to do so=2E
>> >
>> > This can result in DMAR faults such as:
>> > DMAR: DRHD: handling fault status reg 3
>> > DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f=2E2] fault add=
r
>> > 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
>> >
>> > Before v6=2E13-rc1, the superpage level used was the smallest common
>> > denominator across all DMAR units=2E Since the Haswell graphics DMAR =
unit
>> > reports SLLPS =3D 0, superpages were not used when the integrated gra=
phics
>> > was enabled=2E In this case, the BIOS exposes two DMAR units; it only
>> > exposes one DMAR unit when integrated graphics is disabled=2E
>> >
>> > Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
>> > changed this by determining the supported superpage level independent=
ly
>> > for each DMAR unit=2E So the non-graphics DMAR unit can now use super=
page
>> > mappings even though the graphics DMAR unit does not support them,
>> > resulting in the faults described above=2E
>> >
>> > Various non-graphics devices can trigger these when intel_iommu=3Don,
>> > including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM gues=
t,
>> > an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f=2E=
2)=2E
>> >
>> > The issue is more easily triggered with commit 9b8b84879d4a ("block:
>> > Increase BLK_DEF_MAX_SECTORS_CAP") 6=2E17-rc1, which increased the de=
fault
>> > max_sectors limit from 2560 to 8192=2E Since a superpage mapping can =
be used
>> > for I/O requests when max_sectors =E2=89=A5 4089, this change uncover=
s the problem
>> > on my system: the kernel fails to mount the rootfs (XFS) on a SATA SS=
D
>> > connected to the Intel AHCI controller due to DMAR faults=2E
>> >
>> > The issue can also be reproduced with the following commands:
>> > echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
>> >                                                  # v6=2E17-rc1
>> > echo 64 > /proc/sys/vm/nr_hugepages
>> > fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
>> >      --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengin=
e=3Dlibaio \
>> >      --runtime=3D30 --time_based
>> >
>> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disabl=
e
>> > superpages early during boot with a PCI class fixup when a Haswell
>> > integrated graphics device is present (using INTEL_HSW_IDS from
>> > include/drm/intel/pciids=2Eh )=2E
>> >
>> > The issue appears to be limited to Haswell client processors: earlier
>> > Intel Core generations do not support superpages in their IOMMUs, whi=
le
>> > both DMAR units support superpages starting with Broadwell=2E
>> >
>> > Tested on an ASRock H97M Pro4 mainboard (BIOS P2=2E30) with an Intel =
Core
>> > i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q)=2E
>> >
>> > Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
>> > Reported-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
>> > Closes: https://lore=2Ekernel=2Eorg/20260929151832=2E80069-1-johnatha=
nc@novasilicon=2Edev
>> > Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
>> > Reported-by: Aigeus <info@aigeus=2Enet>
>> > Closes: https://lore=2Ekernel=2Eorg/56ce85d5-e0b9-407c-9a86-708111a8a=
509@linux=2Eintel=2Ecom
>> > Reported-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
>> > Closes: https://lore=2Ekernel=2Eorg/5ad27a97aafbc08a8702d5b90d09cd59@=
posteo=2Ede
>> > Suggested-by: Bart Van Assche <bvanassche@acm=2Eorg>
>> > Suggested-by: Laurence Oberman <loberman@redhat=2Ecom>
>> > Link: https://askubuntu=2Ecom/q/1565093
>> > Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D220693
>> > Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D221545
>> > Link: https://bugs=2Edebian=2Eorg/1112627
>> > Link: https://github=2Ecom/omacom/omarchy/issues/12550
>> > Assisted-by: LLM
>> > Signed-off-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
>> > Co-developed-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
>> > Signed-off-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
>> > Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
>> > Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
>> > Reviewed-by: Laurence Oberman <loberman@redhat=2Ecom>
>> > Cc: stable@vger=2Ekernel=2Eorg
>>=20
>> I would like to express my sincere thanks to everyone who helped report=
,
>> test, root-cause, and ultimately put together this fix=2E Great team
>> effort across the community!
>>=20
>> > ---
>> > Changes in v4:
>> > - Resending because my email client broke the lines incorrectly
>> > Changes in v3:
>> > - Minor update of the loop to only call risky_device when there is a =
match
>> >    to avoid warnings for devices where the quirk does not apply
>> >    (identified by Sashiko AI review)
>> > Changes in v2:
>> > - Fixed a logical error in the description identified by Sashiko AI r=
eview
>> > - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
>> >    DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
>> >    include/drm/intel/pciids=2Eh as suggested by Sashiko AI review
>> > ---
>> >   drivers/iommu/intel/iommu=2Ec | 29 +++++++++++++++++++++++++++++
>> >   1 file changed, 29 insertions(+)
>> >
>> > diff --git a/drivers/iommu/intel/iommu=2Ec b/drivers/iommu/intel/iomm=
u=2Ec
>> > index 5a2e705a2f2e=2E=2E4121656cb269 100644
>> > --- a/drivers/iommu/intel/iommu=2Ec
>> > +++ b/drivers/iommu/intel/iommu=2Ec
>> > @@ -23,6 +23,7 @@
>> >   #include <linux/syscore_ops=2Eh>
>> >   #include <linux/tboot=2Eh>
>> >   #include <uapi/linux/iommufd=2Eh>
>> > +#include <drm/intel/pciids=2Eh>
>> >
>> >   #include "iommu=2Eh"
>> >   #include "=2E=2E/dma-iommu=2Eh"
>> > @@ -4143,6 +4144,34 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, =
0x2e30, quirk_iommu_rwbf);
>> >   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_r=
wbf);
>> >   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_r=
wbf);
>> >
>> > +#define INTEL_DEV_ID(_id, =2E=2E=2E) (_id)
>> > +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
>> > +	INTEL_HSW_IDS(INTEL_DEV_ID)
>> > +};
>> > +
>> > +static void quirk_iommu_no_superpage(struct pci_dev *dev)
>> > +{
>> > +	int i;
>> > +	/*
>> > +	 * Haswell requires superpages to be disabled when integrated
>> > +	 * graphics is enabled
>> > +	 */
>> > +	for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
>> > +		    && (intel_iommu_superpage !=3D 0); i++) {
>> > +		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
>> > +			if (risky_device(dev))
>> > +				return;
>> > +
>> > +			pci_info(dev, "Disabling IOMMU superpages\n");
>> > +			intel_iommu_superpage =3D 0;
>> > +			break;
>> > +		}
>> > +	}
>>=20
>> One minor suggestion: could we return early if
>> "intel_iommu_superpage =3D=3D 0"? For example:
>>=20
>> diff --git a/drivers/iommu/intel/iommu=2Ec b/drivers/iommu/intel/iommu=
=2Ec
>> index 4121656cb269=2E=2E2b9e6351d56f 100644
>> --- a/drivers/iommu/intel/iommu=2Ec
>> +++ b/drivers/iommu/intel/iommu=2Ec
>> @@ -4152,12 +4152,15 @@ static const unsigned short
>> intel_haswell_igfx_dev_ids[] =3D {
>>   static void quirk_iommu_no_superpage(struct pci_dev *dev)
>>   {
>>          int i;
>> +
>> +       if (!intel_iommu_superpage)
>> +               return;
>> +
>>          /*
>>           * Haswell requires superpages to be disabled when integrated
>>           * graphics is enabled
>>           */
>> -       for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
>> -                   && (intel_iommu_superpage !=3D 0); i++) {
>> +       for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) =
{
>>                  if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) =
{
> 	&&
>>                          if (risky_device(dev))
>>                                  return;
>>=20
>> > +}
>> > +
>> > +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
>> > +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16, quirk_iommu_no_superpage);
>> > +
>> >   #define GGC 0x52
>> >   #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
>> >   #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)
Hi David, hi Baolu,

of course I can move the early return for intel_iommu_superpage =3D=3D 0 f=
rom the for-loop condition to a separate if statement before the loop for b=
etter readability=2E

But before sending out a v5, I would like to understand David's comment: w=
hat is the motivation for merging both if statements? To be honest, I don't=
 see how this improves the code, because I would still need an extra if sta=
tement to set intel_iommu_superpage =3D 0 when dev->device =3D=3D intel_has=
well_igfx_dev_ids[i] && !risky_device(dev) =2E

For comparison, the suggested approach would look like this:
for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
        if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i] && risky_devi=
ce(dev))
                return;

        if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
                pci_info(dev, "Disabling IOMMU superpages\n");
                intel_iommu_superpage =3D 0;
                break;
        }
}

compared to the original approach

for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
        if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
                if (risky_device(dev))
                        return;

                pci_info(dev, "Disabling IOMMU superpages\n");
                intel_iommu_superpage =3D 0;
                break;
        }
}

>> If you respin this as v5, could you also address the findings from
>> "=2E/scripts/checkpatch=2Epl --strict"?
Okay, if I understand correctly I should remove "Assisted-by: LLM"=2E

Regarding the checkpatch=2Epl warning about a too long line in the commit =
description: I believe this is a false positive=2E The following line is 74=
 columns long, which is within the 75 column limit documented at https://do=
cs=2Ekernel=2Eorg/process/submitting-patches=2Ehtml :
for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers the=
 problem
However, checkpatch=2Epl seems to count =E2=89=A5 as 3 columns, presumably=
 because it is 3 bytes long in UTF-8 encoding=2E

Best regards,
Tobias Laas
>>=20
>> Thanks,
>> baolu
>> 
