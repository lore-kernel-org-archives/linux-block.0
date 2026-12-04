Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388442;
	b=f5zh3S8bOHN2r3+YcizLLx/4/bhnvqZ2BYA7zSJHvOXEyA+Bx45rHZQL1DOYTRdzrzUz
	 +M/19z3iCf3XZxbl/NT7Jd7yAyhnG3vMfDBiPwR5QuoQeCVo+wJlChvhNRO7eV8Ipkkf/
	 4x5WJAlVbNE/kBrUrFcHsnbKthjaXLXHCCjY8NjlG7SYOoo8Rzxf90ByRZTP3/XMRbmW3
	 tEHhlPpZm4w4Mgv9+CRz5aEgkbBSfMmpgDEtCJNewL11HE1LM9BlzmQKUt2ZexsINTDr0
	 22yTRusCIWO+DWBwgT1SMnqeW4C0fYliPOJKUuCGRUNH2YRLJS+IibhGgLtULbVZhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+EuHV+IIT5N6Zj4mzaKk/l4/TVKxG0RJ+w0pPwiR9Tk=;
	b=U1wVAPIH9pNXPRZfI6QZUe3rY6qRJhKI7a3MI0pR/ENNzDq9iFIXTprCO4+9I05oS6g7
	 rSUbKJxQ7jqfwq2MX7xXTvnR8H1wyNtIWpANwTJ39NkexwVanOKAXUS+lPqc54vBNhXmh
	 8TjFtcMpprdzFwHAFNQh9rG/jO6J7rjCZqEK2u3bLY3g6+vvyX7T1+vVZ41rxVx+yuT9H
	 CqO/SH2uyjspBJIq2YYUE7p/peg9cucDGWu53nfrczzuk+4dv8y0N6PAVCUYsRfY54d9p
	 dCiEnVqGnHoax7HlBKUcrfTcfZvwAZUHvD8dTOPEXE+9cO59uGvxrblHSUgCPIj9Cnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=ccqsgj9R;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440A2606A32F
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 12:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440A2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=ccqsgj9R
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 08EE6240103
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 13:47:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796388439;
	bh=+EuHV+IIT5N6Zj4mzaKk/l4/TVKxG0RJ+w0pPwiR9Tk=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=ccqsgj9RAZpHRZWbGlTrCn1Rpfc7vKYnECgstV8cJ8qAD0SsE8zn8YB/Liw39ge0P
	 UxDUirjZgFORvgTobzpsJHYqqmXU7qVVkrRol6SsMclrD4Bct5lynEW0dFQ0guO/A9
	 85+ykUC4WKFgNuGHFNVTM57DpDqHv3CYlLlftkXuPni4XVeX7aTCdQBluR9NmLDujV
	 3hk0tM2Za/BU/KxUWYCpr3wGClflmZzKVVAsPzGthEwMVJke0kCNnaM5cP4lm04TNs
	 UiO9+FLTgEPRLhdTLNWrJPfRRfMerFPG9tyJaZD3VYsNwUTTl6PW/lOrJQFNC+Sev2
	 jMWGsGULlQlcw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgrqH6Vnmz9rxb;
	Fri,  4 Dec 2026 13:47:07 +0100 (CET)
Date: Fri, 04 Dec 2026 12:47:11 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>
CC: 70sp <70sp@protonmail.com>, Laurence Oberman <loberman@redhat.com>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 regressions@lists.linux.dev, linux-block@vger.kernel.org,
 linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>,
 Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>
Subject: =?US-ASCII?Q?Re=3A_=5BREGRESSION=5D_DMAR_fault_?=
 =?US-ASCII?Q?by_Intel_H97_SATA_controller_?=
 =?US-ASCII?Q?since_=22block=3A_Increase_BLK=5FDE?=
 =?US-ASCII?Q?F=5FMAX=5FSECTORS=5FCAP=22_=286=2E17-rc1=29?=
In-Reply-To: <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <awSs5Cw3hFkf4O4T@ryzen> <ec36d13e-e4c2-4bfb-8b50-69d4a1628839@leemhuis.info> <87b1bbd8-8113-4890-8623-738b19a9cc7b@leemhuis.info> <a0ff3156-add0-4f7d-8373-09f95bd7036b@acm.org> <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com> <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com> <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org> <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev> <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info>
Message-ID: <82B1AB2F-EC1F-4A79-B791-9C14FAFD6F62@posteo.de>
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



Am 4=2E Dezember 2026 09:51:41 MEZ schrieb Thorsten Leemhuis <regressions@=
leemhuis=2Einfo>:
>On 12/1/26 10:04, Baolu Lu wrote:
>> On 11/26/26 07:27, Bart Van Assche wrote:
>>> On 11/25/26 2:51 PM, 70sp wrote:
>>>> as I mentioned in the referenced regression thread I reported, the
>>>> patch I sent out was basically an example to show that it works for
>>>> my use case=2E I wrote that I don't think the patch is ideal (in fact=
,
>>>> I think it's an absolutely terrible solution to fix this)=2E This is
>>>> also the reason, why I just sent it as a snippet of code=2E
>>>>
>>>> Please take a look at the code before the regression started to
>>>> occur=2E It was implemented universally=2E These vibe coded patches a=
re
>>>> horrible compared to the original code=2E We are literally making an
>>>> exemption for a specific CPU in a place where it shouldn't be=2E The
>>>> actual correct solution would be to make a patch which works
>>>> similarly to the pre-regression state=2E
>>>>
>>>> If we are going to merge something that is made by a LLM we should
>>>> at least make it good=2E Ideally made by an actual human=2E
>>> (+Lu, Jason and Joerg, signers/reviewers of the patch mentioned in the
>>> Fixes: tag)
>>>
>>> Is a better solution possible than the patch "iommu/vt-d: Disable
>>> superpages on Haswell with integrated graphics" I posted here:
>>> https://lore=2Ekernel=2Eorg/linux-block/
>>> uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-
>>> Ubrekb7LPwlRxhCW0J91UBf- TqeRoJQfgYIYBRvMsPmE-
>>> Qs1eAg5zbDP0s58=3D@protonmail=2Ecom/T/
>>> #mc147f250c5356e3742ab3d30ccf6b4a3a8c4196b ?
>>=20
>> I noticed that there is a similar fix here
>>=20
>> https://lore=2Ekernel=2Eorg/linux-iommu/20260929151832=2E80069-1-
>> johnathanc@novasilicon=2Edev/
>
>I might have missed something, but it looks like this is stalled again=2E
>And no wonder, even I feel uncertain here, as there are multiple threads
>and fixes (some of them similar) for the problem=2E Will likely be simila=
r
>for maintainers, so I suspect none will take a closer look at those
>fixes unless someone re-submits one as the agreed on path forward
>freshly, containing all Reported-by and Links to earlier discussions
>(the one from Bart gets close already from what I see, unless I
>missed/misunderstood something, which is quite possible)=2E
>
>Baolu Lu, could you maybe take care of this, given that you authored the
>culprit, even if that was quite a while ago? Unless somebody has a
>better idea=2E
Hi Thorsten,

I am afraid it is not clear yet whether superpages also need to be disable=
d when the iGFX is disabled=2E=20
Please bear with me=2E I would like to test this over the weekend=2E

Best regards,
Tobias Laas

>Ciao, Thorsten
