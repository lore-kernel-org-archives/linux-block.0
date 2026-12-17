Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513218;
	b=YxVCMqeTu8Jm54TFIDClUfV3Df7Wb48iQyQWi+W1mZWLvryq3Tdt0qY9s+eEOqiSSQnJ
	 HsawQt99fY9H3RimOWkL3KFQCzAjzvYJjJJglVej3LahJ2wwrgexFVJuxQUzWyQaaQ/3r
	 E7vJjYap808MvNV5sixZ6Gu9w2aDVaobDc0nL3oRFn29qgTTzEi9FAwVHiAwost81rV0Z
	 7/ULHjliEEkeCeeFd8+Z4TOKsOwjrYXXwZ6/uqhoxbh7fhUDBmfgwrYWWxHUrXnzEdBSn
	 y8GGbq041RyJ16RyTbBs1LphLpXgY9vxd/s12Sm5sERDHMRntJC+ItnkbpEh9rVbTag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
	b=cO1uj11mHj1FM3o49zxv7KGBuhnt5kkHk+FO6N7j8kWgcRfHv0sEJlPv3ZHgFSAdp+Mk
	 l+EwAlI74xEue1zUGd40G6/daIFMv/Wf0/zmTQ+bpfYkFoYl1f08mTVjo46EcLDWLcw1G
	 ccbU5nIAg49K/7kkBGOSgVkZDSX/7P/HXGr0oXGqhnT8v3c3s2pwmqJ7k8GjJek8J0vuh
	 t0b3HUC/MEaFZty7i8/IMP4XbOisRKX6ucYzmcMvWYX7o9kyDWT3uCOg+aVaiy8vK0wOT
	 JG+npxql9QdE1vNBMZ7K5PhaMK2MXvNIfAEUjvkaBBbuSsNwC/xfoKQzjpRggmVh3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="cEs0/PXq";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257FE606A32C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 13:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 257FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=cEs0/PXq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so7838525e9.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 05:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797513215; x=1798118015; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
        b=cEs0/PXqsWemqZjmJvoJwD8Kx/+XUftXgEm/0vTnMOm57v8ZZXTNPz7CRh/vCPLRmz
         msG7ougUk2W7IY6Y87jrN7hpj5xpRoUNWM8kmB/ct6NhlMAdzhd9SX1YZu3UD+h9Zb6Z
         Ms1OMCUdm0RdSvVr45YP6/PAJeMgWwPAdFOmR1h5hVetAlKNKT4uPbYz9+w2C6Jd74EF
         x8IlR3OdPOkRmrxuxjkv1SlcVNUIw50dpB7m2+i/LLlFJLnNgsLdFmkNJ3CApnCWAJ94
         12SCVNrepWJrjZWqcPs8Pn13MzLcGnPO2Lpj8ZvICMp2zB9hPqP0eaHYiUhsrA2Oh7GR
         Hy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513215; x=1798118015;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
        b=Vi+ug3Mv7Ux21Ch9FHSMBWiRZn7TNOybAk6NoJ38pAA02uj/7RBJOQGs1/acqCuCCV
         O3Sm+aJRXH+MEyvXmPFkdWHOR66d60KK/Kyfj/g/jYA12pmORUNyFQ97r1bYuHeXSWIK
         EIz8nscOZ7tQ5RC4gR1NJ2wO2/MDFOlbfHIyGdHVsuUaIo1+dkoe14D9e1jbEPBbssqu
         zsP6w+O7RglGOTIVQBq9UwxHfDKo30FBBWqd+sKLFtFrleopnPbmW+O74tNhE59IsfT+
         5n45WJ4ORYxHFw2L/nW2iwUt5nn7CvtS7KnfahhR3WgpFDhsIjnrfYJCmH6fg0pnRRm3
         c6bA==
X-Forwarded-Encrypted: i=1; AL+hErGSLUmtVP28KreMQ1hH0Zl3C5S8L6l1ckLPzjpRk7LKh1/48VTe8c8+VlAXbj87r+ZZIJe0enCqLxtpjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbaw/xwelnD/MuVcgHkAGZ8W6xBpGzPDRyOjhzN17YBm0IRo6T
	466vDKGT00cVXBPAFECWifbZM1t7ftaVgth4ajeEqBBYj5Mz95DAX8PglHnp0jK7TZ8=
X-Gm-Gg: AZFdTZdt2LDa+iyfNtsqxnaHglsnUai0oC9ZixfUv4l2XLqe4/OrbCmvxJ5Wpjye7EW
	oF18O7guUY9kBh73xBVHo1qb6Ex4Dy6XjGE/XsQZm3simBy5WiX0s+ih5/sj/XycP0Rw9zWQAEL
	rJhHBaRclUB94/Ft7Mvd0A7ei20jeWyGI7WEhW8ygRJLokU3fYLGROrN/VI30Mvi4UR4jbGvpAi
	YhkEgxxKMGgRG9frjP3jyOveEh5Zmgvd+eVxFWfJjtOTRs6ejIGvMZcIe4DbxuWs21Ov0vpQlZ7
	1UdjP3c8jpsfT5IIC/V4eD7jpsIetp3tAfWMZUjXt+GprWaveaV8+KNt+0xSEWJ2uOjDoJ5xavJ
	QH1x5RgiJjVvfltzRBnSNHYFNBsZeK4+/Cab9XGKjewJTbsH04ZHlUdyGNYYvNZv5HLLJSc7oZA
	UrGbs5LeEXHLluKkcd19UOjxUkQ9rU4jIwmMeoAkwzonfETizJGchZBrt797iB5RAziLpQDqCo4
	172lws1RcljLR7dDtbDDO7f9DRl9+tLGa75CkAAsMwODB6+yhvhwt1AY2SCip1enkiVOEt9ItUd
	woUXxQGnx+E/kqDtkXeEkyOBjK1atOdk9uipobufPWSu3g71ZYMYS2l1wi7SPrn+3s4Jnn88SNq
	vXF3MgtT81HK5Ll75iA==
X-Received: by 2002:a05:600c:474a:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd9e0ce4a2mr33690755e9.21.1797513214951;
        Thu, 17 Dec 2026 05:13:34 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm174037515e9.7.2026.12.17.05.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:13:34 -0800 (PST)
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
Date: Thu, 17 Dec 2026 14:13:33 +0100
Message-Id: <DNN196H354X1.QDHRCUUFCCFA@linbit.com>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: shut down remaining device timers on teardown
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: <luob87709@gmail.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
X-Mailer: aerc 0.22.0
References: <20261207073845.508-1-luob87709@gmail.com>
In-Reply-To: <20261207073845.508-1-luob87709@gmail.com>

On Mon Dec 7, 2026 at 8:38 AM CET, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>

[...]

> Fixes: b411b3637fa7 ("The DRBD driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/block/drbd/drbd_main.c |  2 ++
>  drivers/block/drbd/drbd_nl.c   | 10 ++++++++++
>  2 files changed, 12 insertions(+)
>
> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index 111111111111..222222222222 100644

What's going on with this patch? Obviously, it doesn't apply.
Please resend a proper patch, thanks.

> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -2163,6 +2163,8 @@ void drbd_destroy_device(struct kref *kref)
> =20
>  	timer_shutdown_sync(&device->request_timer);
>  	timer_shutdown_sync(&device->start_resync_timer);
> +	timer_shutdown_sync(&device->resync_timer);
> +	timer_shutdown_sync(&device->md_sync_timer);
> =20
>  	/* paranoia asserts */
>  	D_ASSERT(device, device->open_cnt =3D=3D 0);
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index 333333333333..444444444444 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4486,6 +4486,16 @@ static enum drbd_ret_code adm_del_minor(struct drb=
d_device *device)
>  		_drbd_request_state(device, NS(conn, C_WF_REPORT_PARAMS),
>  				    CS_VERBOSE + CS_WAIT_COMPLETE);
> =20
> +		/*
> +		 * Stop all device timers before flushing sender_work so a
> +		 * firing timer (notably resync_timer) cannot queue device
> +		 * work onto connection->sender_work after the flush.
> +		 */
> +		timer_shutdown_sync(&device->request_timer);
> +		timer_shutdown_sync(&device->start_resync_timer);
> +		timer_shutdown_sync(&device->resync_timer);
> +		timer_shutdown_sync(&device->md_sync_timer);
> +
>  		/* If the state engine hasn't stopped the sender thread yet, we
>  		 * need to flush the sender work queue before generating the
>  		 * DESTROY events here. */

