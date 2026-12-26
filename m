Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.209.25.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296579;
	b=e37osVi4JsfTG3pfBkI8zDcDHhk9h2JTtgHQSaVjrRBLh9b2SKUHcudlD1o8m37x2gHp
	 +J1QH1ZUsJ9mXVGtJviaA4r7NfGj6/vmONMLj6ujqiT/CpnIOCSPa+eO0oOuXInHVDhLW
	 kTTOfLy1ydt7eY5t93WqJUztvmlRwDIkoxKbb/kmyV1Aih+Uw/MD8sxNc8FJESv425HMb
	 r6DJi7fwY+VnQOd1DE7A00GMFjVLPjfT2yrjH5gcs7aG9RaoJ+Iuqxdp66yOE8CMnIAXs
	 zAuXcN8Q4C/C9YBZC0S38wtvB6z4okIZulGockGNjmOGvph16F87WMrhSVumw/7ugdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296579;
	h=DMARC-Filter:Received:X-Titan-User-Uid:DKIM-Signature:X-AuthUser:
	 Received:Content-Type:Mime-Version:Subject:Feedback-ID:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-F-Verdict:X-Titan-Src-Out:X-CMAE-Score:X-CMAE-Analysis;
	bh=nw1WDIX/rJf2tQMQ/KdkHLQQt+WqBrBcrdeuzpmYY6A=;
	b=VQp5b/OiiM3y2AnjcvNJMZigEQPndHJYRnfNPPubVLRrB7XcJiit+zFyfKoDuFa7y1Td
	 bQNHtAzW/uVCzDRFyJCEXy3TLz/uCsy8r+ZOecEeB9VwiMkSBJwc0RceUP/++K/ygewAd
	 YewfVe+PrziCHgJOHXL6ImtKzwA2CmzAGL370eROpshlycdgZAGHTAsGBRxpyqb66xLFz
	 SxrJRsjxS4LIXfLemTYEfCspIllpvrnshnYi7aTMU+cBSM/x6vA+iS8FI5PJlXnNY33Az
	 59F1jAIho7c5gufV5z0vR1ZVQKke4nKnu9VPxbyu3Xo+lrmdWGLtB6mbTc7VnJpFWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=coly.li;
	spf=pass smtp.mailfrom=coly.li;
	dkim=pass header.d=t12smtp-sign004.email header.i=@t12smtp-sign004.email header.a=rsa-sha256 header.s=titan1 header.b=AG6Ptpd7;
	arc=none smtp.remote-ip=209.209.25.108
Received: from mail58.out.titan.email (mail58.out.titan.email [209.209.25.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91049606A322
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 14:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91049606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=coly.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=coly.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=t12smtp-sign004.email header.i=@t12smtp-sign004.email header.a=rsa-sha256 header.s=titan1 header.b=AG6Ptpd7
Received: from localhost (localhost [127.0.0.1])
	by smtp-out.flockmail.com (Postfix) with ESMTP id 4jxQVM2Y3tz6tlD;
	Sat, 26 Dec 2026 14:49:31 +0000 (UTC)
X-Titan-User-Uid: eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIn0..upAPieCLht5JXY-W.u-wZBHNvDopgUCKaelhYXbhXv3tK3akEt9Cfi-IwFzneDwwpUqcT74pye6IO0SY4q8sXxeZvcRxfFjZh9ZdWPzpQugpi.SDjFLtNddZJZW5wRXlMhQw
DKIM-Signature: a=rsa-sha256; bh=nw1WDIX/rJf2tQMQ/KdkHLQQt+WqBrBcrdeuzpmYY6A=;
	c=relaxed/relaxed; d=t12smtp-sign004.email;
	h=subject:cc:references:message-id:to:from:in-reply-to:date:mime-version:from:to:cc:subject:date:message-id:in-reply-to:references:reply-to;
	q=dns/txt; s=titan1; t=1798296571; v=1;
	b=AG6Ptpd7dX5t0C/FS1oyhPMoqaV8lh3QS/v8hK55w7Crxbmb3M9RdiEtR6eaw7H8ne0GwSOf
	y+ZYleX1XecSADP+h5xsPa6oJ1Q7heVCzRtyrq2hqnI/iVLMBt042cpalOmY0bjrOH0pWln/vVL
	/v/YZ2kagU5MXgR2eIHdcyD8=
X-AuthUser: i@coly.li
Received: from smtpclient.apple (unknown [120.245.64.245])
	by smtp-out.flockmail.com (Postfix) with ESMTPA id 4jxQVK1521z6tkh;
	Sat, 26 Dec 2026 14:49:28 +0000 (UTC)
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
In-Reply-To: <20261226134850.905415-1-congnt264@gmail.com>
Date: Sat, 26 Dec 2026 22:49:13 +0800
Cc: Yu Kuai <yukuai3@huawei.com>,
 Coly Li <colyli@kernel.org>,
 linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <15905298-2A67-4FB3-B49E-F41AF5604D80@coly.li>
References: <20261226134850.905415-1-congnt264@gmail.com>
To: Cong Nguyen <congnt264@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-F-Verdict: SPFVALID
X-Titan-Src-Out: 1798296571160534758.3659401.5124480068989096473@prod-use1-smtp-out1006
X-CMAE-Score: 0
X-CMAE-Analysis: v=2.4 cv=WOfGtnsR c=1 sm=1 tr=0 ts=6b2fd3fb
 a=iJlhxMN6eGp5+sNnLm8e7g==:117 a=iJlhxMN6eGp5+sNnLm8e7g==:17
 a=IkcTkHD0fZMA:10 a=CEWIc4RMnpUA:10 a=pGLkceISAAAA:8
 a=is7gpZEhYoliWvGdKpEA:9 a=QEXdDO2ut3YA:10

Hi Cong Nguyuen,

Thanks for posting the fix. But Ramesh Adhikari has fixed this issue =
months ago.

Jens,

It seems people are interested on fixing badblocks and don=E2=80=99t =
post the fix or bug report to me directly.
I will submit the related patches to you, and also post a patch to =
MAINTAINERS to mark me for badblocks.


Thanks.

Coly Li

> 2026=E5=B9=B412=E6=9C=8826=E6=97=A5 21:48=EF=BC=8CCong Nguyen =
<congnt264@gmail.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> _badblocks_set(), _badblocks_clear(), and badblocks_check() call
> rounddown() and roundup() as standalone statements without assigning
> their return values, so sector alignment when bb->shift > 0 is a =
no-op.
>=20
> Assign the rounded start and end bounds back using round_down() and
> round_up() with 1ULL << bb->shift (avoiding 64-bit division and 32-bit
> signed shift UB). In _badblocks_clear(), return true when target <=3D =
s
> after rounding to avoid unsigned underflow in target - s when the =
range
> does not cover a full aligned block.
>=20
> Fixes: 1726c7746783 ("badblocks: improve badblocks_set() for multiple =
ranges handling")
> Fixes: db448eb68629 ("badblocks: improve badblocks_clear() for =
multiple ranges handling")
> Fixes: 3ea3354cb9f0 ("badblocks: improve badblocks_check() for =
multiple ranges handling")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
> block/badblocks.c | 14 ++++++++------
> 1 file changed, 8 insertions(+), 6 deletions(-)
>=20
> diff --git a/block/badblocks.c b/block/badblocks.c
> index 1d7f14c1d747..58d3d6579c08 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c
> @@ -857,8 +857,8 @@ static bool _badblocks_set(struct badblocks *bb, =
sector_t s, sector_t sectors,
> /* round the start down, and the end up */
> sector_t next =3D s + sectors;
>=20
> - rounddown(s, 1 << bb->shift);
> - roundup(next, 1 << bb->shift);
> + s =3D round_down(s, 1ULL << bb->shift);
> + next =3D round_up(next, 1ULL << bb->shift);
> sectors =3D next - s;
> }
>=20
> @@ -1072,8 +1072,10 @@ static bool _badblocks_clear(struct badblocks =
*bb, sector_t s, sector_t sectors)
> * isn't than to think a block is not bad when it is.
> */
> target =3D s + sectors;
> - roundup(s, 1 << bb->shift);
> - rounddown(target, 1 << bb->shift);
> + s =3D round_up(s, 1ULL << bb->shift);
> + target =3D round_down(target, 1ULL << bb->shift);
> + if (target <=3D s)
> + return true;
> sectors =3D target - s;
> }
>=20
> @@ -1309,8 +1311,8 @@ int badblocks_check(struct badblocks *bb, =
sector_t s, sector_t sectors,
> /* round the start down, and the end up */
> sector_t target =3D s + sectors;
>=20
> - rounddown(s, 1 << bb->shift);
> - roundup(target, 1 << bb->shift);
> + s =3D round_down(s, 1ULL << bb->shift);
> + target =3D round_up(target, 1ULL << bb->shift);
> sectors =3D target - s;
> }
>=20
> --=20
> 2.25.1
>=20

