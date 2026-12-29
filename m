Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.235.186.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550902;
	b=RIMMfI+dQ0+w56ER2JwPGFkw9Lhac0tOVge9woDkvpElfz/mlGcXF26/3rzky63dt0p8
	 4v8od8g9NUODQeTvMr/hDM2403XkUEyI166+uy4wlpNFwghPVY1O4I5zyLz4legVtgDv/
	 HQfZbGZz5VPuU/oKWl9eXwKhmkRr0CocS8bIp5IYadORqUa+u4YpT73RK4C1EtuYufga9
	 TBrqV+r0PCDQdAiM9wrlkAz+0y9F2SvLvrlyhwlApmjKdCWcq00l5M1LYQrnk7hDor6oG
	 K/1a8Gbn7rI3fiWKJcqHwcG6Ro8f1Ps8sv66dQv3HX1Ol+cl2ao0Y7ODLdz9xxrtvyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550902;
	h=DMARC-Filter:Received:X-Titan-User-Uid:DKIM-Signature:X-AuthUser:
	 Received:Content-Type:Mime-Version:Subject:Feedback-ID:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-F-Verdict:X-Titan-Src-Out:X-CMAE-Score:X-CMAE-Analysis;
	bh=DklSpkCl732p6MNsmYfbwMXJxmT2lXHHq980n4Eui+c=;
	b=w9ygkiABos5JOwNezy7/ev3Jz0629Y3LxV7uU18lONdFTM1NEB7+GUwRUqhCS7gPYPo2
	 92DM4mfMjsfqc9hxuoQ1BnITQkkfhqwYe7xieArU7M1TUoy8X4eAW9f7hnhUghKZDsbf1
	 TNdemZrZl8pdv9wZtvwXBeI82CkTIXFx+yIvGEOsSaXTBdm3jv5SnkYyXzCI9pE/hCw0d
	 degud4gjKT9mlIOGVP8asnOCEYuDmQp4IU4QArGxXjnN1VhH6HPmo5tPQU86EIaj/HJ7c
	 z0WJ8keEZ6/GT78QaPJfz6j0AkRfkgyHH8ngnQedfBq44ftR6fbnfHpuRwfdQMf+nZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=coly.li;
	spf=pass smtp.mailfrom=coly.li;
	dkim=pass header.d=t12smtp-sign004.email header.i=@t12smtp-sign004.email header.a=rsa-sha256 header.s=titan1 header.b=lVzV+aXs;
	arc=none smtp.remote-ip=34.235.186.108
Received: from mail65.out.titan.email (mail65.out.titan.email [34.235.186.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D8D606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 13:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=coly.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=coly.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=t12smtp-sign004.email header.i=@t12smtp-sign004.email header.a=rsa-sha256 header.s=titan1 header.b=lVzV+aXs
Received: from localhost (localhost [127.0.0.1])
	by smtp-out.flockmail.com (Postfix) with ESMTP id 4jzDYC1VrTzBrJZ;
	Tue, 29 Dec 2026 13:28:15 +0000 (UTC)
X-Titan-User-Uid: eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIn0..fVQWd9HhwFNeXfNa.9tfXFTk5rChyCUplZXTEfEvgmOtOwUSkQ1fOC50qoD32KYyqdSwprCM-7Ne3FMK7oXA5pSeee0NR8I2XolEmorN8hokG.xLq6-WgDgXynwJGHkyZd_Q
DKIM-Signature: a=rsa-sha256; bh=DklSpkCl732p6MNsmYfbwMXJxmT2lXHHq980n4Eui+c=;
	c=relaxed/relaxed; d=t12smtp-sign004.email;
	h=cc:subject:from:in-reply-to:message-id:date:to:mime-version:references:from:to:cc:subject:date:message-id:in-reply-to:references:reply-to;
	q=dns/txt; s=titan1; t=1798550895; v=1;
	b=lVzV+aXsLeTV/ZktUowKzcXy3TtK30sTRt0LRgy3L3gJ32NSgFl8OzDuIvkgVHY6becjmKLB
	2SbAe/al8gwTt5GJXGZmORQF675WnwKo+h2kFUpDdTr8vRp6SkotDTiUelXwj3l0rHYwVnV+t/v
	UorjZ28RW/OLt86d3YLqn2Vs=
X-AuthUser: i@coly.li
Received: from smtpclient.apple (unknown [120.245.64.245])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp-out.flockmail.com (Postfix) with ESMTPSA id 4jzDY76qD5zBrM4;
	Tue, 29 Dec 2026 13:28:11 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] badblocks: assign rounded sector bounds in set, clear,
 and check
Feedback-ID: :i@coly.li:coly.li:flockmailId
From: Coly Li <i@coly.li>
In-Reply-To: <7448690A-DED8-4061-94D3-E0735066A2BE@coly.li>
Date: Tue, 29 Dec 2026 21:27:55 +0800
Cc: congnt264@gmail.com,
 colyli@kernel.org,
 linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <802C66B8-54AB-47BF-B19D-769BEFDD4B29@coly.li>
References: <20261226134850.905415-1-congnt264@gmail.com>
 <01cdb6c4-026c-45ad-a1af-ef882cf92167@kernel.dk>
 <7448690A-DED8-4061-94D3-E0735066A2BE@coly.li>
To: Jens Axboe <axboe@kernel.dk>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-F-Verdict: SPFVALID
X-Titan-Src-Out: 1798550894992531902.3646241.3569473027288200339@prod-use1-smtp-out1004
X-CMAE-Score: 0
X-CMAE-Analysis: v=2.4 cv=csEie14i c=1 sm=1 tr=0 ts=6b33b56f
 a=iJlhxMN6eGp5+sNnLm8e7g==:117 a=iJlhxMN6eGp5+sNnLm8e7g==:17
 a=IkcTkHD0fZMA:10 a=CEWIc4RMnpUA:10 a=WSxbfzFknoHzpaVvpNwA:9
 a=QEXdDO2ut3YA:10

Hi Jens,

> 2026=E5=B9=B412=E6=9C=8826=E6=97=A5 23:05=EF=BC=8CColy Li <i@coly.li> =
=E5=86=99=E9=81=93=EF=BC=9A
>=20
> Hi Jens,
>=20
> Don=E2=80=99t waste your time on this patch. The bug is real but the =
fix is improper. The fix from Ramesh Adhikari in Sept is better.
>=20
> I will submit the series to you.

Just FYI. I release there are more improvement necessary for current =
badblock API code, especially the concept of bb->shift.
So I independently do a bunch of fixes, will post them out for review =
soon. =20

Thanks.

Coly Li

[snipped]

