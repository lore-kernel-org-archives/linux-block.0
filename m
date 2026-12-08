Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698475;
	b=PN0kQ39G+FeIgc4YkLNVw5YhXRjRr9i8m+sQjhyTCp2U+PhOQUdK003o18Nit6B2bLAS
	 HYfHDzIE6pV/YrN1N3YcuXje9aIcNE3RAHXWDuE/LMQtUOO5Bvh8PCzaYRZLL694kgIW+
	 buwg/A0xW1OfaE8BvDDB7Ei9lnBcPp6L4QC/ODH+wIonmZWbUCOnlrdEAU5H/sGfe6c8z
	 sA9lD2nyQ5Pbij8qCuFYsi5/ikZhzv78WHDG5WKf64mx8RHnuBW1uRXvP91drunCu0u4G
	 9G6XRSF5ZtCyiiwv79MG4TbQhI1M4gwDhnZECp6L70Cj7S6vxjRg/trTLaweaVjmRuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698475;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=P12en6PHvZzMz0rGBGt0/q5nmh4t9jkT5QgVM2nIpVU=;
	b=P7X0z1TY5Fs/r/5oDQXuIjspErlkVx6IRzmx6K63OKp24BEyLbNYRWOisM+9ikKHSYLH
	 QbtNAAMMGKHNdOm88iAxTZixMEPU4QlPNZAyOnlbm1yvWStYaQ8o7OVrNJydQwGc5RXGK
	 b8zmAYw3zN7qh8kbSmyvQlc5qSYB9Bul4VtmUKy3cud+VKjMZQYyyzjZOHvRmffIDm2Y2
	 aGAndFrjyS0cUSsYirbzdZYZ2bU7kjFhirsuShFOKbkHThX6PYvukFYX2QXbOKmmGag7i
	 uxsPqYSdQXhqtNf4XS+TK52HkbplM3talSAgFoqU5Rj0Tg7gAGhNjdNhvuVLXU6IJRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=novasilicon.dev;
	spf=pass smtp.mailfrom=novasilicon.dev;
	dkim=pass header.d=novasilicon.dev header.i=@novasilicon.dev header.a=rsa-sha256 header.s=fm3 header.b=ipSYs1WN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LF2iOJkz;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8109606A32F
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 02:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8109606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=novasilicon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=novasilicon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=novasilicon.dev header.i=@novasilicon.dev header.a=rsa-sha256 header.s=fm3 header.b=ipSYs1WN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LF2iOJkz
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 7F2671D001EE
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 21:54:34 -0500 (EST)
Received: from phl-imap-09 ([10.202.2.99])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 21:54:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=novasilicon.dev;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796698472; x=1796784872; bh=P12en6PHvZzMz0rGBGt0/q5nmh4t9jkT
	5QgVM2nIpVU=; b=ipSYs1WN4VMQAVsMVrjmip9scoANheiex3RArZ52WexO2yfT
	yIzHjuuHPMOuNQALVsOYxhvNgf/DKrD3OapzTxDzjc8dDiNRzFvyG+4DdNFGJqm4
	F3Biiz+Z4AyM9pBzK5T6UXiB5oXD5JH4CcNIeIPorkv8KJWOJqJtc/DIXUS2HeOb
	uLQsStkjljyGIYpc2JvEPr9qHItBAdyitiO0w8ZgxQ87w2cbWvEvuXuOrTos2R8n
	/Cw1YIPXZu1aPvIFKgHs5JXU7vu4OxOvGmlZJjyDU2HBjPQdjbhjI3sKLS3y5dZv
	df9qy19Cj68a+WU7OC1t/pg/CL6h5nNtjB6RfQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796698472; x=
	1796784872; bh=P12en6PHvZzMz0rGBGt0/q5nmh4t9jkT5QgVM2nIpVU=; b=L
	F2iOJkzWMeombZfA9Kz3SBY420rhJZKAz0LgbbIIKd7vqEF+o9OkDcL9TZZHieq6
	N+M74Ev4zMW1YP/KtYgOF9k7sw99LlEfZ9AMCUg+mxSg/xbdPGRiDLv8GIrhzQ64
	c0qBG177FXXMZcCem7TG5KUmKtBooRlguKeXf3mETF0N8mzqbs014K2J7qh2BK5k
	jgQHCN1FZdgNTJGZTydToJ1o2gupxYKcY9vgoehfobz579YJofG+gqcQq/VCwzQe
	tOohgre6QHRKgFTNJQ6YdZM3KrlFMDcsRzj5UdjxP6E51gfzRRMdjcirRVDTHnX5
	4c0Q09jm8v67Pdi9Vv3Zw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=novasilicon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796698472; d=novasilicon.dev;
	mf=PGpvaG5hdGhhbmNAbm92YXNpbGljb24uZGV2Pg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:Dvz01/4rXqaI97zd2T16kxNl5Dv96rMZxI5fUziCv4WQ62c
	9cBCO85pba4D46qNBBPrVpWtV0ROJgu3wDGsPEW8BY777As3Sosn1MuHhlRffHW7
	qTAMykVVUWDdYWZPa5730r3f0vSaeBJGjxvKV8ld8uOGxKk305gD5iaOyg6ByRuf
	IgVFdeLl9F0fS+rNy6q+qs4NTb+97d5tHh31lRbbK6bsUHxG40TGu7vyYhvrQFi4
	b7mrbaSouB0EfRviaxWVW8vHC8wapujDEUjh2gwcs7niusVpkCw+VvikUFFE3ZAn
	vwXqgdJ9AitDeESfD2WEm+T28Jw4LA8xrfgCCzg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ucWBkrIEbpGE9X172OCjN6/BV1oM+pgj5JAt40M3e8g=:CDafEs5rHDGV5auftYo4EgBdMBA3z/qahAEOC5yeQyA=;
X-ME-Sender: <xms:ZnEXa6AtEAycWd9rQtoul_JY_oVm3wTxiRnqZV8XfWvhYQTc_koONg>
    <xme:ZnEXa_UA8FYYDP2tsbACfv-QmcdCD9glX6BmmsE7Lu3AZ2vYfI4TN9EpicbZ9XmhM
    6_IVyPNZkFtBEJ8XtZr5UMG4rdZM8AZjJH2mU-reCyMFm2HpD5wscI1>
X-ME-Proxy-Cause: dmFkZTE5TuW1LZsv02zXCNKcLVv+mQc2LgBirIlKEFcKqqvCX3gaQA+VfHEU8ip9IbTByE
    kMxOpI7bxVe+/UCpiqDtpN8tz0ymhJBKKWzzAGgJPAOblulbIlhOt/Z/8XFz3L75+gYqDC
    TZCc1YgT/jkbpEdfWPl3VMu8CPZFVKlOJD1y7fDkiHARVtH30kHv5JNUmtLdYcicJqM7Bf
    JAsmNxMEgqnPOCJRlftu7AgXWvh2z2fgRj35qqDDtAK0/t63IyGbd3LiWoqG6Q4JcdATV6
    ZaaBCCyrJOX3aAQMZNoS4gwAvN1pj4Gj7bm5f4mAqFoOcL5vMg9rvyei8WqDL3z0ffHXG4
    DMD6cI6fWdL0J+SVLghsNSXulAy9y7ocYivDYPNZUOAhij2YIvTRPt+ABUcHGapj90Rkzt
    fBIHoX5TpShAXkV15Iw8Z5EarS4RZ2JCEmfKYli+zj7EguHmqj4subHZfAASvK85Zp4REX
    ewfx9oBd2GkQaKjUsIwUk2IOf5gFczaOtj4Z0ySFeWkks1Q5TZi1eLiD/yp6pqSDi59T8h
    6Txe6TMxLor3nKmUsjxIYoNoJkscjmfCzuKGnrJS6b8hTcLd4KzY+fPcsRBtDNkKPRCG/a
    wV3lk98WV6E6mNxV1XIjgKJ7vMwnBVvkiR2siECSsTExFDvEFqvWYT22dcxw
X-ME-Proxy: <xmx:ZnEXa7hAMxYvaoxu3N2M0TcXtHheV-Q4yYkwbPrkqu8HxcSAuZfs0g>
    <xmx:ZnEXaz4tm5Xyc9GBhkUoP5XIcEf6dLs7XYWqnwgX39Afzph4MBaXBQ>
    <xmx:ZnEXa2ne858Ie6F8aMav6c0pi-9Mc6ROi6W-shBWZ03qWuheAPNOng>
    <xmx:ZnEXa8Py5p4ubr1DlhkrgWi63In4UK_tgjIY2H3rRFedp8uaCmpzwQ>
    <xmx:aHEXa5wSba9_S4OeWfEgYDfOmuhbcqQyahc8LM7jYlrATU-3en2Jp9tp>
Feedback-ID: i6dae4aba:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id C55803020086; Mon,  7 Dec 2026 21:54:30 -0500 (EST)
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
X-ThreadId: AzhAA40iDbGw
Date: Mon, 07 Dec 2026 21:54:10 -0500
From: "Johnathan Chan" <johnathanc@novasilicon.dev>
To: 70sp <70sp@protonmail.com>, "Laurence Oberman" <loberman@redhat.com>,
 tobias.laas@posteo.de
Cc: "Thorsten Leemhuis" <regressions@leemhuis.info>,
 "Baolu Lu" <baolu.lu@linux.dev>, "Bart Van Assche" <bvanassche@acm.org>,
 "Lu Baolu" <baolu.lu@linux.intel.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Joerg Roedel" <joro@8bytes.org>, "Damien Le Moal" <dlemoal@kernel.org>,
 "Jens Axboe" <axboe@kernel.dk>, regressions@lists.linux.dev,
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 "David Woodhouse" <dwmw2@infradead.org>, "Will Deacon" <will@kernel.org>,
 "Niklas Cassel" <cassel@kernel.org>
Message-Id: <7ba600ae-656b-4bb8-af69-cf28c022b1e1@slotpi09m36>
In-Reply-To: 
 <mEStaAe060mxlGEykVSPwUbNwvKyYIPJ1D_SaA8YJFSAP7sWV_o7pt7bKjk_-s_y6gMHdbq8u6dECQjigRASsktL8lvxWep5syPEIkfuXoA=@protonmail.com>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de>
 <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev>
 <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info>
 <82B1AB2F-EC1F-4A79-B791-9C14FAFD6F62@posteo.de>
 <b60754d048d6eea9bcf8efcbc17fa3b822a374e5.camel@redhat.com>
 <8be5db5c24af59ff7f83a1b9de978953@posteo.de>
 <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com>
 <2DB1AA7A-ED46-4E7B-83CC-3DE5483D0DFB@posteo.de>
 <24bdde86205142ec5e6b08546a12c297e311126a.camel@redhat.com>
 <mEStaAe060mxlGEykVSPwUbNwvKyYIPJ1D_SaA8YJFSAP7sWV_o7pt7bKjk_-s_y6gMHdbq8u6dECQjigRASsktL8lvxWep5syPEIkfuXoA=@protonmail.com>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since "block:
 Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 07.12.2026 16:01, =C5=A0imon Posp=C3=ADchal wrote:
> Tobias should post it formally since he made the final touches. If he
> doesn't want to, I'll be happy to do it.

Hi all,

Thanks everyone for pushing this forward, and Tobias especially for
the testing and the bisect.

Tobias, I agree: please go ahead and post it, and treat my earlier
patch as superseded by yours.

=C5=A0imon, thanks for offering. If Tobias would rather not send it, I'm
also happy to post it as a v2 with his ID list and the corrected
Fixes: tag, with Tobias as Co-developed-by (Tobias, I'd need your
Signed-off-by then). Whichever of us Tobias prefers is fine with me.

Tobias, your bisect also shows that my Fixes: tag was wrong. It
should be c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()"),
as Bart's patches already have. That commit removed the recomputation
that limited a domain's superpage level to what all DMAR units
support. The changelog of my patch also blames 7c204426b818, so that
paragraph needs the same correction if you reuse it.

Since your version builds on mine, you're welcome to add these above
your own Signed-off-by:

    Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
    Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>

but I'm happy either way. If you keep my code or changelog text,
please carry over the Assisted-by: LLM tag from my patch too.

In case they're useful, here are two other reports of the same 0x0c
fault (HD Audio on an ASRock Z97 board, and a dGPU plus AHCI SSD on a
Crystal Well MacBook Pro):

    https://bugs.debian.org/1112627 (archived, no fix)
    https://github.com/omacom/omarchy/issues/12550 (open)

Once it's posted I'll test it on my i5-4690K (Z97, iGPU 8086:0412
enabled, AHCI) and reply with a Tested-by.

Thanks,
Johnathan

On 2026-12-07T16:01:07Z, 70sp wrote:
>> Hi Tobias and others
>>=20
>> Thanks for bisecting it, that matches the Fixes: c376a3456d8b tag in
>> Bart's patches. The hang at a98db518dde2 looks like an intermediate
>> state within that series rather than a separate problem.
>>=20
>> To try to summarize where this stands, as I read the thread:
>>=20
>>   - Root cause: on Haswell with the iGPU enabled, the igfx DRHD has
>>     no superpage support but the BIOS leaves CAP.SLLPS set on the
>>     default DRHD. Since c376a3456d8b (v6.13) superpages are no longer
>>     masked across DRHDs, and since 9b8b84879d4a (v6.17) block I/O
>>     produces 2 MiB mappings by default, which exposes it.
>>   - Scope: only with the iGPU enabled (Tobias's test with the iGPU
>>     disabled is clean).
>>   - Workaround: intel_iommu=3Don,sp_off.
>>   - Fix: a quirk disabling superpages in that configuration. There
>>     are three variants on the list (Bart's capability check,
>>     Johnathan's/Tobias's PCI fixup by device ID, =C5=A0imon's), all of
>>     which fix Tobias's system.
>>=20
>> Remaining steps, as I see them:
>>=20
>>   1. Lu: pick the preferred variant.
>>   2. =C5=A0imon or Bart (Lu asked =C5=A0imon to repost formally): pos=
t it as a
>>      proper [PATCH] with Fixes: c376a3456d8b, Cc: stable, and the
>>      Reported-by/Closes tags for both reports.
>>   3. Tobias: confirm the final version on the Haswell system.
>>=20
>> I'll check the final version is a no-op on my Coffee Lake system
>> when it's posted, and pick it up for our downstream backports once
>> merged. Otherwise I'll step back and leave the rest to the IOMMU
>> folks.
>>=20
>> Regards,
>> Laurence
>
> Hello,
>
> Tobias should post it formally since he made the final touches. If he=20
> doesn't want to, I'll be happy to do it. I would feel like stealing hi=
s=20
> and Jonathan's work if I did so otherwise.
>
> Honestly this issue is so dragged (my regression thread is the oldest=20
> and it's like 8 months old) that we don't really need any more=20
> confirmations. If the patch works on Tobias's system (I cannot test on=20
> mine right now), just send it. It either gets approved or rejected. Th=
e=20
> patch is very simple and definitely better than what I generated (whic=
h=20
> was approved by Lu).
>
> Please, Tobias, if it works, go for it.
>
> Thank you.
>
> Best Regards,
> =C5=A0imon Posp=C3=ADchal
