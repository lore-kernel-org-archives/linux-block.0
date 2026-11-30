Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.116.240.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070011;
	b=AGgsm92jSx9yIvMV6gdoBUF2xsiaqFlgZP6A63LK8setUSvL7a+6CmM8CQ20oWZLOPNl
	 wzrwFTjGFB6bdIF6MZXB0HmzVbeDLyfzisdqy0tYtFmcuKtoRSzxGxQistcm5vp5nZYHI
	 jpdB8jJhmf/fQH6U3ZRaLP4PwmmaQ8IMrKNF2hzPmtnPYPI08JpGTmkRnwrVqXRX1nO6+
	 jIJvgts+5xIJPjT88DOOlKdnXlzf+1NzCd0gt22YOVB26oAXyG6toixRzeiLgUTZ8l+hg
	 TRUFUW+iJhdsmSqf4H1PmzGupLiO8JXRpm62OjZ2o2nUWOXog7gxlO3SEDeDaxiSx8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070011;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=zIV25w+w90+GCaPlEPWU0luxAg6FSrk7JrogvL28Amw=;
	b=O8502UPldec6EMHZSHiEkxvTHKM9Ll+zbezi+bMKVa/5Ub8VLH+cH47+zcQbWna4OwOs
	 PzlJaGVhHcrFp8cbCZm9KRqLmJdW/YNbf08gFwgaiMvRa6aGwsaddafy9DKjo1cICJ27a
	 14hInQiC3w/l2snf15VL3G9ruNPE5HZDfVWxlW0cK5lZBAVlOBXwikMQZGpZj5dUO7Rrj
	 RRx1bdJbYa5hW4hpnIPPDpKLvhMrs+Q10Aohs1mroIhf5PSI1UIkQZ8CJoXZ6P0ZUTNrK
	 D9SCyBiRdGDINDatkjcgUQ+tGWeCMYs/22CVtPbqYdkaD58IzC3oCYysCPCVgXnTWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arkamax.eu;
	spf=pass smtp.mailfrom=arkamax.eu;
	dkim=pass header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=LULUzh7T;
	arc=none smtp.remote-ip=128.116.240.228
Received: from arkamax.eu (128-116-240-228.dyn.eolo.it [128.116.240.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA8D606A31A;
	Mon, 30 Nov 2026 20:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arkamax.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arkamax.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=LULUzh7T
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=zIV25w+w90+GCa
	PlEPWU0luxAg6FSrk7JrogvL28Amw=; h=in-reply-to:references:to:from:
	subject:cc:date; d=arkamax.eu; b=LULUzh7Tptq1SVE2Z1qXc9QyUVHt4ULrlEQiI
	y318WvoeiYR6kzltczEDCHrSMeEpHxj3D5gKDmgzY3kT/zFjvw3i5bVBU/XAD2w0mHKToe
	+j10XVfhfzNjDRDw5MKxzdvqbmtzLlkaveYMeA8MBDqfacCm+EeaZj/d2m7g5nknd+/gyC
	cW303MVpfpcrEVnyrr8VKWxqIDtO1q+OZzbLaf7InJwnjRfm8XS03VBFP4z3E5WfTyoEAi
	GXzuRs3X376P6BywawPo0qt/WRy61SVfKpl/el3IJgBcEMTM6uSVH0CO7BExdSi8FdgtPX
	8A0LfodooyobcefhwtpfVcpeg==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 283373f1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 30 Nov 2026 21:20:01 +0100 (CET)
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
Date: Mon, 30 Nov 2026 21:20:00 +0100
Message-Id: <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu>
Cc: "Ming Lei" <ming.lei@redhat.com>, "Surabhi Gogte"
 <sgogte@purestorage.com>, "Hannes Reinecke" <hare@kernel.org>, "Nilay
 Shroff" <nilay@linux.ibm.com>, "Frederic Weisbecker" <frederic@kernel.org>,
 "Aaron Tomlin" <atomlin@atomlin.com>, "Maurizio Lombardi"
 <mlombard@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>,
 <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
To: "Maurizio Lombardi" <mlombard@arkamax.eu>, "Daniel Wagner"
 <dwagner@suse.de>, "Keith Busch" <kbusch@kernel.org>, "Jens Axboe"
 <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg"
 <sagi@grimberg.me>
X-Mailer: aerc 0.22.0
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <a979c78b-40f9-4777-b76f-fb257120a93c@flourine.local>
 <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>
In-Reply-To: <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>

On Fri Nov 20, 2026 at 11:38 AM CET, Maurizio Lombardi wrote:
> On Thu Nov 12, 2026 at 10:09 AM CET, Daniel Wagner wrote:
>>
>> Keith, Jens: any chance to get this one picked up?
>
> Hello, gentle ping: any reason why this has not been picked up yet?

Keith? Could you pick up this patch please?

Maurizio
