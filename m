Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396651;
	b=SUEhCFoFGbkjfjYvDHpUZ1RWg/kh/eLqRxdC2g4WEH5a/bSpl/yFRnsGHPhBqXP0CMx0
	 qQXwGCalFbmlcspt0DVl4bzZS7zX2JA1+G3e+pTa5+t45q9pZplyFDCabj3ZcRFLw5Uf8
	 YQpihuIQ6fu4ryy3+QDIjphpZ1c6CZCxVFvscm1zmHSuYIuMuyC1K2bUNybVGmQXh13pN
	 jn+P7JK49pi+QvGv70MlvubRhZ72tZqzeJMMxfoBmpDL3o2hGQl/GKLZS5Zlhj0+olmwY
	 ytyyt9MD4Bg2072ltkDFMBYdqI43Bm5fVCzSW+RZAZKGCVEceXr0UeeH+eRQENrml8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
	b=rGJEIXpWddAZNDB2GCELQ6uZUTzSdTsgFW8X5eW3U1MZ5uDFM4ZAa+6YUqRlMW8ZOSRo
	 maCIQZcpMHbAJZdGlWxbANyyuWjQHVHhHLvO/xkF8SXOzvQaLEde0gCNo4LgvavGYBoI0
	 12y9rQ87QdSEZLdstrgc6keXZrF5I4kfjEGtaGKoV0ibLc1y2bfo6Bp+8bC0aAgHKGYwz
	 4bApkDDl88lEcAhE7u6RtMQsuIl4VzPhvLEANqKWS3FcGYBIiMQKmfbs6LTa7t+tPr16g
	 QbtsJm+Pi5r0yIvn+MBpTwqQylzft+C33OMj0MRXJ0LHZo0jJa/tr8L4sfyHkh18EbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6oQ+ON2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B3C606A333
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 15:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B3C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6oQ+ON2
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae3b5b1027so1156341fa.2
        for <linux-block@vger.kernel.org>; Fri, 04 Dec 2026 07:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396649; cv=none;
        d=google.com; s=arc-20260327;
        b=qtbI61VJR5AcgglHEPqnRd3yvqAb+X4vSSrHwG9CKiGeGqGmNhnyp4q42H/B0snaXJ
         HhI+Iilnxb0yRh5aWNoaHcpfCNQAtFOKlzmIVaAWgk1HMZ1Z0ke7yxGwwoT6C4n+3uks
         oyikvkrL13pZdbXL1qHpy7E8mYcG4O6f4zACuNpSTHl3pma8HNA/OVAAY8qAa5Hj5F6K
         ZsMLNz16GqZ0+Ltf0oXluP65OTlXR9NidvaJKSwhnX+2XcdsUwV1NJCxB8wDiwHdz03r
         f0blmIyuqfakPPRD0VUf/vUPlxNNL0C+c4sEq0iVYmnJ4tJX30oZLFl2tcLg/XaOMxpJ
         QAgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        fh=Ae7PiEiBYK/rmPYxWYyZDUswxWff0hRTXlWq0I/7TtM=;
        b=O/YNArvZfEfgvwfUJrtOA0BX3rCZl3x1NK9KaGAGGcy6ZaDsYjqh/XMKu1+p3Z/+4l
         5SentJGMfHciBXjy8exw5PBayQ5OjaKb1LkSZcKiWbHDu4jhdZet7gs1WLtBYpg4yiiL
         s8Qhjs6Rz+ATiLChK0JPsv9LyZaGy7KJjtYFQELWCuG8NlJJ9fj84otzh85OdoU2J2qP
         4neNuOmIICbpEhPnXgh+ATGQlBdWiuXNCPCvZXEm1s6EuA66wxo1Q8JZYesJ2jloNgCl
         LH7PrOWskCPKS3Yvaboj8TpEUbytri99oN77dVukxTZ29qtvRiQVXTSIOtLcW4mXL2Bm
         p9vQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796396649; x=1797001449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        b=m6oQ+ON2ZtOo8+tqB64sKVVXfjp/rMdDaqnG7cVhhQ7XTFxo/5Bb/bbZqvs1hFzLpg
         muf5Zz4nrIFyuB2UvZ/vCe7HErdEUuKpLjV0qLvSPTP/QnjgpGmQHtAlKwmU822FOqTz
         MsTuzpMEqdwNcLb758b+x44Eg6sDJawe4CY73iTIU2nrprhuOembLu4IO62uWW0wQzul
         yB9xdfTnFTELL2/5w851+s0INFMq3/PJh2EwSF0CxOb00ktYVlX2MiMgIvSzj76q1P4z
         xWT4hRpSzdswImaf92QsFKaH7DlBBG82BNndu8UepCE/6OHlUx1+ufXtxU+IzCnIQXkk
         IuPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396649; x=1797001449;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        b=BKHIhJ0Xwp+QYJMW0SJflY+QKa54n7aePC38bsFEiL/r4lUNeIbS7nMNC0En8uciCw
         GouiSSLeIAN5dBMRQh7SzyZuGIVAgZKKga2SmsgCDbCi225Y2CDdw0/47dPbpE4tW+AP
         B+OzWIWCtzinAm/6c3ezlK1/5dfHCinDMRnY4HzG5cCCv/OehEG7gs9Zr+0sjIu0YtMf
         g5ChjQ/tz3sZuC8khzGdE3iO8l6mKCAR06ga92iXRhw6OnEpK4kKt+gbNEVrtiCoK3gM
         fXMWTD7kxa+uslgsONQC65cTG+nAaA96AgshjhgMlcuZF9ajVfrfe/ZKMwD0mW7ZqV1b
         kSgg==
X-Forwarded-Encrypted: i=1; AL+hErHyRdak0+37HEQKlrjjUoyqWJ8FRxUYB/bQ5Eg1K401jqaQD5D6low4IQ252/Qf9fAtHMi0/fqFWAlBBA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/yImBlhKHC6JWT4nrh7s2v9uqQKvN58ocRg7YuZfePmjPdyU8v
	Bje+z6rdRa/8TZSKhA/m8LGz5qX9tgYakyXiwF9STZBlHXwUHtA7EDUZvnyEl/lkklvLC8t+xeR
	BfGpUpc+jzGkaJVCU1h5P1fjs4B3PZzo=
X-Gm-Gg: AZFdTZfe35KXqQL2KyY1khKttOfrD0eCoTEKYGIBFQE4uPOrlUJCc4LShGyuDJxJjT1
	fUq0sP1xpndd0MnpHNMygIJl1qikleXizo6imAPC+cFSGu+l7cFDam9Mu2hmiGWZwyUM3sKB/DY
	rx6/+jNjuLyKdZisLoZucqKRloC2fC+7aAWZPB8hgb7pSY2nlszjg9PrFinbZA0Fp5B+onaXJSk
	18OkQwXRg5hxMYIWtSeWYJgm49AwKOvEonn+wpilakEW6NouJFJuRHMHWQ+ZwH03vr+qvqsunSG
	JhfKOW2E0O7Dz14hp016kI/O8VdGDjK4L1pkjYG3FSkWyEAeWsNmxhEbbonJ7nRAhwZJdQFVosT
	3j9V7r1LCSTR7+1A6hreNcRnd88RAOibvRNCX5HsI0rW08+HWWMG8H8+o9u2g1ohTxP1Ha7kKfq
	ey7xHHEkYSTQQgVQd75nN9FKcq6KKnWkLqcGmCg9+VwlPWFVWWo8QXErJr2juqEg68IEgskWUap
	BWuxos1p9S33taAt7M+bowl/bAeGGjuNwawV0ocLDTjNclh1Np0DKv4g2Gn6ce/na4vr/ZV
X-Received: by 2002:a05:6512:260a:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3861f41famr579115e87.6.1796396648784; Fri, 04 Dec 2026
 07:04:08 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204104434.234417-1-vitaly.wool@konsulko.se>
In-Reply-To: <20261204104434.234417-1-vitaly.wool@konsulko.se>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 4 Dec 2026 16:03:56 +0100
X-Gm-Features: Aa3M54qOVgQClqBsQGsyJLOX9Qvx7Zu03A9RPYUnzrA9tAyOxmxw_mMNqN-PDKg
Message-ID: <CANiq72m84NqLhM_d0q+ZtZycCVN-3cq7++pT1V25_nMVayCyVQ@mail.gmail.com>
Subject: Re: [PATCH] rnull: do not zero past the backing page
To: Vitaly Wool <vitaly.wool@konsulko.se>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Jens Axboe <axboe@kernel.dk>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>, 
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Ozkan <work@onurozkan.dev>, 
	linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:45=E2=80=AFAM Vitaly Wool <vitaly.wool@konsulko.s=
e> wrote:
>
> Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>

This tag is not expected anymore. Instead, please explain the tools
used in the cover letter.

Cheers,
Miguel
