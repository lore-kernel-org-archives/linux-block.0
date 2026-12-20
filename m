Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797731132;
	b=BJKJJ/J6fm2rBvOpkMsl7gIBLcnpQ76uMsJED08dZu/3j+EUH9/tGn1S3Y6/IfYkZk5u
	 Z27We9wvkh78XQBMirReVZhnXuOyUkBZ2kVonAjSzxG0HbMig2siIgje6OrPxxdJ7/ivB
	 a7iaaGI26x6Qwcwr9IARFgiSU1RHZpEVdvL8uvexqSUfC7lUNJ4PTb07is+vpLaMnrhqm
	 isnU6gFsO1yPru+IYi68Klzc1DLUxmFWnh0ZcZvsOtKpvEBR+ZfjG/I3DrwbrwItCcOxA
	 htFeVB6Be39GdS7NdQy3GLVXzibdZDvOxEUU+8MFfTEM/dmc3p8LB3uyqcJIg7CW39w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
	b=OzG6WiNpyHnVcklXSpLC7ksWs4xbj1gcXqO3S8D2l2AkwyZEnOqME7E/NtdmeESgdyPU
	 fZ+EOKuC/ze4B0ytcUVMy2In1EJ/69ExNy6vB1CWPb19ZK3XuGf5jHdkILZRMJ8V85PXf
	 7UcIT+0gKHtCYtbJFmy1YvwvunpaerZBgQqwH/6e8xTNAopG7RpQtfY3UEW+3meH/kSKI
	 ncq29U0jupleAu0ouOash7BLM8/7zZRdfDe3jZmriJB8NWEottmgbxJm0Tgd4ojAO/YQn
	 iVOqTDPDAeosQ0m/pfEuK2GblmlTemzFgOBqWDz1ZN+mSOlUO1Mv/r6WyNlOa/J4uvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwSZY6Hs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C905606A333
	for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 01:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C905606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwSZY6Hs
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681dae74a85so343650d50.1
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 17:45:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797731131; cv=none;
        d=google.com; s=arc-20260327;
        b=greM2rcxwpLaLncv9idfBrGyYWo7VFTOKTFvIAy4Y3kJO73CeNcuIiICRWSAjmW2DK
         W+twZ4xoG2Onm4x79Dpv+iXHMekhtYhmOZx9oOB7mkNtMIdciJcMWA8aBpEdjlK3POHZ
         MVQyW8LQBF4ZQ06cTsr3ulHqkNEa371f7dKuBalWfO/sPPy/8hKh3b2S1sm2935MNWr6
         iCcp1Ka7Tweq2OQprxdTBzrX+84j18Km8hpPU4KAAPKyPrhUVlb1rboLNO9s5/koW4J0
         9EW5X0E5tRoCBD4e3fLFx9ABAmjGVcCPTfg2pe5dRa6cqx/FqmYT8m37diN3l/ubYJQd
         BCoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        fh=s1Zu/xkIlcXtdD/cZNzcKbXppV6Uh7oA/hzXAXcfeBc=;
        b=h2ISb7MROUunfgV5AyiuEwrjWb61PQGlEko4QrdGhbZMMNA13NR4oOPPMwnDJoaLMZ
         vK5DIdlRw5Zfp1pXn6tRYMoYAt0i8YzWOYOO18UFpYKdJbtK9ahtikYfvR1lm4aWRMgk
         d3GE10bMtngTKEv/CLcF3kr68UC2Baw5bJ5FvADYK9NXjpcp19tdoRYGE5ryAUqbul3G
         S9SjCI+rAPOmVyOcYal67CvMTbNSwGFe4Lrzk/wyZuluNRyPEtY52hChN0RK9b25twbS
         rS3ZINH8EnlRpyW6h3w1LY/nKdOmpNeFES03fsoBOu8vE/D/AfDRep/LwYd8ZTet3P/M
         dzXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797731131; x=1798335931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        b=OwSZY6HsH98YTiEGJgI5Vgfbb1y82i5AMu9NC3dnlQRVARiJrZjvhkNDt0LiNW1bwE
         KbdM5K40oH/PCJ2tXJQFg67wKegvItdqHq4jd8CoFcD5EAywseBHvOvjnrvo8sfUVo+2
         Q97gN7CEHpiyZmLrjUnkZYVPSWtHEL3iVfc7Em5j+XfzMBtji5zZV6yASl/eUPWpC0tt
         OuJrW5nEtDlTAo8zelH2J4/SN8/rgy3gKX1KjKrZxOVpCbaFEp3Ygd40T4gIyiAW0OTr
         nrmNMdmRrrSKVVeMLWk8Q8lUMEUmbpfL2z9hoy071yp2umf8tzFj//0V5z0qMOxyT/cu
         MnDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731131; x=1798335931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        b=cKgwouJCXy3WUDB8WSNU7tFbqYZ6VLMgniXK+84RjJOK2PwDd59ofD4l6In9Se3gV5
         UltZLfokT//OP7A3Oe2b1Xqja+Td7QJoLAqdoj6RgZ5Natgz4nOeVsC+4loykLPw1x7A
         A3lPWS6j3za8ua5Dw2lrtZ122f6ch5bST/6x5V+BlZP/37wAELF4T2/OmfP2ghxROWOU
         laln43Jks7WuV+t1ETo9yN1OD7YRitht3ZOH1KMNO6bZnje/YBQS371PZEkny6vMRnkN
         dPQRE+s+yYmyuB3N+KmVFzKUwKZbrca5g3ZpexWXuNuXTFCaN9D0P7g/KPNWEH9F20Ra
         L9OQ==
X-Forwarded-Encrypted: i=1; AL+hErHyDfxEIErdTmmmupwH9FdcCRqoHk982kK/MAYUBrmBHSgndpakeyloXsBw5sZOB6UCVishk33LNjVt1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUPLLhUHVnjyCWPtfTQct+/0Kj6wP4F1y6G4NkZKnL+P7U9WlD
	XgW49/dxV/JU7KJTG6piipn3ad2r6M/Z4Rcc3ptEhYr3kd6uboxatCkmB02uS3y5fWJAXtVXFuw
	+1YSuDl6s+GvTTr7iHb5YGDqAuVFFHJc=
X-Gm-Gg: AZFdTZcDh3b+b7geavgbO+jkVsl7Rg+Kjr7ESMqsARfJrQ54uCJOc5xwDB6CgzqoGjB
	peE5MAmM3dU6sHYbim1YN30ld4prYIDVVMULvk7z1MtLbTGVJb5aHAUN7IXZ6t7IaEqYJnKpkTH
	c2oFNFOrr01HkyhkgsmMCRhglKnx+GgZGTJcNaSLTXQBLFv4KwxFRemQKaVrMRYeKpz05UW346m
	405tAukml08SlHW8biJ/b7e6mJEj0GJy8z3QOcsvC3nwqQhVG6s9nruIjZHOBgAAZIghi+gaEQG
	86J8gz17f5BkP8ziI5mriiyPf5A1rcQQ1wlow7NWVeHZQjijYwcue6o8xXQE0vUzP2Ov+Z0RKYn
	9OSneqEnZ/65wAWFbp7cE1cK1Xz44G30fsig8hr+Pt/58tFrxIEsMT3GzA/s=
X-Received: by 2002:a05:690e:13c9:b0:681:ec90:3574 with SMTP id
 956f58d0204a3-681ec903cfemr154289d50.104.1797731130949; Sat, 19 Dec 2026
 17:45:30 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219132150.2175111-1-l1za0.sec@gmail.com> <2026121928-frying-sway-3d84@gregkh>
 <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
In-Reply-To: <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 09:45:20 +0800
X-Gm-Features: Aa3M54qiGFxS3gbegNV8k8aPgRJelF0Hxdc9Uk4kQ--ZkYjkcc0oxRHM7boR0ak
Message-ID: <CAAwbnpeo0e6yGw5jtSDh_KyEosek=jUTx7+YERaVNmfE2QrLNw@mail.gmail.com>
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg KH <gregkh@linuxfoundation.org>, cachen@purestorage.com, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:38=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/19/26 6:30 AM, Greg KH wrote:
> > On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote:
> >> From: Haocheng Yu <l1za0.sec@gmail.com>
> >>
> >> The integrity scatterlist mapper traverses all bios in the request.
> >> Counting only the first bio underestimates the required entries and ca=
n
> >> trigger the segment-count assertion. Sum each bio against the lower
> >> queue limits and check the full count before storing it.
> >>
> >> This issue was identified by a tool developed by our research group,
> >> which combines static analysis with LLM-based analysis to identify
> >> potential bugs in the Linux kernel.
> >>
> >> The issue was identified through analysis only and has not been
> >> triggered or reproduced at runtime. The described failure scenario
> >> and impact are theoretical; we have no observed runtime symptoms or
> >> corresponding kernel logs to report.
> >
> > You have done this for a LOT of patches right now.  Please slow down,
> > reproduce the issue with a real test, and then consider sending the
> > patch.  Otherwise maintainers are just going to delete all of these as
> > you are are just throwing them at us with no feedback at all.
>
> This patch is also garbage, so yes very close to just blocking this
> sender.
>
> --
> Jens Axboe
>

Sorry for the noise. We will make sure to carefully verify the issues and
reproduce them with a working PoC before submitting patches in the future.

Thanks for the feedback.

Best regards,
Haocheng, Yihe
