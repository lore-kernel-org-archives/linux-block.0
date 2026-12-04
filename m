Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374330;
	b=rApoHzWx+xF3qehVVKKL2RhxXdW4LJfN526igo4QjqVZvac3p20EkevVqRb0RsXifXon
	 teUCwfNXpw1nh+e6IEkTYj/gYSygDe4gAlPfbBF/dCAOhUum/onTyVXOf1Lg9yJNQ0IeD
	 cEOUZ1U45Ds7r3hInrhEW7pzOtjQbJEPKXnF0Rc0KcAYDo10LgiBg1YSCzdYoyzF16576
	 jDOJB28ubFf4jLGBb2szFM93R4jaEeZSvuYr8kXclw4JMRWxo/CFnU9GeiStwlHmYPfjf
	 4kSCN7OdeRpj7DqligYNGPr7ZnjE4eC+U5AlEUHojjpyKeyq2CEc1+NPRkDPw9kghxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=b7XuhgAOBphb7wrNJmFYKlVJScQMYgj+NiSaVISUd/c=;
	b=cXZ3syUpRvWIio4oTvQGSiPdWaQkgSzR1VEsU3aHywc0TPHsaDf2u9p53gZXhPOUcM2/
	 6kvdDOYKPvvBEp2JODS5p+FYPYs9hbiC2QLD7YKIbhVlZZovgi6NFdF94fFXaWjLJahUw
	 h0J6rekHCgm/oPGjxKDwxRTSnsyrotnsohE/edKTdDGIb+bTgp0lq4e6uIe4hYbaiDASK
	 RR5y0EYYP1EA31Q35NWyBe1PBt/yistbD6fl8HTXmMvPcJF2ff5+Wy9ploICn+QGsmaaA
	 GB2A5wV8MwNc4x2TB2de8lnXIdp+j05L+dHrGj6JY1FuWVUVOzhfNie/uUvvn8V4sEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=QaOoZPKP;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6016C606A32C;
	Fri,  4 Dec 2026 08:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6016C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=QaOoZPKP
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jglc06GD6z4HBZ;
	Fri,  4 Dec 2026 09:52:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796374320;
	bh=WjO999KxBWA6naryR1rQsopHi0QnWG2cUlxloaNPvQg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QaOoZPKPyjNDpxCQcabQSDfOp2Qi6VEAzCmiJWuaxnAtlFIKqHbcQDwKtwG9AsI8R
	 Bld1AQv/qB2vLNHp58v116dSkYBZlLkYo6EH6FACDYy226WscM80h0YfwlKGhyB79J
	 N3byfhRuTQhY70wadSuODdxadeYjjInxijDX3814gi8c07OCot6yuV4wDf/k4JLXjt
	 12++HUoSy4mLN2YAqK5AQQdChuJtdUn7BrkcLLOOTixR2WZksbNMy3BpuuZB8AV+e6
	 oWtDzyBckKqa3i3KgbTXjkoPovQUO9fVfrXXbFxMkOohip//7gGJHKwveYg8z1Le4D
	 2rG9Ax0B4lY2g==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jglc05WRPz4G7N;
	Fri,  4 Dec 2026 09:52:00 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.898
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jglbz4Nvfz8vL9;
	Fri,  4 Dec 2026 09:51:59 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 6F2D95F8B3;
	Fri,  4 Dec 2026 09:51:43 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info>
Date: Fri, 4 Dec 2026 09:51:41 +0100
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since
 "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
To: Baolu Lu <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>,
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>
Cc: 70sp <70sp@protonmail.com>, Laurence Oberman <loberman@redhat.com>,
 Tobias Laas <tobias.laas@posteo.de>, Damien Le Moal <dlemoal@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev,
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de>
 <awSs5Cw3hFkf4O4T@ryzen> <ec36d13e-e4c2-4bfb-8b50-69d4a1628839@leemhuis.info>
 <87b1bbd8-8113-4890-8623-738b19a9cc7b@leemhuis.info>
 <a0ff3156-add0-4f7d-8373-09f95bd7036b@acm.org>
 <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com>
 <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com>
 <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org>
 <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179637430416.981325.12981063352670401197@mxe9fb.netcup.net>
X-NC-CID: kT8rInWMmp+Su1al+IqlBx+ozOiY2HdeUd+IfZGhzwhG60+dV8k=

On 12/1/26 10:04, Baolu Lu wrote:
> On 11/26/26 07:27, Bart Van Assche wrote:
>> On 11/25/26 2:51 PM, 70sp wrote:
>>> as I mentioned in the referenced regression thread I reported, the
>>> patch I sent out was basically an example to show that it works for
>>> my use case. I wrote that I don't think the patch is ideal (in fact,
>>> I think it's an absolutely terrible solution to fix this). This is
>>> also the reason, why I just sent it as a snippet of code.
>>>
>>> Please take a look at the code before the regression started to
>>> occur. It was implemented universally. These vibe coded patches are
>>> horrible compared to the original code. We are literally making an
>>> exemption for a specific CPU in a place where it shouldn't be. The
>>> actual correct solution would be to make a patch which works
>>> similarly to the pre-regression state.
>>>
>>> If we are going to merge something that is made by a LLM we should
>>> at least make it good. Ideally made by an actual human.
>> (+Lu, Jason and Joerg, signers/reviewers of the patch mentioned in the
>> Fixes: tag)
>>
>> Is a better solution possible than the patch "iommu/vt-d: Disable
>> superpages on Haswell with integrated graphics" I posted here:
>> https://lore.kernel.org/linux-block/
>> uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-
>> Ubrekb7LPwlRxhCW0J91UBf- TqeRoJQfgYIYBRvMsPmE-
>> Qs1eAg5zbDP0s58=@protonmail.com/T/
>> #mc147f250c5356e3742ab3d30ccf6b4a3a8c4196b ?
> 
> I noticed that there is a similar fix here
> 
> https://lore.kernel.org/linux-iommu/20260929151832.80069-1-
> johnathanc@novasilicon.dev/

I might have missed something, but it looks like this is stalled again.
And no wonder, even I feel uncertain here, as there are multiple threads
and fixes (some of them similar) for the problem. Will likely be similar
for maintainers, so I suspect none will take a closer look at those
fixes unless someone re-submits one as the agreed on path forward
freshly, containing all Reported-by and Links to earlier discussions
(the one from Bart gets close already from what I see, unless I
missed/misunderstood something, which is quite possible).

Baolu Lu, could you maybe take care of this, given that you authored the
culprit, even if that was quite a while ago? Unless somebody has a
better idea.

Ciao, Thorsten
