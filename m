Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091459;
	b=lxMwTvFKhU0tAAf3V+04+73OvCiS6DKeUnUIFtvnjkw3gcopuz+b00P92+vg3CJThBx3
	 z/LVh5XuZ/PnJ+Bvln9UXLW/Gl2T+YTLHgSLR0c9pZSt5F6LzBuAZoGsEY/nL8ZtQs66k
	 B1Xuw3AANBDMbXJa+UTN+e+JT0VFhKuTFzyp3SLNFEEop1Ii58i66hqyQhpIIsbUQPP4k
	 aR1ctt223wEbgwQdJRRPo8qNIhTMwkx4hIuP01EHMEAMNWHVcxK7GnTI59jlHO7NNSffC
	 1LF9Y/WIWzhszWS4r4A4ttLuxWbpTgBZI4vnj5cZFDlkhUyYDN7qd9EjhH+0BPQzAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091459;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ET00IhQp6QfakpSL42dbeEWCemC7eb02PXn5oRrYFoo=;
	b=E+1REiCTAUc+cnQPAz7tVb3RjKhsFepbNqJnjgR/O0r/SY1NeC4qZtG5NphqfRvq1yWR
	 VTQ3DEmcO5+uFwzO8YEogPtmZWGLULSjgSlkqCdOSlFnPAYv5B0osp9XgRN9iKDMqELBf
	 qEjSnwr+ianzdcmU/k54E3sbeqQZetoCdHMiDcGRSFRP6Bf/c8TVdhlVe9FzA7mWljMAg
	 2ykKUDcdxBBJzTeE98c1YubXFUEXEYblpM7J1CePYK+yNAUf+YtajfHTNjrD356Dz3keg
	 GB1hiJQXiqPfuWQgTWT5umiEIJ54liqCXOmHJx9nAatVLgtczx94BwVfPMrdY7FwLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=EqpmgqCk;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=lWY4tPqK;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2D6606A31A
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 02:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=EqpmgqCk;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=lWY4tPqK
DKIM-Signature: a=rsa-sha256; b=EqpmgqCkMwyn1zW9/5aNq3V+LdloBrqAuJx8kKEdzht8N3WLV5E9RwCuF5W3PChmk0JR9p4UZO8zDsyA/cvjHxwCx1jbEiDO+DJY64us29FbevjHaV+K5PwZBWXF1I2isKC6AOiovBNsgNCRXVikY5EQhiR2NiCpsZcz2EO63mB5oe0UqDSVZKtcJz1vhys5Z49H3EZSoIwBeYunARu1AvjA+HPP0NX/Tsq/z172BYUwjcprsejHbpNa8Jy1jlSz2kb99BWU3ukP8NNtpl+p9l3BYBOx8L4DXcZzquDZI+gtT/6SkeML0uZFS1CEMpNcYZL8CoMi1lmk2KVfq/ofpQ==; s=purelymail3; d=atomlin.com; v=1; bh=LWD8y2RkWnuubZZobwlINvABpshPDOMbafly6OtXl5s=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=lWY4tPqKWJLFSNhzo8M1RKXB1nXH6hb17dENEfc+6d+9k5v71TnOGPtOp7gRVjdXOn5pqUIrvUggQQnS/DXY2mVJU8RQmRgLGpJyxnEVIK7E/xRCignauUxYHgGCRbuJ6HoPrvO3CctkypsKhqxSz0U+LmWRl21xB8nvibvnPQ9aC3wEJikCGazI13GnGRr5Fvca/KrHH2dqD/gPPdUwjpNS/TNuQN1t8vZ18F89TZMxrSlof2ATjTJ5oPncAYfM1sinw50bADtXF9PoEE3WCsrusvxz0r3RABjPl+oFs+lD2xeK06MjJg8KCt3c7Oy0mK7/VNk4AII8qtCV9443Dw==; s=purelymail3; d=purelymail.com; v=1; bh=LWD8y2RkWnuubZZobwlINvABpshPDOMbafly6OtXl5s=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-block@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -453422895;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 01 Dec 2026 02:17:08 +0000 (UTC)
Date: Mon, 30 Nov 2026 21:17:07 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>, Ming Lei <ming.lei@redhat.com>, 
	Surabhi Gogte <sgogte@purestorage.com>, Hannes Reinecke <hare@kernel.org>, 
	Nilay Shroff <nilay@linux.ibm.com>, Frederic Weisbecker <frederic@kernel.org>, 
	Maurizio Lombardi <mlombard@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	linux-block@vger.kernel.org, linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
Message-ID: <4obmsm5k2xd6sa2el5fkr5y67j4txi2wevcmwq3rb5uih6a2bl@a4i5bekpqrv5>
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <179607500864.43895.235459508957592030.b4-ty@b4>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179607500864.43895.235459508957592030.b4-ty@b4>

On Mon, Nov 30, 2026 at 02:43:28PM -0700, Jens Axboe wrote:
> 
> On Tue, 03 Nov 2026 15:57:22 +0100, Daniel Wagner wrote:
> > blk_mq_alloc_request_hctx uses the first online CPU in hctx->cpumask to
> > select the software context for a request.
> > 
> > Since commit a46c27026da1 ("blk-mq: don't schedule block kworker on
> > isolated CPUs"), hctx->cpumask excludes isolated CPUs. If a hardware
> > context is mapped only to isolated CPUs, the mask is empty and
> > blk_mq_alloc_request_hctx fails with -EXDEV.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/1] blk-mq: use a housekeeping CPU for passthrough requests on isolated hctxs
>       commit: 38f76ad44f86d3d70262ebb2777eac459808638b

Thank you Jens!

Kind regards,
-- 
Aaron Tomlin
