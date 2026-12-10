Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912662;
	b=lZ31PbNeDsuu+bTZT4YtLDZ6yveqVgEfU7aKsYrXjeY4/pVriwJOvNFcD4B787wYOgfN
	 IfWmBiVn2/g4pYianB9OxZdPu7wV23cLNG/4mE3HsPc5r66W4rciDGwdy/JSbqIS0i7tY
	 EwjZ3fUpHhM7UCeHgysBEdX3VofNdTiVcRnzU9IjOVmoeNPZPbRLYdk0g6uHzSDnIjPiQ
	 xjAliCQqPN+ULN3Ke8wTyJDjfSFmpX33ZH/l7q/RuGJBNHtAsK5W8FxML8cHbMC0TGnzh
	 AQ1JR2GewMXOOdYb/UR6M2z/1zmDXmT10kgdISN2afl6w1Or9XNrIwFm6D5rJFiDU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912662;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=dDOtL7CTTkEDu62KeBcCOxnu6fUbe/OrZo/7G18n2xDoTBiusIHaChk9rpANhUZd6MRU
	 E3YhrAoISjs8uHsbClQF4VFEVS23eEusGNnPcJl+qv/BTJbkgPllAx/pWKpFGY8A1a9Ue
	 Fm9+T4bFwM0CwFqFlut07DeQb5hnCkg7vZzOMxdEt0YZxjvn0aTsLkfw6MZpGZ0/dcW2I
	 SzZkwRwPknvIGekGHR3/uM9uJsCSCz5WUEwfnen7XjgWVbFGNy2z0ifO6SRd4IFRLxTwO
	 Z3ILqhJfHB6jTEvkOVmIGr67pbwAv5bhU6S8TU2hVjH4lTmfW+Z7OpzVlH/fhVyEXbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NWzNKwWs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bEXlDNnT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC12606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 14:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NWzNKwWs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bEXlDNnT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796912661;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=NWzNKwWsiy03K1afu3B81/bgIXMKwaf96K29wcpHtsm5vBh6SvJkLWetfEkhEHMiQQc1dr
	C/NzNJ6oDewv3KHK+JwNBbg+P5T7Cf9Hvi9ZxWjniAEQhWCQd/7IRc5Wr3AkTE5x7s+Em4
	8xUxAN8CQX4WkM0tP8V1Qpr2j7kkapE=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-evDXfUu7N82x1QWSvzSgIQ-1; Thu, 10 Dec 2026 14:24:19 +0000
X-MC-Unique: evDXfUu7N82x1QWSvzSgIQ-1
X-Mimecast-MFC-AGG-ID: evDXfUu7N82x1QWSvzSgIQ_1796912659
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53661e036a2so39154511cf.1
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 06:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796912659; x=1797517459; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
        b=bEXlDNnTwVvb6LAia5SKeTfnkKo+PgissrlbiNMm77mU7x21se0POPyQiERYbI0Ggd
         0B2X3dlq1J4K5nYUIUim/5yA5kgTfzYiAmAP2vzwpvXEU8NN+zdHtqJUqAFLy/LtL/Iz
         6TBQ23oErG40AxO56zda1oZOlsDOaSIYeGpIw36l8frrFm/gSDkhxCX7Gbsk4jl3N6YI
         fShDlQ2KjAwLLpwQJE8Xfzw10FGHmMjtd3ynAug1kQ2s3qfh9IB+CasizjHWjjo/l9AM
         99/vUKVvMW+eCpS0vPV0s3AHjGnIeRpBFWMGiG19xu0H2tvKnxK2ZMnM0TiOI3l/i/pz
         UvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912659; x=1797517459;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
        b=FhKIqk51Vx2FVC/28adPLbony1XDPlY75mJ4gAukbLQjhFSzlnrkmj/IfwqhOfO/vL
         tnYKBjeo/20BcHQG/SXxgZbGz4czLdCaVMALVDlJiFlbnGeOwxJWCCH8YHWc/Vfp8ogl
         8ZXm4B06YfExHu6TE8Vc9yoo0e+Z2tp6/l7CBiA1EHydobxQKJGmbfytF+imBNIGmvTU
         4n6TVq032NjSev5JyZCjZFi0zXQC+EFvuaolSVC99lqdleTnMwCZshlZzTdNU2shUKot
         vA/4EsW9uHYm9LlqdiLM3m/5SWNzQjmRqbY71SFhWVhjmkEP4PYiOBRmDhuHQP5m7oN8
         kCGw==
X-Gm-Message-State: APuU4Z8RqKsnqbGyXwTrCOhMrlblwl0Fmqt5HQKt467AWp3cPeSOZ6Lg
	2v/hgN/GCAM5DIY+FPYxRHvPK3udx2QZ8ew6UNmh+sTzZlTP9VQF5aAGqoWW9dqIJHFJbcZyIjS
	lez3aFQVmHXJwEMoT6r+WuPNYj/UDBNkXpNX5fHwuFRawTO67AH5r70+5Yzwo7ZzR
X-Gm-Gg: AZFdTZewTQEcKgVCzDpVrGH17L3gKYOseS6IgvpR556HVleuR5Ujy57oMdegMad2key
	gCcjCzqHc1zlQLuARcIrqCzcxJu6k2ap95siA+VRoF4YazGS7ywUcTc+GzKDsWCoqJHSYr+WvTn
	Myhp3ajsnLy+Gobvk5Zol9KWCeP7XrxDtnuR1xnJWtZw6j52WLY+7K1N4ZJr3+vQXolKYcnyu4Z
	7FLVFqf2YJPnuw0QH7UcLHZZedpaCsCgD55mMd6OObAGgVmLogg/a+PMbtThty0IiXeHaH/Fr1c
	jVKSI5JbC4MMwbIG+b1reC1QEMfMfNJwikcQ3iL4mSwNabHyZprNPwdC4uFjScbr2uuzK6excTm
	6bqQmdSou2xyYL64NNvfZ6ulcoH7GbXCzlhD6q6Yt5IJ/4lIIUp93djbYeyZVYUm5MX9bRYwgDN
	WrxXPz5adTirnKGNeUAd0jgpXLGoi+tCrgMj7qYc+ShtDqztXbfoj+KuxouZq0FhMi8m1xxiE=
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98043841cf.28.1796912659095;
        Thu, 10 Dec 2026 06:24:19 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98042971cf.28.1796912658453;
        Thu, 10 Dec 2026 06:24:18 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4b5725sm48274421cf.27.2026.12.10.06.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:24:17 -0800 (PST)
Message-ID: <3d51f157ee18023bc3ac79a0496bae027fcac35f.camel@redhat.com>
Subject: Re: [PATCH v2] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu	
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel	
 <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe	
 <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>, Will Deacon	
 <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Aigeus
 <info@aigeus.net>, 	regressions@lists.linux.dev
Date: Thu, 10 Dec 2026 09:24:16 -0500
In-Reply-To: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	 <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 12:23 +0000, Tobias Laas wrote:
> Am 09.12.2026 18:25 schrieb Laurence Oberman:
> > Hi Tobias,
> >=20
> > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> >=20
> > Nice simplification using INTEL_HSW_IDS.
> Dear Laurence, dear all,
>=20
> thanks. The Sashiko AI review is really cool. It suggested me to
> double check whether this many PCI fixups were needed, because they
> were expensive. Knowing this simplification, I can see how some of
> the other quirks could have been implemented differently, although
> they may have been in place for a long time.
>=20
> In any case V4 has passed the Sahiko AI review. Do we still need
> someone else to test the patch and add their Tested-by tag?
>=20
> Best regards,=20
> Tobias Laas
> > Regards,
> > Laurence

Hi Tobias,

My Reviewed-by still stands for v4; the v3 change to only call
risky_device() on a match looks good.

An additional Tested-by is not strictly required, since your testing
on the affected Haswell system is documented in the commit message.
It would still be valuable if Johnathan, =C5=A0imon or Aigeus could confirm
v4 on their systems, particularly the GPU passthrough case, as that is
a different path from AHCI. Beyond that it is up to Lu and Joerg to
pick it up as a fix for stable.

Regards,
Laurence
