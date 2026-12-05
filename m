Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472750;
	b=1hdG4iOSOGiBsZkxIn1K56EA2POprkCoZAb8djZSLwYXkakRf80UMhVJdU4vLFxWcMR1
	 ypRvmTz7oLQZxOE1Jt6jDifUhnpODeJxIHScnzPtrK+PRszffOL7u8pB4WM2rOxCNwd3o
	 9jgDHhbpt1d9GhzcCSUyTmQtnGOgEKmeD5oHCHHdUG+oeGDwpvG2FsbRPP2fuolDw7l2O
	 lKMkfcvEdjH5qUze0TvbJsnjGDcB6j5lhXu04apcVKT29XRlK6L7J/LvwNeRGFsnRKmpo
	 RbwNg0fxgtt6aj5yACsf91VUc8BOipH1Lmiir/N+blSKC2chAiOMf7Pyxiojcsq433g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472750;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=u1gslz3VYqjc94ogGKh9tz5lZsYEyzPBM61dZkhBmgE=;
	b=hBRi1fSi0ytOryhdxgA1r9elScObQqExdDJnKsOxGmReAIGWeYi8u1bEaEGCsRcQ5nKi
	 vOMlM1fceiPHBo65lmMFcajG4IWN45S9jyZiJj6X5G/7XejfiQZIakzRz3oCpeD5JLyqt
	 dLoYkP1d43VfsDPQhnR0kciFuRgq2RQzUUbZl3IpsTukc0Y426jQw71T5aoTNu1po1s49
	 fGBpfWyqu/dw8srx8IHuBMzeNaW80J/FZVwK3OaQDSu4gSk03n34MobXjh1DQqaiXf7uN
	 rUAFXZD9ylBJyFo8eitWIVfa8dlBldt9UBpeSId6MLGLW1LjB/rWfbakczJs2w/LPHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=g11T4ru9;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1F5606A332;
	Sat,  5 Dec 2026 12:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C1F5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=g11T4ru9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796472745; x=1796731945;
	bh=u1gslz3VYqjc94ogGKh9tz5lZsYEyzPBM61dZkhBmgE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=g11T4ru9JCcZdlPlQg0cwpbWidDsZ8o61prRmecer/sNxT/7oeVtnQcVIw+6GvQ7C
	 nmvzZnggDPwCayuoeP10ngiwo5t++qgNjMzoUc/gWIV8+ZQvdqXOSf/SVWDadbOfuJ
	 253dM18SjFsBCPpcp7lDsGs+ISh1YgiUWdwgxY/LmaaJy4lH66ntAVUiON9N6NaHHd
	 fsu9U7vq5BVXG51MNWW01deJsWRJEE7qLAw+NeOtoXGy7+7cKC8fWtY7+ia8Gcqyia
	 /g4BiS4KhB7UHLU8HhqoW2Vq3laeI1732TF7owPig0UOSGztaTo0YjVcjmmWhOoyEi
	 drjyvlXEDFz5A==
Date: Sat, 05 Dec 2026 12:12:19 +0000
To: Laurence Oberman <loberman@redhat.com>
From: 70sp <70sp@protonmail.com>
Cc: Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Thorsten Leemhuis <regressions@leemhuis.info>, Tobias Laas <tobias.laas@posteo.de>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev, linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
Message-ID: <0Fo0X0ZiGX46GnFyYjv0tHPnkSnYbA-mgSd7NaLk-FRqf2Qm5hjzXXU03DmrkV7D8bs5wwx94kiBQhsCug6jyU55_E67FmolcnGcfVe_mm0=@protonmail.com>
In-Reply-To: <988593f8f1fd0936d145895ed06b2de34f63225c.camel@redhat.com>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com> <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com> <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org> <f323c3d62265dfe90fa71514028af4d35f6e2420.camel@redhat.com> <e_efhbm0Vxq0FxO3-QqPkyhGrjzTvBDYmUOsGgmebVSyd0qsXXxYFXwC9sSjRAP06gcpsttHunBLtc0Mmt0cIjEI_0sDXL61lnxHhmuaxWs=@protonmail.com> <l7ImnFzOgVkMzGhZoxCBcI1dAbMnO2NlsstuK-4sh3CyOpWhWAC1RqFIr4CW82iTy3FZe2r1k4EFFtecv5PClmy_mvh10vI9W_W5Z5p-jlo=@protonmail.com> <0318408a-20b8-4237-85b2-e522883f5436@acm.org> <988593f8f1fd0936d145895ed06b2de34f63225c.camel@redhat.com>
Feedback-ID: 144929603:user:proton
X-Pm-Message-ID: cc0e2c46b49ca4b01e57734c4436a1d0f105b220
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

Hello,

Just a quick update from me. Broadwell might also be affected. It has some =
sort of workaround for iGPUs and I'll try to dig up more information about =
it.

I found the completely same paragraph in both documentations:
Intel VT-d superpage: support of Intel VT-d superpage (2 MB, 1 GB) for the =
default Intel VT-d engine (that covers all devices except IGD)
IGD Intel VT-d engine does not support superpage and BIOS should disable su=
perpage in default Intel VT-d engine when iGFX is enabled.

Haswell:
Page 43
https://cdrdv2-public.intel.com/328897/4th-gen-core-family-desktop-vol-1-da=
tasheet.pdf

Broadwell:
Page 43
https://m.media-amazon.com/images/I/B1coNJwn%2BlS.pdf
