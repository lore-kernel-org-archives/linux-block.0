Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131786;
	b=Wh0+p0xA89GvN8mmusxMIen2W3vbU5I/TTMnsEiGK4cOUK3dxAXbHDdqpOAGr/w6XLhq
	 izC25B/4cC0c0by7tuav0MbqO0sG+C7RM6aJXyi+83fnRcayeYbJrmEJ95D1WhuVTtFSE
	 Tjuk6Fdy4pgYpCq1SGHDornDcCw2r/LAEKYAzsPMkStoIvvPFKpIhercjYINjtvChIL99
	 KAamRiTIoAQxIfG6NWA7aQfXSQKsWeUfAatW5MWgdQduZoFCPtlmn8nxjVutKX6ioYEIt
	 lnh2gMsVK+4jVAnClcPlfZiQRTbaZ/4lBlF+OVg7SiyXqqKL5hLO5LpB3DvFxpzSmkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131786;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/DUyw9XtdzOby+eKViv9EEETpwbks0Z7yP2IuPAdQVE=;
	b=KO5fnXLNUHFFvCMqmZ0PngxrtaT89FPK2pwdSrND2FUZcFmVAFHaey6iZBW0l1GK7AdM
	 UAq1yLzH0EkX4XH2mLFU0FLBY7cPLtHjLtqlP3TNo6WGGDv/KZGGxB1MohPJDMQxIkRu7
	 EbNUiEu7CMyKIQ+ezijqEEh1cenirRDZzbNNSuHrqXYbdgjMzdljELWi8vJIkkY0h5sm+
	 Wt4UsDEhf1E6Wsm9g7t5kAbrkgTW8l4+31PVsAhmXHrH99OMPqbRQx4TFbNmM3pMqK1Ap
	 flUWZi+AX7ivHjP4WuYYEvbvpyRfCLaa7uJGt0K7HtcPkfA643ELWVkvOxKJpXbkzIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIUA+Gly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DA9606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 17:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIUA+Gly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3377F1F000D9;
	Thu, 24 Dec 2026 17:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131786;
	bh=/DUyw9XtdzOby+eKViv9EEETpwbks0Z7yP2IuPAdQVE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RIUA+Glyd4ey7WglVsZo2lk9WspXvs97PmJdjw9pV6hM1zodJdXV+5ltuZgjNagiV
	 B0LMKOsMenvzS+TutEww40frbwNOdzv7M8/PKi/Q3I5qwYiZD3qQOK1ixD8Aggmrf0
	 mgv8TqUuxTothTLaeRpup2dOLNlawl2J1uRhQCPNOdG9qehUDQ7g+ax8wcvZsak141
	 BJEWVId2vhD49yoKhBfn3M8Y+k5vHd/DeqU0UNzDIDUeZYjY+6JTiwSodqOwEVevpf
	 tg+0k8T4HSycXGxcjxuYt/+WY/9MHVxLo5pnItWUfHK0zE1n3KJcEiFIJh26SIE5tO
	 A1K1YZ0RQcZsw==
Date: Thu, 24 Dec 2026 10:03:04 -0700
From: Keith Busch <kbusch@kernel.org>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: Keith Busch <kbusch@meta.com>, linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme: test passthrough metadata with mixed memory data
 vectors
Message-ID: <ay1QSP_1bkpK3gWt@kbusch-mbp>
References: <20261215171524.2631442-1-kbusch@meta.com>
 <ayo3OnRMVCiSXcvJ@shinmob>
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
In-Reply-To: <ayo3OnRMVCiSXcvJ@shinmob>

On Tue, Dec 22, 2026 at 06:00:38PM +0900, Shin'ichiro Kawasaki wrote:
> Thanks for the patch. I ran the new test case on v7.4 kernel, and confirmed the
> null-ptr-deref was recreated. I also applied the kernel fix patch above, and
> confirmed the null-ptr-deref goes away. Good.
> 
> I made two comments in line below. Other than that, the patch looks good to me.

Thanks! Your updates look good to me.

On the kernel side, I'm going to send out a series just to address fixes
for stable separate from the rest of the feature in that set. I'm not
sure where we're going with it though; I think my proposal handles the
situation, but Christoph suggested we may want to prevent the user from
submitting such a request in the first place.

In the meantime, running this test on a capable device will reliably
crash your host, so it's a good one to run only on test machines where
that's okay.
