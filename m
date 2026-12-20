Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751305;
	b=xG0yAWzgKRxDAR/XvM2G2rSfQNnoa3VYrMZErVkStLScsqJ59iTnbjQCWFq92nCWrXAz
	 DNF6ZPoc5BtZmL+VFZ4FwqduPl/bPyUwcAIUeDdlm+nPGYIsb6afjZlGHlumnjotG6mdq
	 NNcisnXOxOi0YFEqPWYIgRR4Z9Fa7EDNZcaOFr1TgyijzeEOzJ+fpj2tBxGwKFmGxmJHK
	 WovPNMwo+I5ShHRK/23v1bu0bAv7IpZLyw+YK6IMhShk5KpHqKoxXiDjV07f1dL8FKkI7
	 QPHXFSOrXLQquCNUysNvEYQuZqS8yR62bjKcJNNDvc4anEm9OrXpDlnwKodkHpNHfoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
	b=Rf6W5k2g9FekVra9xntvxy+XbHkw5D5C934lPcHfr770MbbVeMGSH3xZNGgxOHO1iPzJ
	 qb5at/A16GuWAmGw6+dgA/W7FRviZQyiWzqybhRH0W27ubOuNMwpMBSka/QCRDhX3ZUeC
	 fOFlI8bZF/TUXOSy12Z1fUbXzUAvWs9wxayYYHOlyb7+NqhJ7d0Cr5X7xarxRfH+v8unX
	 Ngk+oM/qVT7Iotn4uFN//4GvCz80jOxn8Gd85LgcPCP+5CoWpVEwPFtAZqfBoLwEjw7AV
	 Bb8m2i/XzX0DJfp8KkV5rkr10yH6PYxANK2GCV/FKD8cRlMyTnQXyV0UFh/iXvgZm4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAorOFDa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14C4606A325
	for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 07:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14C4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAorOFDa
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7eaa6aad2so8747597b3.0
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 23:21:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751304; cv=none;
        d=google.com; s=arc-20260327;
        b=OuhtzOv2kPX7N7VRqtLdXKSsJiwe+OR9f6XZpmj4t3XLDs7wRkOCoD4O1U3sNn790n
         8R/w3VJ6UR/CV+J7FLoA61StYbYTuLa3Sl5Yj3Xrx7cuHGYchVZbtTZ+jRBGAJKbsWD7
         7YgOICllBJ6e0uLyyw6pXKgLihmYfoftHbIRY9JfCW4i9GMQUF+J5p+AhovcQukwoRqJ
         KACp2QzF3/6wplMe2EQk9ne4QgNf3f/frfhdkB24TcOvIOjbbcClFJ+T8Xxj4tiaxPmb
         6ABlOl5EvyACvGWfLxOO4md3R/bhKD30agPbHV7+mSp599/sx2C5UtvlKb6/MTtaSLZG
         ARyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        fh=7pDj5b4ZQQ4n9VyRjWR0elVjZP4J6bTSoL+g+675+DI=;
        b=UeYXmFCDlur6lCCNgA2WRpyEgbc1JJ1mu3LFZkumYy0fqnSClUKCtm8piiWUhali7+
         HELMHvIO6tQVVAb2B8n3MLhTo3AhDt5FiUBQw4/u+RUczt2S927T819iiiwDQ0EmzujW
         n5BuBEEGm3nIEmy2dd9yu62KhANBdqZ+/4PhHk6j6zLXq/3iWa1JR8hhzW2s0UZTyqWR
         nWkhkKSc8LZtHQaE7cdVeHMef86QYQd91RTBRLRPZKuWRsXbBV5Z50wYLiUI/ygODXRR
         Fuqm3yPm6MBP+eZFYHamSh27qdvmVjy1C+KUHfiyE6IsGzInIILJXEWVs4duNgVMC7e9
         pDEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751304; x=1798356104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        b=vAorOFDahPrIUUdvQHvpVmBAOw+p6EYxxgO7+wg8sp3WjUFzTun2SOi9Nq3wL70b2p
         yRYazsSiPMqZS5nYJB23hQn+ltYeR15ivNhEUgboXFuErfcv89BbDthGKDwvSGSKcwXW
         G7jCTsi56gCGcxfRjbPcXEnN+YTI1FEB05FRcCQW/C1XakusrO7S7ajr7YgDJ/Y1GSpb
         /obOACIX4WBXiJB4NwnIdB6m/XpyOdBzhs5BRVY1tLSUrgsk+Q7D+nYRqW5TzDVcrDYF
         3bcn72CbMt4++mdOPR5+WHeU1X++6oDkPeQOl/UE6pJouVAJ12trKl39VKCEZ1C8XnNW
         6MVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751304; x=1798356104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        b=nUmwXHwwTiCW5wtujQZvYIS/pf0Sy2PjcRi7H6ZWzdTvjeRaG1N0dLOGoRJN8p5/qs
         piTI0wnQRI5eoQ19xF2/sFFq4NwwHI+9yjc2CgO9jpHBSMvvMD/fdBuvKg0MjaqcmIvQ
         +0HWv351reaoZJlUNytB7IzS3gnegNUEh5PEaAWY0qzrx2eVvIFQG8ZpffDOhK5ca+qI
         0GbDsxi7y9VuM4Eq3aqJqt7dI5BQcwF+jnbDlaWG8l1LQwuStPyk+CYT/1V5VtyKLksJ
         7h/7N11p4qOfyYPqRIR+Vr3pJ+1q7RonOCaBMwjgLhkjXL1MsOyRmFuvQTcskLKsQP/3
         CZCg==
X-Forwarded-Encrypted: i=1; AL+hErEoHxtuKfpcTBeBlFHbvfQknCI4vPxsIXltIORIjFp6wVGso2YgRbjN1xU7hB4Si5iCQ4fXCegGol1MvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMBhDBu8ZkRuDMPP4EjjhAiuRaSbr4CvFz1PTtIxcJhpWHFxZi
	fq0eO1rLimCdbaVpifqGkAykssD+oVZ4lBL5wJVK7CaqE2mRmXS2jhgFhboQ49B/JLtyXfGRZhw
	+7UewW7jF4kdzQWef/88HzoAE2jaHezs=
X-Gm-Gg: AZFdTZecItEnC7azO41FHDDLk9BymAkQHtlytgLH16GneYl97NhBYCOJUXTI1FUsI0E
	g92+3ggqZFqmH3J8h7teLnZnYN/fELJ/6dNob92p9feI9JZEUw2iLU4DrHcfScC+Qmd3n2+tb9r
	yNmQ04MGOuQyrC15VEZR1aHAON6RoHgRgmvwBPwSjdSXXjflHurNvCNnbVBUu5F8wkuvBbQSQs0
	ztuc0GzoBWuzogcIOeIw0jacpbmIzu+ZVYudR4Zn3ooJRKE0YlxaOje4E0VrAU5G6mWguhbD1qN
	NbwxBnutsHPcQHcXkUPmDQkqERiGE0/Amz0Gu0EeppKTmZab4FA+380ubEBIl6yxpAmf4EsKwTp
	OWfpSjohF15JkBapk3tDDNbQLYpLyhbfCAmCdmq69FxHcRLVdgOi9sU8pjs3W9RpLPng8oORLDN
	HrQ2Py
X-Received: by 2002:a05:690c:e1d2:20b0:8b4:e1c1:2387 with SMTP id
 00721157ae682-8b8e33d2677mr7901417b3.52.1797751303737; Sat, 19 Dec 2026
 23:21:43 -0800 (PST)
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
 <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk> <CAAwbnpeo0e6yGw5jtSDh_KyEosek=jUTx7+YERaVNmfE2QrLNw@mail.gmail.com>
 <2026122053-private-poet-f2e4@gregkh>
In-Reply-To: <2026122053-private-poet-f2e4@gregkh>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:21:32 +0800
X-Gm-Features: Aa3M54rD4wiUcrb8JVyiBGzhUJ1spyud20lO4XXYnc5Q8Tl3HndJ0YbELm_pD0k
Message-ID: <CAAwbnpcuG9L5om+0VM9UHrY231LxuwCQMssqAuewrXartZBAWw@mail.gmail.com>
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, cachen@purestorage.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 3:15=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Sun, Dec 20, 2026 at 09:45:20AM +0800, Li Zao wrote:
> > On Sat, Dec 19, 2026 at 9:38=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wr=
ote:
> > >
> > > On 12/19/26 6:30 AM, Greg KH wrote:
> > > > On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote=
:
> > > >> From: Haocheng Yu <l1za0.sec@gmail.com>
> > > >>
> > > >> The integrity scatterlist mapper traverses all bios in the request=
.
> > > >> Counting only the first bio underestimates the required entries an=
d can
> > > >> trigger the segment-count assertion. Sum each bio against the lowe=
r
> > > >> queue limits and check the full count before storing it.
> > > >>
> > > >> This issue was identified by a tool developed by our research grou=
p,
> > > >> which combines static analysis with LLM-based analysis to identify
> > > >> potential bugs in the Linux kernel.
> > > >>
> > > >> The issue was identified through analysis only and has not been
> > > >> triggered or reproduced at runtime. The described failure scenario
> > > >> and impact are theoretical; we have no observed runtime symptoms o=
r
> > > >> corresponding kernel logs to report.
> > > >
> > > > You have done this for a LOT of patches right now.  Please slow dow=
n,
> > > > reproduce the issue with a real test, and then consider sending the
> > > > patch.  Otherwise maintainers are just going to delete all of these=
 as
> > > > you are are just throwing them at us with no feedback at all.
> > >
> > > This patch is also garbage, so yes very close to just blocking this
> > > sender.
> > >
> > > --
> > > Jens Axboe
> > >
> >
> > Sorry for the noise. We will make sure to carefully verify the issues a=
nd
> > reproduce them with a working PoC before submitting patches in the futu=
re.
>
> Please reply to all of your existing patches and ask for them to not be
> applied until you can properly verify them and resend them.
>
> thanks,
>
> greg k-h

Understood. I'll review all my outstanding patches, verify the issues prope=
rly,
and resend them only after verification.

Sorry for the trouble.

Best,
Haocheng, Yihe
