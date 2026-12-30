Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648639;
	b=SydcEyea1xD1tgHAwUp3qy0NuyOBtSJuPuDntPcstE/d2TGc7LydiurlJ+AnzZjhs+LI
	 oleuQgpWvd3sBTYDWbLHJiCKLNBeX1v1Q7mhYCl4nV8+RIk0XBcPyOtN1fRwoR4i1WNl9
	 3UoDIDG7Lxd/VcuZc2K0ZwH5vxRyazvVNINwLGGMfW8T1GZYszlAhunekYYxHI2/1S2hP
	 w8cZksv4WuzBLWn0GuaxJ142ECPX1HOsO00o4WqtoWgQV4ZIw17F7OP+Duyrs5qlcwK+x
	 xGh5pdafswdNa47E46EQNGH4TDc8Gav4pTVPTBdqoI3khzzyJipzXaE+EfC+7dA347Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=ggOFQhdtc1ywMn4PGqnlkanAmmXEXVeLsoMETjsrgSE=;
	b=TYE8Qo0yPvnllXO+evR8L6BilVASxcuAOqp2aga5oMEUn5WFAkQxuyurVTnX44J1i40V
	 jVO7JRinrfMVUHWp7OsCgXw/nB7+PVPMY33o6ihjwkau8cXCdUeY3cv/YMzn05uG1Jzl6
	 DxKXlY1hQG2smYuOlKeOBfh5HIMOP16ItfXBxrwWdKiP5mYtfUgl2KsLMiyMQ/0/9ZpW4
	 TUaP6auO/XeKMGmLVVw3tjaW/T8Ge+L7ILMM7j9LYt0W5647YB+XOGYqnDApM+A3NKjo4
	 wCyTJcZOowb6XEbDt31d0ESpAVmK1K9oxGsotcYVrsLPbBwafgcEr1mQqMgUofbCq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Qen6N4NS;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC14606A684
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 16:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC14606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Qen6N4NS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so19534395e9.2
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 08:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798648637; x=1799253437; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggOFQhdtc1ywMn4PGqnlkanAmmXEXVeLsoMETjsrgSE=;
        b=Qen6N4NSqSoc2SMlBLFISoajCrip09wHg7+kZkA+c6l4c8jgfq5k/VnH+bkSgQJZct
         3Gzo6UsP8V+/pFw9NAs4tJhvGW/q0Gw9yhL2EpMyUM3VNa12nc0u1Fdgb7dYNLxXw+Cw
         803NJRqji3GBh36vGXV6fZaxJlbDKnwmWmGCFOi6lPYWfusK41oF8wGO7tBBaRLiwDcd
         vnO5qrl5bGuOCoEJFrvTBda/WZvtfUjkFRaL5MAutMAS/N8h+rwaIoMDbjaLuxpr2uNb
         cAvODGltW8iThpTYM0wEW8D41APQYD8GhzKp2u9EjdW44QmGkWYNIDM/AgtAkHbKtxB5
         xyWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648637; x=1799253437;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggOFQhdtc1ywMn4PGqnlkanAmmXEXVeLsoMETjsrgSE=;
        b=20iDl9XEtnFec+sTNYEPhjanMkpFGqhgVUxKMvMS4V32/+u6CDSdy2oWaf+F+rp0v1
         Ekis7zamehHZpdrtH1L6+ibbVrRg66aQ/T9rgktab3IZk10FWq96DIGYGMY0L86tq9yD
         Kr3mLGf86BBvjT7fLwURExFh6QcaVv5TDl9yYOah/KxzDZYzgdib5jBK89ZdUikPUVi8
         JTIdtswh0Qr9DhcvqbspKeo/ATwapqaj3cLax7HfmD9eLge1jDv7PuNEo8Ws8OBsx/hj
         pR+F3A0/VKJtu8ALEiOJJrzQIhBxmHarsSp23LA4DRhlgQfTOOGWf6xoOS6cyDK3qlWS
         IK9Q==
X-Forwarded-Encrypted: i=1; AL+hErFBw/+NQ7cFunFxPcKWGflVcaAyyBFKX/TEQjnOdEpSLTyskGsyVGuhsE2Xg8OAf9choliA+7FZeO9HGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpYDaDai81KPROeeFIpUhglAR7Yub8u7llLKSKScyLmcTTlPb2
	fDiOKGvFVVTa1PPiIbHtx4ESvYGxJWY7tY+EX0YFkgfpMD2Tj+VBH/NA8LA6yeelcNM=
X-Gm-Gg: AZFdTZdxzV0HxPt/lkQmjEfWz58c1Yn8QcJAXHVtwEnpUAEJOhY6oojrmcXFSYvVciO
	N9XE7+ZhAj3ZJmcPJovTJWvdFc9R6HhdmKmPy0nsegKB3n9Rq21JmTceRtuNaqhA5CNfnwN6rn4
	B1xZmncbnfEMVa3NzGzeGP9gd0IzeWEj/iFHKqSsF5rXjU2btafzJq8gn1AqeA5PHSaJP1R34Up
	JDldpeVZzNRN2S4OnAnnumXZwa2Uik6kjd4BakqJDvHMf7f5R/5Hc1NFkx6eRnaS0l8HLcgkN0l
	j+sMSJraMzSoSXXue9X/Jc+ZVEm94K8SaENcPudMVKyZZiCbSmZiWzczDTMFCKW0xK1IHsl4hzo
	d89Fz0SXH02NcHlzN3QvL3j4ktUQV9BVAQm+uY5Wp7roezJd1km2zC1zoADnWIRHsLIPN+xJyEG
	5/2/r5c3CaI99cJKH9+uK0st8Hd2T90WSC6xxi5oPHQy00N+7QkOWIl+5yh0KQfvJu5xIcDAN+/
	LF6JNXRl76YcEbTL+MDFnH9CF6lZ3hzUYQSEEkgt/ZnKhbQUp9g4C5rh/rB+HZCKLEH0fLJo+/f
	QTM2ekNJyOcC++cAzyvYG1sCzBWKYecV1XxTf+NNKRr3uUXk7wi028nlehsq3UxTEa1hVjsddM9
	wmQd3M6XGh6/oLo4oDfg/XeSIbQT1RhNIaJMRdJU=
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr399077665e9.25.1798648637498;
        Wed, 30 Dec 2026 08:37:17 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm732047495e9.1.2026.12.30.08.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:37:17 -0800 (PST)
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
Date: Wed, 30 Dec 2026 17:37:16 +0100
Message-Id: <DNY7Q8HPV6Z4.17HMPNGA382EH@linbit.com>
Subject: Re: [PATCH] drbd: free the old resync plan after an RCU grace
 period
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "lirongqing" <lirongqing@baidu.com>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>, <urezki@gmail.com>,
 <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261230061705.1899-1-lirongqing@baidu.com>
In-Reply-To: <20261230061705.1899-1-lirongqing@baidu.com>

On Wed Dec 30, 2026 at 7:17 AM CET, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
>
> drbd_nl_chg_disk_opts_doit() publishes a new rs_plan_s with
> rcu_assign_pointer() and then frees the old object with kfree().
> Readers in the resync controller take rcu_read_lock() and both read and
> write through that pointer (fifo_push/fifo_add_val), so freeing it
> immediately can corrupt a recycled slab object.
>
> Free the old plan with kfree_rcu_mightsleep(), the head-less variant of
> kfree_rcu() that needs no rcu_head in struct fifo_buffer, so that the
> object is released only after a grace period.
>
> Fixes: 90c6c2914539 ("drdb: Switch to kvfree_rcu() API")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>

Thanks, looks correct.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
