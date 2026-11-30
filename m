Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074759;
	b=DiZNI5MsRTDxENmQuANXm/oj26r5rloRWHsg2ZvboRJe7SZJwwOdw6gOsyEsMMp7y9Ly
	 XwWa2Xcm8eBefImIcLzxtb3ytiFEnxG13kSqtptAtGa7QLG+0ZdGgGTT/1EzgrOaEcsSP
	 d3nFZi0qFJLLjZOOsnfaI8qRhln7qlg7xfeZQUuARh/V4EGdQyR8omwX1nS51ssstO7bZ
	 OmBc101GwFcWX9AOkrxU8eVSCHpp9NROP24XLUVCS6ik00v0tgMoFgiF281k1Hut20eTg
	 7TuTACVezPeClr3Wtt11J9anlTkbfEOZtbuslQQWaI/0PaWsqwHJ4C4UaFbkr0Rja6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6/EGCoef1svZZ3njPLFKo+XxiOgFursTP7RhLiP7ZVo=;
	b=aX1JI6xyotna1Y73+U7cM12X2xf8hN6NszGv34ZQYh59AjTkWIx3SjCKVnpqfDbz3el1
	 PyNWyZYK+xbYXARhdBA870Nuhn69ZmIWepjgiQQ/o6u8UADWg0StuPderq9FNHz7AykwQ
	 UJ55gtpleuoYLCPo6F+UJeEvA2jlMoExi/PAcknN9G/v8Dxg08jIew+4PcM1eVV9Grw+N
	 QNv+p5PUQ014VyQVcr/ROtp/6bZR9PIu9LuW2qv7gS+oIVcvUDyu7f1tVW+3tTKGCGhkh
	 BYOXFHZqgq0KDmRC7jIj2b7fxH40HT04CifjpD6pmeFqUZlCwNJtraZ67VZrNIGPXZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B2jIgBg/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5735606A31A;
	Mon, 30 Nov 2026 21:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2jIgBg/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9254D1F00896;
	Mon, 30 Nov 2026 21:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074759;
	bh=6/EGCoef1svZZ3njPLFKo+XxiOgFursTP7RhLiP7ZVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B2jIgBg/GhIDJxVGMLustWD1UGlL+T9pP+wr26QlAZ5ipYD34xx430UT+STUbgcAX
	 tpXRFoibl2E36/4uAc+PM8w84T0cs3Kryx2mWKpaq8yneEJcRUNUqv0j0JshpL88Xd
	 ZRlk2Zz+vifPfsd4ftBRX/9wsTi500howXeS6ZFhWLwjstugDApk/sMiB7bDsnH8wO
	 JNVdLkj6NpPiLUAhrIx1xaAudbv2n4Mz+mbcHw0sTzxt+HbklVkzY8ilrV6Kn20dy4
	 Z5auW5UJqu4Fn4zRpM5vZj6ZWFyDNh4HaXBM2C7kqQhZS1IJCxuw5b6uKk5/9zlGPV
	 GBNl6jn7V2AOQ==
Date: Mon, 30 Nov 2026 14:39:17 -0700
From: Keith Busch <kbusch@kernel.org>
To: Maurizio Lombardi <mlombard@arkamax.eu>
Cc: Daniel Wagner <dwagner@suse.de>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Ming Lei <ming.lei@redhat.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Hannes Reinecke <hare@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
Message-ID: <aw3tBbU0s7e65Jpr@kbusch-mbp>
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <a979c78b-40f9-4777-b76f-fb257120a93c@flourine.local>
 <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>
 <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu>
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
In-Reply-To: <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu>

On Mon, Nov 30, 2026 at 09:20:00PM +0100, Maurizio Lombardi wrote:
> On Fri Nov 20, 2026 at 11:38 AM CET, Maurizio Lombardi wrote:
> > On Thu Nov 12, 2026 at 10:09 AM CET, Daniel Wagner wrote:
> >>
> >> Keith, Jens: any chance to get this one picked up?
> >
> > Hello, gentle ping: any reason why this has not been picked up yet?
> 
> Keith? Could you pick up this patch please?

This is a block patch, so that's Jens' territory.
