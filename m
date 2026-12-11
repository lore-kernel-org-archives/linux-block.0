Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006084;
	b=Uda0TtX6O2LvzEXUHQ9Q1VzMJd8WbhQzxD5Iq5GSbGF3Ip1D4P/TwL55NCUHN9hz4bxj
	 jrMFcAEaD7/6DTThkBC9ysU1tNspgy49sHBMCEIm8F2rqbdEbT+qCXcn8RRL8e6FPg8+Y
	 pZGzSPu29XSMAW/esiM51RLQXjqPcdQe+1aldPEHGBgyWaA/HZpC2zGXuJ8V2c27ZWzoX
	 /759CIWyrD1rPxO3qj+Hrjh3EY4So7ReFmuFTpJbbAipAnXGLOXutl2cXnJ8Kuz9mhQ19
	 74LW+VtzM2Mn5bLwmOxrdVde/FaXEVVHoCivuR5LJfIq1NcQI7NDfe28KMOvjdh/EHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
	b=A4fglpcgwa1gT8ga4i0RbA69vdUvkiPGjps5ZpON4yWuCggxFtmqbiVsNYyE1dbreZVt
	 mJVXTX3hr+jGiqsJ3gDgSp+w2T8SLgsYVcjCOx5CiYBzuOF7l3/UhVpcOtiFkmnl+p5yV
	 +vPp8B1VFQH6+ma27AczZ8xTK5Kq6YhuciSD9W5oiy9CLtMlp5Gm2kfir8sM7NJx685fr
	 NVJQGBm3h+Jilmjd/wNqP/q3B2Lrw9FMIge1B/fmtav7E8MmfT6n+RjgXAneophXfxD75
	 +rQh+OEDIpcQ+nyvMYkIktCATXQ2yUWFSBexgGAvhEart1AbPDOvYG1b8d3zcJwqO5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i66dpwTl;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80A2606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 16:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i66dpwTl
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso638422a91.2
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006083; x=1797610883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
        b=i66dpwTl6ClEfd1IiY6bYgNDp45T4Ud85jBx0Qe8551YRXyegb0KVyM2h3xm2DfIja
         A7RhmY/ZyDa3qWeUnNiMmrR5ynFhJYMamVcsr76Sho3QMwlaI1OF8DxPwFkakFoJViSJ
         G352a55rIK3RP/jNNikhTOg4rs7KhQO21X4nclML/cTazSH829PLowOoypwHjN7FoeJq
         18te2TDKDq3v++hG85WS10OvFaDuZjxdQjVjAvb4SgAV2C/gXkVJcVkH+l3Vn63IiYKE
         fWH78q0ebnbQ2LFVT1V4WR/aQgx7oiIRVz/lUTI0FzFIUU1vjgod+LJnwToxNiT322Ov
         2hEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006083; x=1797610883;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
        b=liWeCmvBH5dCxWSpTAkrN9c+WeZaMNqIAg9lfcErxkwOW5kKjCGAEA1+a3viUX9uKR
         Ouz8a11PmMhp82KBnjr4JafbD8puJ3CiqajjfQ5+0kXYkdwSFV8nEJZO4Ci9QN1iw+dq
         zd8og3b+pXHPJCS8iQsko3wGm/GzF/WGRz0XiJGssbdbKyaaJPsm3+bAdAbLxma3HsKK
         wm/3t77OvppfnF/0WPMYsyjMl6W4/+Vwvz8ag6ifPVEcZDB5xqnGbpxQyt+aTib3qNIF
         N7EIjMjBCYCR1C7qDRYrt4MVOx03UCzLxUV9MO+sZTi5EQBKzer3fe53JxGkAqUDl+ck
         W/tQ==
X-Forwarded-Encrypted: i=1; AL+hErGGF9e+aG8Uu6nRxKvxS3WGOaMBkMvY2vtFdc1KmbfK/wAZEyRbH/T6e0CzR1nhsynPKWGGobjgnF924A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLl6cuj/Mnfc1hnmnj0Inh8OXWFYGVUyYl+gmZEzO7ug68q+H0
	h37+uuXUN79UBlBmFzl7AX+d8xG05j6O+4KLDAh6BK1Uz8jYaohuCBmWsu9f5JVW5O8=
X-Gm-Gg: AZFdTZemClhxvASD0ieS/rbe9qnr/RMWtknGuaaeNt/IBwobfBp0nZmOXCZzFGAggtz
	fhW8mlGHLm8HyL7l4g7rSofW75T/ZTqT+598rv2HZt60++nk8Or2Kb48BD6BKEBqQWksCazJhVO
	MunkZo4lK1iBkc6qzzEP/hFQgr9bFvrjjoh2cydT1c2MYZ+Bcu5B1DGgze3XAPxldqTZiA/bKv0
	yF+JUNZbUWXrxr9glEKi6FIXpleRpKy/GodluhZZOjf33PtTBTs79fBznZLYlh0PV1b3TqGVG9f
	AoJ9NbDO49fak1YhjPY3DXJm2wWHu+XYi4sQjPcPDaTblTUgQH+NdG3oCw/SJoTIfYR27WlEQwc
	RWY0KdQVUVM6KHTH26J5F4caOvGsBqHpLNBEewV3PC8kOfpFJAVEx90LbV39VkcZd6W8vHr2gbX
	w4EETElZ0gFjDFYjf8s8wEqiSF9oSWxd87vSAce6lyi8bbbq2araKV+NL3LCpWpf6aIfYrHcILg
	ibpsFQmTLFABE7M3AqTt8fKuOz+1VcLuJ+qou2HtPI7lGjAXOmrwiGd0m8k+cz8l67fKIQU5Hux
	fqPA1qB8GaVJ6RLQcJFCaVcrmOXC78yrDxRxWFmGOrcwm0ca1tkH4uWp7P3L9Ew1tWhWWBDqbRX
	YputdVvt+vgZLBgFbJ3wUkO4e+HCLwe4EYm+eG1WaaiO7e74k
X-Received: by 2002:a17:90b:3c41:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ba82bfc0mr2251787a91.64.1797006082957;
        Fri, 11 Dec 2026 08:21:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72fe9sm1861791a12.13.2026.12.11.08.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:21:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>
Cc: Tejun Heo <tj@kernel.org>, linux-block@vger.kernel.org, 
 cgroups@vger.kernel.org, nbd@other.debian.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210-maintainers-address-v1-1-61449d9ed66e@bacik.io>
References: <20261210-maintainers-address-v1-1-61449d9ed66e@bacik.io>
Subject: Re: [PATCH] MAINTAINERS: update my email address
Message-Id: <179700608205.170956.13909186299204747323.b4-ty@b4>
Date: Fri, 11 Dec 2026 09:21:22 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 11:19:33 -0500, Josef Bacik wrote:
> I use josef@bacik.io for upstream work now.  Change the entries for NBD and
> the block I/O controller, and map my old addresses to it.

Applied, thanks!

[1/1] MAINTAINERS: update my email address
      commit: 945b30814fc95f5c30ab4d3527dc9892f7392f5d

Best regards,
-- 
Jens Axboe



