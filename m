Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905391;
	b=o9pF8UDhOq5oAG1e3LyB/F06YddPPltMe11tdOk/kEqWozn/3TActlS8vxiAZbgsPpYd
	 Kuen4yEwI4vLqtSCdCzEA8cwaPlyZJq8CT4my2/VtI/sXSWtAKfbGLIqfgDVWYQNQP3b9
	 eBmIlcyFgXZeMhbwSl5jcoBD7Eh+3LZ/QtRMa/131s5ThsuzLLSU06XTVtsmG991M9LRn
	 j0EAe/2e8q9ic2fZ+KZpezR1PpUVuT9XJ3Yc+G7W27ygjpSML2F3hvKHJBzJtj6cAnBd+
	 k6kaBDN6WrtFDkZ1NTLlULcwEPH4Gg79/7/hdBPu2KaWG60F8ZWhZ3o5YerGUK2rklw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pk+3V76atUleYL4PvFG1xGa8X28mRJ+QBboAKvz8/hw=;
	b=RDBR7WAh5KOHqWQeNeMMPqA3MTQ/l7z4DExWb6HTjOc7h5YW/U/XqAp5bvnaDTN6O/9D
	 f3/wEEyUoLiREE3QvOBkGhCRymX5EOMkvIkqLJNZuq6trgYB9e0fwGRy6kc4UdBSmK33M
	 E6RevluwIHmiuGbKB8AfzYrzQqA7KjTCT9BUx9HrXEIzvo7GLcKaM0e0fPj1ye05s0YMV
	 YC33whFvJJNl+/fk0tESX9nKgpno93vuojics+vreYT4MHxdrk037eKGwvTn9YRtpeq4b
	 O4Rl7wy3DZpQzPhhzoctjuxSTa8edhnyC1yT9vluRib2DyY0B6+5jG+B5KIdokHWoMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=EY9+Ev6T;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA20606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 12:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=EY9+Ev6T
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id F2AEC240108
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 13:23:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796905384;
	bh=pk+3V76atUleYL4PvFG1xGa8X28mRJ+QBboAKvz8/hw=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=EY9+Ev6TT2h5fwcr63RsCqO2QQGczH4kfFHFnP2EDWRZMOT2laxej1J/K5QmmIdkQ
	 ChGZzfMfsAii3sHjk52/z7LpYZ/+AsN25aXfDSoateZSI8/yf7Pmq4IYKOH3FpPYPL
	 NSk9p9XD9e/Au26PjP7E6tl6KmOLueN+KJjhAzwtDy+E7INt34uCiG5xuo0XXbGvPw
	 OV3WK1MD7udYR74cIWuj3E6HMHdYa1kvQT5BhG/t1L91JBQw+FR70bk47ooWP2bHyK
	 ccQWj/f6Go5OeE8vetI5uwfdUGhISbIryVg5jP1JhzEccMlPDPD3ylUjGbNmh7COnS
	 sB4VhmVgT+jhQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jlX0j5Zrfz9rxS;
	Thu, 10 Dec 2026 13:23:01 +0100 (CET)
Date: Thu, 10 Dec 2026 12:23:04 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Laurence Oberman <loberman@redhat.com>
CC: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_iommu/vt-d=3A_Disable_superpages_?=
 =?US-ASCII?Q?on_Haswell_when_integrated_graphics_is_enabled?=
In-Reply-To: <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de> <sashiko-outbox-256317@kernel.org> <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de> <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
Message-ID: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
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

Am 09=2E12=2E2026 18:25 schrieb Laurence Oberman:
> Hi Tobias,
>=20
> Reviewed-by: Laurence Oberman <loberman@redhat=2Ecom>
>=20
> Nice simplification using INTEL_HSW_IDS=2E
Dear Laurence, dear all,

thanks=2E The Sashiko AI review is really cool=2E It suggested me to doubl=
e check whether this many PCI fixups were needed, because they were expensi=
ve=2E Knowing this simplification, I can see how some of the other quirks c=
ould have been implemented differently, although they may have been in plac=
e for a long time=2E

In any case V4 has passed the Sahiko AI review=2E Do we still need someone=
 else to test the patch and add their Tested-by tag?

Best regards,=20
Tobias Laas
> Regards,
> Laurence
