Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608160;
	b=0KXQpYorwfLoi9lTT3N9vnbLL70UgVv57pnycQx/ZGqspFE4Vgs1CZajVigW71dUgRio
	 UVpSVk2Js8VvU7M39AvMcFNWSlnETQIX8vJUZkR882EXSFT6PuNQ2zwdS41fqoHEji8Gl
	 RYtl0ePQsIEABvzNukgzSEo7LL1Y4axfsjkKu/+9rHX9F+SC3diByMELqGYsJ4WGDpjsQ
	 HvGFgVQWDHp3n2xkq+Kx06psc9KIvMJL/2F2Wv1Ihz/NJkDyfiHFrm1RHEWIaIMvRISas
	 VytOCKCvh9ee7WFv1vLBYX+bXNAK/oo0qSWN5tbkeyBBZ/GBrPhsES5EBuS3FbTiMcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
	b=GXQqTeXcMEhjjsgJjtsCXSnJJNP97FoThzof22N2HZfgTgLVtat0B3e1trZlC/VDPe4y
	 TJMCtTA9LFUuTolfNYQ1bC77VVOQYUIHVpPn+IrJ/+CDg250G0F/wDy3FRe43osHYsHiV
	 UOFx9RUAEfXOGojfmfd6YZGE9s/lCv8ZHyEOdD0ys/CrzTM18Ga4SnbXMlCbuw/exwo0q
	 L2gN6u5cMAI3RZVN3p0DGpTJUxjacbZD+7sTozzVzoNHHjYkzaszEy7z1rj/P08VWhIaS
	 J3KQHm23pCMm/e8wYB7TWS+Hp/QodQFiLHltd8idWOyVtGbLdc0OWilO3bgpwlvq6Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5yAHhlT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17005606A336
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17005606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5yAHhlT
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2687274a12.2
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:35:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797608153; cv=none;
        d=google.com; s=arc-20260327;
        b=rl4NYEkoZUEYVkqYhHYDwTJ2rZuq7Mj4i3HE6NcWc7xZbozVHjPCvi8Aa5OZ+3S4pN
         Q1jPWmZUAOAcTM4PbupjlB13kWkSaKE7wBByXDQy6hk5Dq1dTFTx3HEIrMdlocmTPCd6
         dApOm3UwGlEcTGNjSy7yppskCAEEQpm3DxW2CIxGRToROcf3bYbau/039WD3KX8YbR77
         V3NZ/99a5NC5BAV4iF0rIYkYKhh2Z9/NQbGR9oR+nTa1gLproyi0Vxt1tTCrnT8G+A/S
         IrDR8c+DoQ3nTKR7hE7089SGMkDayY6f4jUsiz0yTdQOAmw0BEhgOj7zi8zuB4Qr8YOm
         hqyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        fh=1hmAeRszUUiD1UV/HZpkC0ArJdvi+kWs2pbw6T+plP8=;
        b=lW+/ReZMx2y0Y4qPgSwfsS6OJ9GOak9BJ4TUIDz/8atM9MK03uCCSGB/KZUhlDDiK6
         WVq+ATOF/Sx463/xKJgjdF7JRyJGL1wz/Fvb1EUotdwhinhrX+1PIhiB7wwJ2X/R7O4Y
         sSDg7xuSApOZBjnn81Useu8arM6O2FSGf/kfU4q1I5Xr2QHb06gJr4MHY7ZcbKxUK0LB
         6dr7aAQu2celASDFn0x8oV4tqDr11BegSUPYTA11rmbb/crNm8P4qxV1xnEw6EX14l9F
         voStXcynAB8XHYhw9Uq4QnYWZvZGFes82koGZZ0WLUZrNOQZjWDmfDapo0zJ68/+qB1R
         Qbsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797608153; x=1798212953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        b=R5yAHhlTjyVr2087Thm8L910vYupfxQGO9ZskNH6TT7HCWl7iDu341O2Tc0BcJzWWx
         8v6PEFKtjSZ/AmIy5wi3doJuZZSyVpVwzkGC/GYeUkNASphrU5yZvENjl8RetPnTJZ1e
         13UX22X8t0GBVzWEnCfZnffk1rRGSa+xMVLeesfEKNGo0+hQ35NjUN4K20brYJ2vpatH
         YlKPp9yn3vvw4DhjR8sgZqKUBCKGiijYUzFmGgmSVn14I0W917n7gQ7eu9vWm6v4UmI3
         fWEgOrIKr+RQoNjjTHZEHLgNYHMUrD6pDYGEz1OSvvYadTLKFc90XgqAIuDNEyHvO0Vf
         wmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608153; x=1798212953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        b=MPzzZv8fa1QzOFyEMJXuZRMiujm/9XBg2VcUF6nJJfiIHG06Ghe4xZh7TuEpzncSOD
         H5oMttMHlkmQrhpfkq6heoYY1py4JXZsCkC1pyiINAkvSvgQOsasMT9qE5GK2JD5YHKr
         +IFXN4mDRMTkI3KSM41BeKcJxsIMkvfA4t/GKbFRzPc3ou1xlus10p3DZqB4o70EAzdS
         kZzBmf5rMg/KRrmGwETqNgBIl/doWFdAML3k8YhOqN1V2qBqCuQSEm1JU1tduO7PSoMG
         DU8yOagwXX3Gs4h4xVH8jDT4xtdRAM4tODbRKE74cr685BpyMv+VU+1ch/b9gBxoSRdI
         Utrw==
X-Forwarded-Encrypted: i=1; AL+hErGxiPykBWJO8c3sW5qDoc88su7tvV+Jg1mroO56LGGwc/hJ5PLOGrXbH1IX0loAmM3lN6tWCxtTuwxFqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHeGlb2VN9gwntgKpiE/+YAVOTtn4G3Tvb6G80cwvqRKizI9icN
	1jXmY3xY0M9CPycPE7SfZODkXPUXAPCvlXT2OPhuY0TGry63k7fEBoxZoAKSdO2HnbsiSC9En8N
	II8ZkVOTYo0gENwC39eUjC36QKCG+jHJjWZGcAQiT1g==
X-Gm-Gg: AZFdTZcq7Mc2a3Zio3bxv9gqI4j0+TsWoUwRYTPb0wBFAlpnWSogtRBg73CJHSi+XJa
	qAg8B8fc8IzWTFjbVk7SXDQxRvvMB0mt3Pn5GbI1XIJ/JfirEyMHRGGVmn3uwDYACDHEVY57qe6
	Xb/xMLbAfaUYU8FyePbGU/o7NFIw/rLTf406lfRQW2jKa5LYRmj8o9L4QUzZkVY7n3cshTUkNhp
	X+nTNUkbwJHb0IZ3NSEZLLkNR9s6XmI0aILfybNOcJ6usy2N4Xg3VsVLmm59E1ZMEwoeFOoz2F0
	UQXa0Mdj3Ke6oNwR3MunujoTtbvzFz8gOaDkEgteNL9roaw0CrMhkcicZBl+5E2fzNQP5bUchJK
	iKW9lI31aLhlTgR5v4JycSe/DLqeY5E+n3sTAXvUV1Y/GWh0F3EiOMN+wcDfL+DooMwwyx12Hhc
	B97b2vkbaBmJ1hCX0bzM7+UaFa91fDIgDa/rmNPZrlVWoncRIvEclxfsDygt8w1BGQl+bU
X-Received: by 2002:a05:6402:3991:b0:6bc:919d:107c with SMTP id
 4fb4d7f45d1cf-6cb344dc1c2mr3721239a12.14.1797608153481; Fri, 18 Dec 2026
 07:35:53 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218150519.74965-1-frederic.nass@clyso.com> <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
In-Reply-To: <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Fri, 18 Dec 2026 16:35:25 +0100
X-Gm-Features: Aa3M54oTIBOTyuHvKGWZYXA1RpfhapmFatpBLDr9rBbUeBxP5TwoWIkg0m-vRtQ
Message-ID: <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Ming Lei <tom.leiming@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>, 
	Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:20:58AM -0800, Bart Van Assche wrote:
> According to Documentation/process/handling-regressions.rst, Closes:
> is preferred over Link: for a regression report that the patch resolves
> completely (though regzbot currently treats both equivalently).

You are right, that one should have been a second Closes:. Thanks for
the review.

Jens, if you take this version, could you change that Link: to Closes:
when applying? Otherwise I will fix it in a v3, with Bart's tag added.

Thanks,
Fr=C3=A9d=C3=A9ric
