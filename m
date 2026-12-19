Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687454;
	b=Oug4dYGY6UVQzboKLwKWst+Y40hsO2nPgmdvpwyyyhKT8nIlr9VqJXzbMArzHc+e4YrA
	 P4R2nOD2IG0moFbx86/FuWvYkfWIvH0kpbbziAxh4NBSvfING7/AN5XIaivptY1mCMrhP
	 s7hvhILb+zb1R0NNxNwgKa9HInp7OLeojyd6ZOsPWHolbbzgV+3vUMi2bZq/FOkibmDse
	 d+0IGHTFsjTlStZBEl8kAwJHNzIEwKMclDSuf2F0d8gq0RipcQA6P4KEbHAH9OjT+a2g9
	 MpmorSFsqVI6SNNyCzEKV7/iPjjZDSRZHKOmkt15N1IfqVW2570aDcZlqZ5JrxRts0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687454;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R7OBB5J3R8Cbj15+QNn48/4Q0WUiVoNPU0Yeo1+KBMM=;
	b=bg7zKiIoS81K/ueomLsgl4sFp4AT+MvAE8cvvxdGDB1COpXgLkO87UxJ8LhUof+vJ8FX
	 7TzaIdS5hW3SLaPZ5EjMB6DoWdTgFl7Dtvzr8eYcbKTTXj5kFUgnAH1zrOok476S0NXYh
	 VAZn5YA6+Z6e9An7UvmSGZ7YPhzWx6Wg++kURKHoxXOdpPl4Bu6ozXnJPUcK/ijmTC3gH
	 PspGJ7N+Rn98CGpkhEmrLYCQvIEP428y2wF1hfzAbmhxvP3nvtuU22Diib+86BOn3UVNb
	 fddrxRnz73od6IeR5FsOJ0eOfX+SgTRlMVQQ2TXJ2plu0/TxxLh0EyXFpzUFXfXoGvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oqntyDuG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC122606A32F;
	Sat, 19 Dec 2026 13:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oqntyDuG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F531F000DB;
	Sat, 19 Dec 2026 13:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797687454;
	bh=R7OBB5J3R8Cbj15+QNn48/4Q0WUiVoNPU0Yeo1+KBMM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oqntyDuGaXQPQ7teCNfEprhuSodzCP4uKJWToTB8XOto0oKVUcDa1VEOeopKPzx1c
	 +ncCiG6kM6p94tVwEU92XZgyCebgPp9dQkuV8esFqDG+yt7Tau0tv8PRZyk0BlbQWy
	 QO+rDZgajtF/sCQIokGtMCvIEf5/PamYZhbcos+4=
Date: Sat, 19 Dec 2026 14:30:53 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: l1za0.sec@gmail.com
Cc: axboe@kernel.dk, cachen@purestorage.com, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
Message-ID: <2026121928-frying-sway-3d84@gregkh>
References: <20261219132150.2175111-1-l1za0.sec@gmail.com>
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
In-Reply-To: <20261219132150.2175111-1-l1za0.sec@gmail.com>

On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> The integrity scatterlist mapper traverses all bios in the request.
> Counting only the first bio underestimates the required entries and can
> trigger the segment-count assertion. Sum each bio against the lower
> queue limits and check the full count before storing it.
> 
> This issue was identified by a tool developed by our research group,
> which combines static analysis with LLM-based analysis to identify
> potential bugs in the Linux kernel.
> 
> The issue was identified through analysis only and has not been
> triggered or reproduced at runtime. The described failure scenario
> and impact are theoretical; we have no observed runtime symptoms or
> corresponding kernel logs to report.

You have done this for a LOT of patches right now.  Please slow down,
reproduce the issue with a real test, and then consider sending the
patch.  Otherwise maintainers are just going to delete all of these as
you are are just throwing them at us with no feedback at all.

sorry,

greg k-h
