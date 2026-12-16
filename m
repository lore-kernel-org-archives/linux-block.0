Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459808;
	b=asku7ETjOR/l/mjWSdW9U1of33Q2wE0B/hI+izBK0bUaMecghg+0B2POi+6HamZ0nwPC
	 j3vU6/Uq99Imi2LuEFFpxEeQL/vOpaAaWopzFGVsV3tw3dLFkYSlX2OiZXSVNLaDBzO8i
	 LjwrodRWNJv3ZxpXeQ12tMACtzdIBdvPGcVCNZ1CUgcrdy4excWeJvvZcMDSeUP4l2RLv
	 AUEx215qFKdV2ASgl46hoptpY4zrr6/wgDKAAuo0TMZ61QSz6nJ63uTb/DUcGGZkoHdyC
	 XAoeVrzSBrKAW9AOA6Z2+yLNyh0KiIRoOkbIeOQITct3baTbfE5QfgqliOBdiP30Arg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
	b=DfQM+YupQpEVENw6oCuCQmoCTWPB+FMc3q1ioJDKlBFQFHI7VAdfzsSgqDU4TVnOqpiq
	 cRBNuTUOLrS8DBzK3e+U8yxKO8HBOx8bLCQ3wjxIHExd5uhUXfcDWUmwhY6j/1ttl2+Vp
	 k2mYp8HDecWwyHCpgtbUFJPK/qfogapwHnaBWd1hDpk+2+x4coTrh058TpjHAva4xTlYX
	 uqjnldHKoXhBE04Ep16fCplmCmpT51Etad9kwgmVcagpB12RtuMePoDle85JTX7UQnY17
	 biONLusmri93RRXuOJ24dc8upDYTOGoPq5dEKmDNyBK6FkfAywWXyrwDJX1xnw6+uEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SYSbmijS;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3905606A326
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 22:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3905606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SYSbmijS
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso826555e9.2
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 14:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797459805; x=1798064605; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
        b=SYSbmijSjxbTQSPIZrpiSJNOw/uRmkqLeQqUFU9dYBGzlSPmd6+AgB4BQ8YThe8EAC
         bw0FaF0CdiZY1+fOtPjVofuSrPTi/5rRaDZQ2ScNoybhO0ElCYieoG+qdukKWO5PBgp/
         MqvKf7QjgCCXMaN+VuQoHr/OwQvdcXAk9MW4e994F6NcKu5UA1rktrL288r7WfpSmUou
         tb7tVHpQf7/+3DLj/h2YuUKM9c1EGmmGFSTsG+SVc6dBCSbzRNW6/2pII5e9Tn+9YvIU
         XQQxBqRoEv/aX/WVFyTNFm63DE5Kv6MHt2e07b/UV4mCcMmQoX+DgGR6NGaZPcjfEHxU
         0FLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459805; x=1798064605;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
        b=edyF9YmUKuDD45VQaFK35VWZNAq8uOTZxXWi88f27iaesy2XsOoXwsdxhJUEnyLBsV
         pjVJlREO4hkGDSJSoYPyHusBLvgmwqQDixeksk6if0l359un85czplm/NykuIQgm8UHi
         BljCiB3haDHOjPeDP/FMMQ0pDTPyvQPVW0FIyFs82YPeVfinsHPbDoqL3Lrkykiy8pZu
         lUbeiMCznk4l5lhNFhNWHXF4icSvsBL5Q0dJe/xOEbI51fCytbHq5V+IHmpbf3xU8hQS
         D07yEiEcY6R6kZuBtbcD2P23nR4XHc+/fYTSf7eecpXOn1miUCrHoZ8yTAaZAMuRNX0R
         B/Hw==
X-Forwarded-Encrypted: i=1; AL+hErFi9jQsKiOp+I1jZADDWFUwXTrKGIXoT+wVXRJkxytBBj6GgrMvuBEoZPARlgVN7oHZ+ptUBmLLlr0gXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLUDtYba+bYIOeyuBMETdFGi5raStJfH2Y0LtqtmjVWhaOGBKb
	WHlaaP3tPexVNhk3zdBJmN1JGQ2yo4l/jqV4U8BOE/7mEN+WaY39irCC+18ofLV3m+w=
X-Gm-Gg: AZFdTZf5ithENwc0Who90DVlayfJtAiMbcoXa4yJzzEqU7skA4ZI0ler9hCAd4zB5RA
	2SjvIuqEBV4SQOavdwkZwFMfTIVJmRH+btexCE1U4fcGu5yXj0wo47IYJ3v/TxPvC3TCbQd6Tjo
	r9kwjJdryzBNJY0GihVahB7kEIW8Mf89ByEHyYtWXHNHS8BRdulG5HPaLjo1C2TviQ+HGB4SPla
	AjK+sNfFJ6Pqk99bnLH70T4SuHjFR3DCGLB+EMX5DVUQq+CtThFVi3g7/ElXCy/cgmE1uM4RK2T
	VCECA0tjxnUGnwdWKkK6mdKKIQCMFXw/0adBh/g+J0ljGXD06udcCvP/nV4rU6XfL99aYGSXDZ4
	OK2SkwDGWOCaDRbf9Oc/XlRzGWbTrQ5fP20pfQTIr96cEw4VMgKshkeKLhX31E8/jRGeueUYpA2
	z7GhjiG7UN5gpIXDHfQ3VLbPVgvt4OUTU0STmhkHgX6GQneQ31v7hbtLVplwF6TkHQ0kRxY1t+Y
	T8/uKbr9cEMCY0aueDo0IZ5MxLm3SuLB26eVlqikoOpKnP8nQFm5Eho9zDSiPsK8YQiPN0XdFRT
	6q+Ax92GF75CXufGzB6zgb5NaZmFJ4MgUphRdToP/UGWm2uc3lqSB9myZrL6ziQyyFc8Akm83ai
	3S1wTUzFgBN5U9rSFYQ==
X-Received: by 2002:a05:600d:6510:10b0:4bd:99b2:3629 with SMTP id 5b1f17b1804b1-4bd99b236fcmr15796655e9.20.1797459805279;
        Wed, 16 Dec 2026 14:23:25 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm38596315e9.1.2026.12.16.14.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:23:23 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 23:23:22 +0100
Message-Id: <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
To: "Yuyan Dang" <dangyuyan0427@gmail.com>,
 <christoph.boehmwalder@linbit.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <axboe@kernel.dk>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
X-Mailer: aerc 0.22.0
References: <20261216061803.397-1-dangyuyan0427@gmail.com>
In-Reply-To: <20261216061803.397-1-dangyuyan0427@gmail.com>

On Wed Dec 16, 2026 at 7:18 AM CET, Yuyan Dang wrote:
> In drbd_create_device(), create_peer_device() allocates a default
> peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
>
> Tested on linux-next (next-20261211), corresponding to the DRBD 9 rework
> series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
> and multi-peer", Message-ID:
> 20261211175147.688458-16-christoph.boehmwalder@linbit.com).
>
> Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>

Thanks for the patch. This should really have a "Fixes" tag for the
mentioned commit (and also the netlink commit, since it fixes something
there too).

Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and mul=
ti-peer")
Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")

Otherwise, the fix looks correct.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
