Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694464;
	b=SpP8xUJfKMZMIuHojPl1t1lryePOn/36ybXxKE38+H6zcJm+5LP5Quox/QJzHQkkyaWv
	 5/iMAoKGznGWNaBUGKXbDBr621v2b/8CKsKD1VbcBbmfIxcCREBp+L+jjkjt6/U7aOL/4
	 lrUkA6psEtlcEyv/vB9k8hh+xQ7V3vyn+uWzLefV5St5v/6hgdg/8mZfEwKESxVJNaTCR
	 Wg39Y5bBXP80xkqwLbFhyXjZ1KlvxaXXCwXLpLiCGtG6vZl9CpyV+JVX+CTTVdvkMInJC
	 ewSSXHTA3lfv7HXEHX6Fy+RwWpYfQdiKlnE7edU6ium5TNpgoOiK6qJUxYtM5k70mZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JWB+9BBsXeyeP2sGPpJyHpToXCG/zaKL5IOS1HfBtpI=;
	b=azzZKMdCupgsTDXUGYJ009mK/+3shqGdhBH3HHXXwaIRunzFmPZPAL6PKk/Riw8snRIS
	 bHmXpFWdv3hq6zZ3UprEVnIBYjduUAuKi5cf75o0VjWZ02NHjAHDTRO9xaq5UdlLczSOO
	 peAP0saMNUaHL0ja8JE55CdyO80DwL2v7tUTLdWYExCCYcTL3SxGnz95DP8iRqL9Ngx7K
	 G+C5oYjM7+ga3eqmlFiGJmO4Yli6SahqjuuR7Xf8e2Qi3QZmnbgwW/mKTfDZfWTVhjldo
	 H+NmMyEX5Mx82Hs+zgEybFTb3+3JbOdfCSclrC86AZyoUmrf89QR/ij2fKArBLstuUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AT6/bk8y";
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F6E606A683
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 05:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F6E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT6/bk8y
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4ed6d69bdfaso4800586b6e.3
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 21:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694463; x=1799299263; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JWB+9BBsXeyeP2sGPpJyHpToXCG/zaKL5IOS1HfBtpI=;
        b=AT6/bk8yEIg82bRMtcv6gzUNhg2maR12/f/hry7Zffdsol1pB5fEh8yU6GBbWLo8nr
         1Uk9qShXYIkrxnNlPVgzoVkIgnMOtp8IpYwt5C2Zw8C5n4A/RRmh5M3nsJBsJch4ahW/
         tueuY2Ya6QKxq+GCZb5A70hF6kexxWaE1koLaPh4vDwEAhZ24a+IhbiC7NdGlb3Q5ISR
         LkFdlrCu7gkeUwO0k0aHedvJ+4h9cV6GhObvg5jOg5EPnoITTgf5q4IRVdrtwmXW/451
         EDwcENhdEDdO4LY9t+cn3vO68pTKecdpFwxFJhiA1DhD8Zqix/QVRbOZ/TZCR4u/kNJV
         Dfaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694463; x=1799299263;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWB+9BBsXeyeP2sGPpJyHpToXCG/zaKL5IOS1HfBtpI=;
        b=QpvuRBBTjfEBgv32iUc2sjQDtbGKWwpaymD7rE4ZNaZx4qzummyS9WmS7HJ/kKLG4q
         shd8alAn03yxPJtLTSkwkb+s/U/W6M/Bb2aANNXGGHSv2FtyaAioPQZJLLcNBkmcQuzM
         YtALWA0a25G4w0Oc+rmNMUPoZ6dSu9e9V9gGa/hvHdxDes0M1C+ad/vlg3KHCCK8XM6S
         kB83WG9hnOwCtlKzwCeTeFsGBHXHpiHsCQcKONejMvrGaf0YSsP0s1eYxp1gQbeN3I/L
         UFb23Sqne16duLIDWP7cAHURZCEiVtpx1xRTe20MxpEzEdS76+iRrKNr17OgPpHYm0sQ
         bImg==
X-Forwarded-Encrypted: i=1; AL+hErE57U2ZY+qJ8opt36CzRU38e87xxiuFSxNWA/aYnK26UKm4V+GEZNoGsMWIq9adOI+pZGjOtlS/yOcJzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGB1Uv2uf4tCKzqpzXvSYxoFR53TFgDe/PLdWTeA/ygTSYIEAou
	3CbZEZVN9qCPXSVkz8qSxBWVOEqM4Wop5gwxHH5VUjjfxVj4z93BcKdY
X-Gm-Gg: AZFdTZcOVA/ymfrfufnmG98tFmhkEOsNBt1EuR0KgDoFlTDYvOtn4UgmXKcUoAva+kr
	ylwqvPV5umCwuqnSZvWDuEMHm6pLBeMg6DnL0DfXB1Y8lOzAsXgF5Nwc4iUXoDthfVtQ+T6PSvq
	AYeJvtNR9+ER1rNZr4pS2wr/rRAfJ+UVtYBCvXizH3Q9rdwHh3ZpZXBkcfoOuUZwzlIE1mw8vJM
	oSAlalj2SMT1i5PhTaRnZcoRg6yVXyMBgXF2rgqhqatSxxpirC14LrKCelkBqoydZDUvcFFzcsL
	DZeAhwdYDk/cWgaQoHobC7ojLaR+pt2+pUyalt6/zHSCyki2fEBqREW0VM8fs8FEt/X5q9o5CNk
	RiJ6FlmxdxuqFNYRwBo38zQ4ol/xswq05hsqu2i5wPRFeDyRJfsaTDu9ie5V1zNky0653TfRImf
	LOCED0DNJcgE0coKsfmEW+efAjrATEc2WfoMgN8rtFJ+cvR1jK5UrHnELLKfh7v/7kXHh5UjW0L
	c9Pgza29Aoj3IeA53109gCv35H2IbaaoW39QH8cJ7rp6dEiwge7jmY6339zzijbBx+AXWTo2IXY
	oLvdUQsPKZGJlMGXemuQButieKk6rYSuTxU/JpTkSmkGdnuqJ+HOIcT03qwYSjspt9XGKFl2vUf
	dwDklbrPrYyl7E5iTuiuyQ85MIwIJRQ0lxUQiAnsKodzyZ9ImZKnxdtMAd9AAMazpUd5of9m02Z
	49/QhHf0Ww0zLwhkAUVRhfVRAIZGwQiEVcNL+ePw==
X-Received: by 2002:a05:6808:6717:b0:595:4ecc:eba7 with SMTP id 5614622812f47-5954eccec09mr8691912b6e.38.1798694463351;
        Wed, 30 Dec 2026 21:21:03 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566e0f697sm25037262b6e.15.2026.12.30.21.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:21:02 -0800 (PST)
Date: Thu, 31 Dec 2026 13:20:57 +0800
From: Ming Lei <tom.leiming@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Subject: Re: [7.4.y, 7.3.y] Please pick three ublk fixes
Message-ID: <azXmOcycW3JSU2IY@fedora-laptop>
References: <20261229021343.391232-1-tom.leiming@gmail.com>
 <2026-12-30-1-daily-reply-0006@kernel.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2026-12-30-1-daily-reply-0006@kernel.org>

Hi Sasha,

On Wed, Dec 30, 2026 at 03:44:38PM -0500, Sasha Levin wrote:
> On Tue, Dec 29, 2026 at 10:13:43AM +0800, Ming Lei wrote:
> > Please pick these mainline commits, in the order given.
> 
> Queued the two for 7.4 and the three for 7.3, thanks.
> 
> > I will send the 6.18.y backports after that.
> 
> Your 6.12.y series waits for those: 6.18 still lacks seven of its 15
> commits. Could you also send a v2 of it that looks at these?

Thanks! I checked both trees again for missing ublk fixes. Could you also
pick the following mainline commits, in the order given, on top of the
ones you queued?

For 7.4.y:

  b79225a8965f80b448dcdd236da2e1ca0690238e
  ("ublk: cancel commits arriving after the quiesce scan")

  fe48d1a8408ebc48459c864597533d7841818507
  ("ublk: fail READ/WRITE if the result from the server is invalid")

  2dd900656b484f73117d7dd56e67f5ab7ca2f100
  ("ublk: don't complete a short request in full")

  b5c19891e3117809460b16a82a2bbc9518d8ac53
  ("ublk: fail a short zone append")

  4fb9a1b3c51d390d76ddcddf175a48d4423db883
  ("ublk: set BLK_MQ_F_STACKING on tag_set")

  f0d3edf210feb89bd99a8c27e64fb0e1a73ae1de
  ("ublk: prevent starting a device after deletion begins")

  f8d8fbc25e945a5aa4aaeabe828fd28fbe86b4f7
  ("ublk: don't complete requests with BLK_STS_AGAIN")

  6ba9f090d5376e523a39e37ea00b20d01fbc7f16
  ("ublk: pin ublk char device over the quiesce cancel")

  7ab0a7ed643108f55682a9e60eb50a7b8c8e2d9e
  ("ublk: let the cancel helpers take a drained flag")

  86ca8cabfa5ec5a0ec44d7f2d8ca8d6d0c2bf23c
  ("ublk: drain the requests owned by ublk server before quiesce cancels")

  ad78e89530c1569bea8004a43c31213f9125351d
  ("ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy")

For 7.3.y:

  812485c8ff2609489b164415befc7189965e1b38
  ("ublk: drop the device reference outside ublk_ctl_mutex in DEL_DEV")

  8067050e7226844fb32062b5cea947e5897d3d7e
  ("ublk: don't take ublk_ctl_mutex in DEL_DEV")

  b79225a8965f80b448dcdd236da2e1ca0690238e
  ("ublk: cancel commits arriving after the quiesce scan")

  fe48d1a8408ebc48459c864597533d7841818507
  ("ublk: fail READ/WRITE if the result from the server is invalid")

  2dd900656b484f73117d7dd56e67f5ab7ca2f100
  ("ublk: don't complete a short request in full")

  b5c19891e3117809460b16a82a2bbc9518d8ac53
  ("ublk: fail a short zone append")

  f0d3edf210feb89bd99a8c27e64fb0e1a73ae1de
  ("ublk: prevent starting a device after deletion begins")

  f8d8fbc25e945a5aa4aaeabe828fd28fbe86b4f7
  ("ublk: don't complete requests with BLK_STS_AGAIN")

  6ba9f090d5376e523a39e37ea00b20d01fbc7f16
  ("ublk: pin ublk char device over the quiesce cancel")

  7ab0a7ed643108f55682a9e60eb50a7b8c8e2d9e
  ("ublk: let the cancel helpers take a drained flag")

  86ca8cabfa5ec5a0ec44d7f2d8ca8d6d0c2bf23c
  ("ublk: drain the requests owned by ublk server before quiesce cancels")

  ad78e89530c1569bea8004a43c31213f9125351d
  ("ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy")

They all cherry-pick without conflicts or changes; b79225a8965f needs a
3-way merge on top of the queued commits. Every 7.3.y commit is either
in 7.4 already or in the 7.4.y list above.

Two are preparation patches:

- 7ab0a7ed6431 is needed by 86ca8cabfa5e
- 812485c8ff26 is needed by 8067050e7226 (7.3.y only, 7.4 has both)

I tested 7.4 and 7.3.11 with these and the queued commits applied, with
KASAN, lockdep and UBSAN enabled. The mainline ublk selftests pass on
both, without kernel warnings; only test_integrity_02 was skipped, my fio
is too old for it. For each fix, a selftest or a reproducer fails without
it and passes with it.

4fb9a1b3c51d ("ublk: set BLK_MQ_F_STACKING on tag_set") is needed in
7.3.y too, but doesn't apply cleanly there. I will send a backport.

> 
> - 03/15 has the same !(issue_flags & IO_URING_F_TASK_DEAD) check as the
>   copy of 845db023a8ae ("ublk: don't issue uring_cmd from fallback task work")
>   that I took off 6.12 on December 25. On 6.12 the flag is also set when
>   the ring is being closed, so a punted FETCH from the right task gets
>   cancelled. If that leaves ubq->ubq_daemon NULL,
>   ublk_uring_cmd_cancel_fn() warns and returns without cancelling the
>   queue's other commands. This is from reading the code.
> 
> - sashiko's findings on 10/15, 11/15 and 12/15 [1].

I will look at your comments and sashiko findings on the 6.12.y series separately,
after the 6.18.y backports.



Thanks, 
Ming
