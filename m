Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272473;
	b=KYKG9huf6t/cHJHewqvKfgl+WQdGDbauSB439K+WL5pTqY1PdhWD/iVeJ9AmXsXaZV/Y
	 Rb0anZs9gMBg4TtqozrAhcaxu3oqLd+ObA8qqECO47QbFgoJGSRXtstD8Ae76ncKoCQry
	 EISDwcHaL95Z3caojrecaWHJSlDZ7d0ZCvk0zbnPQ/vb5Jsk8+a7kiQmxnnLqrRk6T12j
	 vF7W/jMTgNv5GCQqsVC8C4aiTjahlguijIB8Wd7cJi/OzXq3Wv0ctvOh79CEZ41+5MulS
	 SdhlkT1m2Ilt/9tdXu+uFrdoQaiTO5Xn9TQKGwb+kRkdfqus2Bnvu8cSiN56CrUVDHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
	b=pRhMcqcMN9WBXGKrj95F9XQI7pr1oSLmnIa3nv1DIx9z033IrFzebP0IatYeS8p20nnf
	 pWBY9LiQm04vEOW9IO2buNJpJWqPcQjHynDiMg4NHh0Fn+krq02sJ28KvOzNsQE0+EZes
	 2GZNL0I7mnl9VCKhw1pTxSCufTwmDmPEi5Jgww8+huonfnjP5w1UwWNdUMRC4ySQSBykO
	 UOHshVlWXeo3ydqkhMKUwdUlDPdtJo84G+x3K2C+iBVzJktnvkLNMrqP92Z6Q8MZsBFga
	 vjDKZrJWYc1leG6Qd5pADS7Cp9GcKDbmz40XR+2nssRO0l8DbT94Z7o9fFR66rjvoGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUGKAv+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9032606A32E
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9032606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUGKAv+7
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4fb5d96b3so4529387b3.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272472; cv=none;
        d=google.com; s=arc-20260327;
        b=qg0tLzpjaEQin43XCziPymCfSlAFSLp5OSLM4ebJQRce65sWK9OScq2i4/OXV+19Ed
         m/ddU1kmElg3f1B4X0IAIlLzrKcf4NyYYjvzgQfCDeI9AVFcCRhAwqRPkDHwrBUSzeu7
         zEByNRnxMH7sAvE8ZTE7eAb+4JfiAiB/SRJo0/uYRZG4qX7RXqAuy5c68/4tcT8TFzM+
         g7OkANmy7+Jp92ps/K+0OdGJFh08fnOGNCWzUO4WkZ1nh0JYBcznofb5OgzxE3mvjClg
         MJU4O+SLJXXT5VCKe9Vf3AIfVUfD7IrgCf4+23YWdG6HowdKZElqh/QyPSNhzYSBHZPg
         bz9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        fh=XZLsIfEb+JN6ofGsMUEkBvKX/hT4U+hjGjMpwNa934Q=;
        b=BIUg/24qNUiq5IxuKfePy6YPZeaf0mLDAKgegned3Gh12tSW9wZm2VJ4x85zEMrHp+
         LJ45cOzDSWkRmjpjYzt8+EJsaVGgqPYb9fxj2FAoU/k7UsWNx0CKCWAqhkXkMBLHrP2O
         l/I9ZQOlAS125QIPa1T42O2DRYooNT8mZVEHMMtkZPvOhEM7+wq9DV8NhIby6WhAZ17y
         DYEt5nVnPwTEfM9jipXSttCwGR6+7HtJEAO9ISyaXizPyv3S1ZtRtu8YEnfoVzWg3I+i
         Ck4ze9n1i9mRA10jqhq28Ue3b/e87Xwp3zQif8o1V18PHlNVD9zIh2hT5MKpRKuBNx8N
         eJtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272472; x=1797877272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=hUGKAv+71QpG2Ix78vhW1f4W/yX8EBzYGzfepO/wINwE0o4zk5f8EnU/ONU+ypGORK
         A4flDYDWneXDkNUfGy5G/yQzO6qqcKlS16zXC6Vax9A2PD/RgFBvqFBJrL0ukUbVSBMZ
         fQkmV+DCgdadKdT6rYwVeD+gTmRaJUdsTzkzEb3NPs2qu+UusJ/dRX76lGVtbDJoogtG
         y6Du4K0NZ8wU5b29J3D++YAUx0JYzSvB90L+6JtMn+DbC/GNltjpUW+uy+9sjljRY9N+
         CtUgXiSvbXxYYUQeZn4skvAjRTtETAxsVqOxhC8ty08zxllkXwo9CrzucXuzKWJ0iTbv
         fxww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272472; x=1797877272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=OMhJAmwCQUBcrxP0ACEMieXL4Qeuv2/wVHJY39q/RwrXK1kPnlTYOOsLNAleIYH9SG
         Ltj8X54nHIrtfcWtrcYjdi6sl7a3owZbu1Kt8UgMyOA2bcs5AFHaAGILDiTjIuCc/gXB
         /i5HXJ0e7JMaXbBNwUZQZIUDkbnJRBi5dpUnXl2U/v417Fs7EAHMrPRzI3CFPHsCeWis
         1i8tkADhMoXXFfuJjXiDck4ld/1gBhGUwFhW5KlidAdt5JG/QJore+VdL5ojAlN3cm25
         CutnkkP6cxTa7Jiy1oawLhZgnOXvOamA9tz85ktNoLOIfQ0ZehZho7r9bQgwXqEp2P+0
         glmw==
X-Forwarded-Encrypted: i=1; AL+hErHjFozT48fGClQtmzVrT6Uf1lVul13M5f4Ovvlzm76/WXk0dVuIaY42oWuEsujPViqJ/U93WcUoRo5LjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnBx/fV0LqYuf6Jwyqf/F8d7azQHItoPkljnQLDZDUWAxFQC1d
	otxtfwlTGnxVVHiALqPOBzDQ9yVWbxq+NttuWPy7Nay02l1OmzKGrRTciPgGmny4Xhmo8JFxQT8
	+RtZWB6fV3QPMxOnp75ljw8E2O8O5JYfRdq55Tfk=
X-Gm-Gg: AZFdTZeXZ5NL3UHLPoHVxbvG+nt5ZdzVr8eMKcH06XDGO8sZpxsa4IxBimlk4rkTSYA
	bEmbklR2gbhO5gl06PyOCe0VlxK8oOTNfxWlulFJSCIUrHliJ7pqO1Yhd3beUqE0UE/si2VRtCc
	5e1TagMNu5Q0ClEgMnUFeOGM5IJVHpT2DP6Eruwp2oA9E9hYt+lUfiU+H7MJaM0wEwIDnaPD5j3
	NW8/380wcgVpal69/+4b0gWCNuJM7AY7drsUTtiYBZ5eoY18S9fC5W2Nc2THxJhOTW0MMkWn3OY
	rZQc6bi2UDNH3dRIe2HhDnc9BjAx1VXhMFxq5o2AOZ6JiviGqAI69/mBhFlhTDZQDUYY1Mlo6Pa
	/ukCpigEegXYihXcxhO7Wdipjv0u5jxTxFVv9
X-Received: by 2002:a05:690c:4d04:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7a0c9ed72mr3590887b3.29.1797272471886; Mon, 14 Dec 2026
 10:21:11 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de> <20261211230317.809355-1-lsobala1@gmail.com>
In-Reply-To: <20261211230317.809355-1-lsobala1@gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Mon, 14 Dec 2026 19:20:44 +0100
X-Gm-Features: Aa3M54oUf-VU0oOq8C3CwTkHKrXtVolXjdh_K4L8Sd43sAmW8V_6dpeBwJbEiPk
Message-ID: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
To: Tobias Laas <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: Laurence Oberman <loberman@redhat.com>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev, 
	Johnathan Chan <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Bart Van Assche <bvanassche@acm.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
integrated graphics is enabled

Hi Tobias, Baolu,

(This refers to Baolu's suggestion:
https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.inte=
l.com/
)

Since the early return is being reworked for v5, one more case could
go into it. Some Haswell CPUs have integrated graphics but VT-d fused
off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I can
tell it would still log "Disabling IOMMU superpages". The same goes
for intel_iommu=3Doff.

iommu_detected is set before PCI enumeration, and only if there is a
DMAR table and remapping is enabled, so this might do:

if (!iommu_detected || !intel_iommu_superpage)
return;

This is from reading the code (with help from an AI assistant,
Claude); I haven't tested it on such a machine yet (but I can).
It is only cosmetic, so feel free to skip it.

Best,
=C5=81ukasz

On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com> wrote=
:
>
> On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> > superpages early during boot with a PCI class fixup when a Haswell
> > integrated graphics device is present
>
> Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
> Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
> this patch, booted without sp_off. This is the AHCI case I reported in
> https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbu=
FLbxAJBQ@mail.gmail.com/
>
> The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> superpages"). There were no DMAR faults or ATA errors using the fio
> reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes on
> this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
> ext4 corruption.
>
> Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
>
> Best,
> =C5=81ukasz
