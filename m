Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051944;
	b=VVjuT6WlKq35x2hhfDJnSifZZK1RwWs6D/nL2J8zfxqHtJLeJivzjZmpgABgI1JN/BBN
	 fmaaj4qxmblRkByuX2A4alJk0knuCc/soKcJYNrOmxp1fFXOIDa+OrJdPiIQnoQDi63Kh
	 uVbJtmR3tSFIN6WSqMILZUQN8ztYG62BwsUlPtwGSZXLwSRVwGnRjNBFgnnaG2atLyv8J
	 PaOpa/edcxv5EpWvYHb2UEl10Zvza0xONjXDjypK82+OkDv3lsSgCcsGRKdfrmdlT8550
	 4paVF45qcYPGRdMPHFFxIDU8TCVxUbBGZCmOn98cN/U18IS3phQKfEUosK7JLVmn1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051944;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=HFMQrPtcZPysYnAk4lzZQ/AxnyPD+7U0tPeFfhVb2KE=;
	b=k8aITJcWcYLX6d9m4z2lFtVkmEkMAw0fjmwxtJnZd3m+xP7rm2M4EIfIKggY9JHIgq6a
	 xLvZHifQpvMZBok8It3tgjyEw3SYplJvjmYyJ5IHbVGSgRTNRVl4VgyTDfujImvpENZoF
	 YP97OBQKw8mWw6nVFu/ytzLl/7UBLV5OtRfABQvYoEi6OwaJHxcDpkzspwj2Z9AeBhNln
	 ScqeGZ+MgrAHhp5fmJKgaIwqmKfFxsvPFoI+yI/AOaFMkAIU+x3/s7X6Cx59OtO0l1XGG
	 nGjzPShIXo6VhrG7A3xWzxBp+zwbOkGCCS/TQEeHf2AbbAOXwrRuXrT5oWeaOih5oiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=novasilicon.dev;
	spf=pass smtp.mailfrom=novasilicon.dev;
	dkim=pass header.d=novasilicon.dev header.i=@novasilicon.dev header.a=rsa-sha256 header.s=fm3 header.b=K2EHMAJQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I6+ANNjr;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76417606A31D
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 05:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76417606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=novasilicon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=novasilicon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=novasilicon.dev header.i=@novasilicon.dev header.a=rsa-sha256 header.s=fm3 header.b=K2EHMAJQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I6+ANNjr
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id 9E0321300F05
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 00:05:43 -0500 (EST)
Received: from phl-imap-09 ([10.202.2.99])
  by phl-compute-03.internal (MEProxy); Sat, 12 Dec 2026 00:05:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=novasilicon.dev;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1797051940; x=1797059140; bh=HFMQrPtcZPysYnAk4lzZQ/AxnyPD+7U0
	tPeFfhVb2KE=; b=K2EHMAJQx/N/pWr6mEH1FNDVH5luJWoHofFQq2Z/NYIUZrXN
	o1kZvlL0JEHcyL7TcikeLUWBz2TlT4000zkFo6GlUX2NLGtvYe4WWlHI5GUyFMZC
	0L+MYNNJFIxZ2XYR8BciHpehDyV8oIfraUXZBLpR5KKEubTN6M3aoQA1nIr+PU7b
	lqat6rGdxEGX//j1Y3M/yWjn2POHhpSKLqZH8fkhODziRjfA6psGdLHUOwfRi8fh
	Z9pV/pSkbqm3qua+2A91DOpGTZsE2dS0x/bzJjWPAmD5wvvtqrHxAy7hvIyIL84V
	Nu7kd0FWCEYaGOT8WBPYO5pByOZn6fPxYz0CIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797051940; x=
	1797059140; bh=HFMQrPtcZPysYnAk4lzZQ/AxnyPD+7U0tPeFfhVb2KE=; b=I
	6+ANNjrf4s1tOWYDLndr9kuLZKUmVdSDFxW/F8aiIAi/ePyAeKYbZP1dWP6VGvTV
	473OIGHn8yqnb0wqQaiFqaLpCUmEFklYgbn+fXI98HNbuvDqyK7YgW5swgxUEz+1
	RZjbBMSUIsO+RkzR/anQ6KiYUJqFqpgkjpric0LFRgiX0vfRmdg0jEgPp+3jGtuI
	uPi4wH5ik9GxnTWtW7qkj1JA86UXpy5YenjdZi7tLVc7KEETj8uATLaETXb5c57D
	I0Y/sJIm8sMDSGwzVeyybvbO776++EsNZ1FWn+es1jSXzW00isJu/x2M9K7L/IPe
	zDdALU80b2HPSXmYTy7sw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=novasilicon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797051940; d=novasilicon.dev;
	mf=PGpvaG5hdGhhbmNAbm92YXNpbGljb24uZGV2Pg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:MR9Ik+u6/hgPXrqgY41VOYMNeN1WhEAp6xRMVy6tB4yq6Uy
	tUEyet+wv66lYbB26Fdc2Kr2EWhDZnaoQrFhn2lN1k88QoQ+OI04fFN99KSobIxC
	aKSTwPMvsVQN8YbUnYlXMMF7pWlfOCkMQ0yerc040AFe6vo7AIsS4jDAyKc5Deci
	a1R5/bECzW9UMPI0bFJgFvPP32kPnjW4DXmlqD7hsSOn2RBL4Yk3MUQQyya8uCeA
	yvQTrd+OnQoA9F4OYNSftN6XnaxQ9mLZI2bx5VS6iRDb2yXdjSxXbZW8U28KEqa9
	vQ9VeYBuusdePD5a2bJiNXwtQJ1mQ+TtcQ5fUSw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uuyOWHcXqXHqQxIc4JrUsMb19HLsHFT/atxQI8/mLWQ=:o447pasGMKmNUiVCKziC23bi8760fwkFXopmYYTUkpQ=;
X-ME-Sender: <xms:ItYcawfHQMSRlNNrGWUAghP4mVKXb3MzOnX6gJT_Eu0KKtrdyIDyZA>
    <xme:ItYca9DbZyraFRIIXEKe7Eb2ridHdeyFHUU3x-GhU1yfRmdiIYdoCViJ83nEKCVdn
    Dlf5le_ghCVyFm1Whct2Qtcabmg9Jzv7E8VKPbqr2Dgt8j4tXurusdDPQ>
X-ME-Proxy-Cause: dmFkZTGFbKeUgPXddhtqRR6s4drb/+SWiKxA22B6B9BhFsK9VgK9LEYo7CvFbb4xG9hFNw
    8JPbdTcuFPpApa3wpuTgNS3anJm27oZwkJZO64/Tn6vSoQ5iR0MeVy/rPz8NiSXS+UCXFw
    eyCnfibt1rVIEmfggxClPZNvIS39n5qXdbiS2TsFNAi8WP6wMeQg1rLtlCYqjq5HBreN3W
    /nOPcNJgYRGZx87J9eSygzMRS0dSZ5Q5lNsWK/vxLww/pS+lisgBXwOUjfKjY1TQwEVgU4
    zwL5VlLzP+8igTQtq2Ut0cPE4MTz2Uqo1BQBVaDxxuepcElZjBKiCyteuAjQMAerqyVuhn
    UJ98fAZhA6MOi723Z2iN/pJcKicZra/pmg8tdpjll7wJNog0ArqWVDqVNjAs9qodONA5VZ
    hZr2oHuC2LPYtOPwyAqxteBMyKiZn8jtMPQugtx38UllcnCXPPMOyJNhLV/O88I1osz6us
    BCxK35LZ98rTTgosoQId7esasboY+7j4daQ+TUh5/Y6JEJtUgUfpIGBDPJ103MBhuOWeKq
    4iJ5x7rd4LyELsJnHxhB64RwZGGLWNSvads55nBkUrXG96ktfb3dKjNGw3rf/qPFQWHYcJ
    /YI/wgBEDSm188iRNB3zdyGmSXkwq75lrEBVumNEDCHAKJFghV7BgYmLrn6Q
X-ME-Proxy: <xmx:ItYcaxucyo5o_FJ8kLTRDbsP4JofAfzVw7_SEIK9X6wQz5sIVOEOvA>
    <xmx:ItYca3oQoT1eR7BpkESd7QhfU_t_3-a5E9fohaqtueXWFSVXiWsINg>
    <xmx:ItYca5QYkebokI-K0o6hPOb-SoZyujZkFsGZreZ5Thzdod3K_dkx7g>
    <xmx:ItYca0Z2FZ6jyqvr-E0Pl3F6KeKiB5Q54ASRsx-RvQfqS4CTW3Vufg>
    <xmx:JNYca5AMe_zjFSgr4nkQs9prFf-mjp7wxlr1D0C_cEiVG4qtmaWTUhEf>
Feedback-ID: i6dae4aba:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 823523020081; Sat, 12 Dec 2026 00:05:38 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:03:28 -0500
From: "Johnathan Chan" <johnathanc@novasilicon.dev>
To: "Tobias Laas" <tobias.laas@posteo.de>,
 "Laurence Oberman" <loberman@redhat.com>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 "Thorsten Leemhuis" <regressions@leemhuis.info>,
 "Baolu Lu" <baolu.lu@linux.dev>, "Bart Van Assche" <bvanassche@acm.org>,
 "Lu Baolu" <baolu.lu@linux.intel.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Joerg Roedel" <joro@8bytes.org>, "Damien Le Moal" <dlemoal@kernel.org>,
 "Jens Axboe" <axboe@kernel.dk>, "David Woodhouse" <dwmw2@infradead.org>,
 "Will Deacon" <will@kernel.org>, "Niklas Cassel" <cassel@kernel.org>,
 Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Message-Id: <7b1e4a81-2273-4f6e-9b9a-4ca2ed1e3605@slotpi09m36>
In-Reply-To: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
 <sashiko-outbox-256317@kernel.org>
 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
 <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when integrated
 graphics is enabled
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> superpages early during boot with a PCI class fixup when a Haswell
> integrated graphics device is present

Tested on a Gigabyte Z97X-UD3H (Core i5-4690K, Haswell GT2 iGPU
8086:0412 enabled, 9 Series AHCI 8086:8c82, WD Blue SA510 SSD, ext4
on LUKS/LVM) with v7.4-rc6 plus this patch, booted without sp_off.

The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
superpages"). There were no DMAR faults or ATA errors with the fio
reproducer (30 s, 15 GiB read at 511 MiB/s), a 16 GiB direct write
in 4 MiB blocks with crc32c verify through ext4/dm-crypt, or a 4 GiB
dd bs=3D4M conv=3Dfsync. Before, large writes on this machine caused
fault reason 0x0c on 00:1f.2, WRITE FPDMA QUEUED host bus errors and
root file system corruption.

Tested-by: Johnathan Chan <johnathanc@novasilicon.dev>

Thanks,
Johnathan

On 2026-12-10T08:00:14Z, Tobias Laas wrote:
> Intel Haswell client processors have two DMAR units, one for the
> integrated graphics (dmar0) and one for all other devices (dmar1). Whi=
le
> the latter supports superpages, they must be disabled when the integra=
ted
> graphics is enabled to avoid DMAR faults. According to section 3.1 of
> volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
> and 329001-007), the BIOS is required to disable superpages in this ca=
se,
> but unfortunately some implementations fail to do so.
>
> This can result in DMAR faults such as:
> DMAR: DRHD: handling fault status reg 3
> DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
> 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
>
> Before v6.13-rc1, the superpage level used was the smallest common
> denominator across all DMAR units. Since the Haswell graphics DMAR unit
> reports SLLPS =3D 0, superpages were not used when the integrated grap=
hics
> was enabled. In this case, the BIOS exposes two DMAR units; it only
> exposes one DMAR unit when integrated graphics is disabled.
>
> Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> changed this by determining the supported superpage level independently
> for each DMAR unit. So the non-graphics DMAR unit can now use superpage
> mappings even though the graphics DMAR unit does not support them,
> resulting in the faults described above.
>
> Various non-graphics devices can trigger these when intel_iommu=3Don,
> including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
> an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f.2).
>
> The issue is more easily triggered with commit 9b8b84879d4a ("block:
> Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the defau=
lt
> max_sectors limit from 2560 to 8192. Since a superpage mapping can be =
used
> for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers=
 the problem
> on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
> connected to the Intel AHCI controller due to DMAR faults.
>
> The issue can also be reproduced with the following commands:
> echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
>                                                 # v6.17-rc1
> echo 64 > /proc/sys/vm/nr_hugepages
> fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
>     --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=3D=
libaio \
>     --runtime=3D30 --time_based
>
> Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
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
> Closes:=20
> https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilicon.=
dev
> Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Reported-by: Aigeus <info@aigeus.net>
> Closes:=20
> https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.int=
el.com
> Reported-by: Tobias Laas <tobias.laas@posteo.de>
> Closes:=20
> https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
> Suggested-by: Bart Van Assche <bvanassche@acm.org>
> Suggested-by: Laurence Oberman <loberman@redhat.com>
> Link: https://askubuntu.com/q/1565093
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> Link: https://bugs.debian.org/1112627
> Link: https://github.com/omacom/omarchy/issues/12550
> Assisted-by: LLM
> Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Reviewed-by: Laurence Oberman <loberman@redhat.com>
> Cc: stable@vger.kernel.org
> ---
> Changes in v4:
> - Resending because my email client broke the lines incorrectly
> Changes in v3:
> - Minor update of the loop to only call risky_device when there is a=20
> match
>   to avoid warnings for devices where the quirk does not apply
>   (identified by Sashiko AI review)
> Changes in v2:
> - Fixed a logical error in the description identified by Sashiko AI=20
> review
> - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
>   DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
>   include/drm/intel/pciids.h as suggested by Sashiko AI review
> ---
>  drivers/iommu/intel/iommu.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
>
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..4121656cb269 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -23,6 +23,7 @@
>  #include <linux/syscore_ops.h>
>  #include <linux/tboot.h>
>  #include <uapi/linux/iommufd.h>
> +#include <drm/intel/pciids.h>
>
>  #include "iommu.h"
>  #include "../dma-iommu.h"
> @@ -4143,6 +4144,34 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL,=20
> 0x2e30, quirk_iommu_rwbf);
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40,=20
> quirk_iommu_rwbf);
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90,=20
> quirk_iommu_rwbf);
>
> +#define INTEL_DEV_ID(_id, ...) (_id)
> +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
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
> +	for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> +		    && (intel_iommu_superpage !=3D 0); i++) {
> +		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
> +			if (risky_device(dev))
> +				return;
> +
> +			pci_info(dev, "Disabling IOMMU superpages\n");
> +			intel_iommu_superpage =3D 0;
> +			break;
> +		}
> +	}
> +}
> +
> +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16, quirk_iommu_no_superpage);
> +
>  #define GGC 0x52
>  #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
>  #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)
> --=20
> 2.47.3
>
