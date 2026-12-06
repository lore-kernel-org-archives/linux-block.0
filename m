Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796569087;
	b=epOelqImIL668r/3/Gg4l9tuH3do+jyqlqdYZEEqClws6tazyWCZ7VZc0jKezx+94zHT
	 NcMjutoSweB4w9K1ZJiBslIP0tDyLhjV965BD9B7jqoXPjlebRNhbG80N/buOwHVC2GLA
	 Gu5tVYF1cd1WUqVIfiGibCnExaRHfoosAjF+tHXVPMgoQysSLaGdHkL2i2jhA6z2cYAlR
	 99OV2ilE/eqKSGTrU6sMzMvSLz5HT/MpPnjUN6Co4DgMU0Z5rRgT8QQjkJx1JoEv9yUXH
	 mCGLWD6toqR6oHdT/XYrWrm3BWxJl3yqtH8hAzjGx6WbXxuX5VMswYoMNMOSnKCArCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fjpspHr/sKwAHvpjZicYiucHdGhrVAseNbR8Jdu5Wg8=;
	b=LekwR2vmP0TY+z200UPZNmGITj2UvE7JlWqEqBzQG3xbFPmYYozvpxt8IbOk2FZyNP7a
	 zdZ2T3xdX0O7XqBDbbmmA7mpUY3AhogQ7lAfF2coprS1YeG3GPCjY/boooRNCHNDTzNI/
	 Jlr+SniRj7bY/YRGAr0jEC2rz0HhJKxBqO07d49h1vwHu3OAm6TyuBA6XB98KQvNqOt2s
	 PahvVy6yJEFcyhBx1I3PiYeXL26p149//d2syIFYN1DYqGZ4MKkmCEMrxZ2OKCCQnuDi3
	 EpN2ONblc9yz7fPzdIuYxcK3d2Xk9WVlmahl06aFtJ6/MRHY03e8DZ7+oLN1Td1kkZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ2PJPv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8ED7606A321
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 14:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8ED7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ2PJPv8
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be9601f31so1914158d50.3
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 06:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796569086; cv=none;
        d=google.com; s=arc-20260327;
        b=D7uurcoB2jItEmN5vIrn03K0U/XP9hUvIxveIGw4YBGMKmsUxCoRnRMaPa6bGYABFv
         DcG0hAtJBiMNi1rGuuadAU9nzf7UJYyX81H41rCbRTCeo9cHg03CHe63ZXA2YXMuT2Sk
         M8yjUVjpgCuL2e5Snq9Xxil7Ndyu+2f24LW67JJnxLrPVNQQBvsSvJE5AlsKtrPsdcW7
         PO2E107nB311KNMYZHuZvUOtb8jN6guVy97cae7hR4E2OxeUn6E3nq449n5fn9H61RJ4
         dicTULWo8wRwMgzjRLDx/8ChKettJi6R8hePpTKSOKGLnJnrqlgEDN9Orb0qqtI5tc08
         pf2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fjpspHr/sKwAHvpjZicYiucHdGhrVAseNbR8Jdu5Wg8=;
        fh=gfeutwNgNh6/JemSYhu3NQVaRVVWfFYbKnNGI3711hY=;
        b=r7gQ6gnHyozHOC2jFBdAaBALT0PmlsVVKicVFVEKGO3K+40+9OGch8z20+KO1ARR34
         AjGm/7cNZqNwvvkpeE/JVhAN79u50N1s8qk8WjuA+Y78dm+VL0UsuEnUJ6Bke+275LBY
         /akgVnK77YbkkC0cSyj1RwHH2c8XysNH4YjuhKyeIEQLJONlddncab0yqe5qJta9xuAE
         046jFztQ3/Ms0T8SwCnTGwpA1I4gTNzO7mo6Ei5taaoEe3DdVoI2Z/9ES3i2R4RrU2Uf
         17lkr0kO4EU0QmqSecdQnRfE3Ekc+yln7ZKYTnqERG9IiCoT30Y+0Yf/tAx+qaXOLBWU
         4jKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569086; x=1797173886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fjpspHr/sKwAHvpjZicYiucHdGhrVAseNbR8Jdu5Wg8=;
        b=AJ2PJPv8+XmVOnWprjUfz5vS5PcCLGo3fHn6bg4LyvolpXOCHwcOveoOie8z33qgir
         /pC8eGJt9KO7uEzgVOswSYKfIOmvjFD8+zjbZ6kiFKtyED0K7E1bcXoCgghqJ/7KMYiP
         K5cwzxcJPoQ72TY8lE9bk/Ql2HTknnI82S2HJFqennHW2HZEe4LKC/WMS93qO36mDzL3
         y9jl0asNWf+75MKyroWTCqlHZ5Emk+ZM7lyidjUKqJzQsWDCRyvQivsabCsBysTSBD7h
         eYujFhFqijx+UcPNKN1efh8dgN41uSFAPnsoyCpLxBmhcJFoUt6pSq+ddO1cZvWx7DB0
         ZncQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569086; x=1797173886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjpspHr/sKwAHvpjZicYiucHdGhrVAseNbR8Jdu5Wg8=;
        b=vjd1v6FfdbGUvALLbF9cnGe/KZQ4Sdq7vRV54qvo3r2mdP6OUW4STUhWyZk3/Yxu57
         BcjbD1rLSOvduYfRs+uqtsSaNFYbc8wnjSKVLgiEq3hvVwT31Quk/v2mLKoLayS6zRbt
         j+PSGnTVdzfz8x9OHG5Odk7aBdvqoBpZTg2ksMnJdapGieQKeMeOb+CXQ+Tbu3EG9CtA
         JreSoBnwrSaoTqWNm2+06cOSw7CGzN87pPfrOK4U7XBMPLLJoIdWsk/ypYKYIGTVF7LN
         qleUCZ7J0vP4JJF8quDndm0XAc5mhHRgR1cgrAdAl8yKFdTHZfkLivR1UFxDlSAJxiIw
         LQnQ==
X-Forwarded-Encrypted: i=1; AL+hErEFjRQu7DeSgBihPjM1yv3ewVUXTJN4hCiLkdbrfrcgRI/qCwYmBSW1LZkWeMAus/vDNNb1y1htBjKpRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+/N6tGb6JYILjlhTf01NGk+JJ5R5CVAwL2UsQJk+tGVsSrfA2
	vis7LA40a+4eszv3nZ/8aw47/SWd9aXoSopALbUgQTnFWFWI9MMda3ABvJ0bFakm+IEiBbs837M
	IsETNgBq6S3S9sTqOmu9u7mKi1+dejUU=
X-Gm-Gg: AZFdTZflSnPUqgDYUWwK0m4nLAzAVXcH2K6fjObaNzWkgXE2GDwBPaoBfeRruAR6oa/
	nE6R8mOlFw2IwBI1ar2yfK5SYO/H4jank8ARizQ2m3wSx/h7OiPW7sPdJd6XbL07OfB/tGPv+Ra
	jetSWnalev1pKSBShLlw6VUP4lhw20Fs/0jA7tEcsKXskZf8ACrRUd8QEwVm5M2qoS/37EhPGjH
	nk5tdOnJFfLvBP2G7PvH5OyNOxbqKNHG9r6xOmKiXMZmxey3UUkLXe/R6WkmtcrhSVDpYap2PJc
	pmcHYwIYpqZmADih9/jdYE/ETRxKq0GlbDSKPumIcdGUPd9dB7bbVT5zZy77RCXODOiS5+HN88h
	0IUMz8H8rULRrAqe49apHLtDId6RKapKHBihT2CsAqsCunxeXHaq0G/Ya5KLGNEtw/LEJZawG1r
	nPGH3YlsBfqUg6kyrb5TEbxuJy4EXjmNSXwgV+YixNK859U1Y=
X-Received: by 2002:a05:690e:b8c:b0:679:c916:46eb with SMTP id
 956f58d0204a3-67f6ec64194mr2854885d50.20.1796569085858; Sun, 06 Dec 2026
 06:58:05 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130133403.3789095-1-hanguidong02@gmail.com> <442deed128ab064df56fd74a4100b8f5@kernel.org>
In-Reply-To: <442deed128ab064df56fd74a4100b8f5@kernel.org>
From: Gui-Dong Han <hanguidong02@gmail.com>
Date: Sun, 6 Dec 2026 22:57:54 +0800
X-Gm-Features: Aa3M54rT8bWx2ACt9DwxgGtx0Myjed8nocesmp6H7ymEp0fQEt7WJVT0M38txNM
Message-ID: <CALbr=LZ3r6pw4wxMLgxx3pQy+ZiFRupK3PuEVjsJndgKBgKk=A@mail.gmail.com>
Subject: Re: [PATCH] blk-cgroup: publish delay before enabling throttling
To: Tejun Heo <tj@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>, Jens Axboe <axboe@kernel.dk>, cgroups@vger.kernel.org, 
	linux-block@vger.kernel.org, Jia-Ju Bai <baijiaju1990@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:00=E2=80=AFAM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Gui-Dong.
>
> On Mon, Nov 30, 2026 at 09:34:03PM +0800, Gui-Dong Han wrote:
> > blkcg_set_delay() sets blkg->use_delay to -1 before storing
> > blkg->delay_nsec, so another CPU can see throttling enabled with a zero
> > or stale delay:
> ...
> > Store delay_nsec before enabling use_delay, and pair
> > atomic_try_cmpxchg() with atomic_read_acquire(&blkg->use_delay) in
> > blkcg_maybe_throttle_blkg() so the delay_nsec load is ordered after the
> > use_delay check.
>
> The race window is tiny and the effect is transient. AFAICS, the worst th=
at
> can happen is a task skipping one throttle or sleeping once on the previo=
us
> delay, and the delay mechanism is approximate to begin with. I don't thin=
k
> this matters in practice and wouldn't call the current code broken. Maybe
> this just needs a comment noting that the reader can see use_delay and
> delay_nsec out of sync and that it's harmless?

Makes sense. I have sent a v2 patch adding the comment as suggested.

Thanks,
Gui-Dong
