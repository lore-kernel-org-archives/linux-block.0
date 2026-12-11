Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.130.215.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979279;
	b=wHDbA+YKB6rwNF3VPg14woEA1+Z1tA67CmC/3xD7+HhtVx9KRwLgL72qxt5S4g4Oy+1M
	 fgMTGWZy3qi1EnBXQr0MnZwilp2Vv+s3WANu+zRWWym2LaXcZZynXOEW1uWm0hai1VpsA
	 dZYoYqw9k8JE6kx56/ttnG+0xjfSlzyD/Sa+b0zKXyw8zyAgOBectMlw7di0Xb2qQbLJT
	 xGiL5cfVXps6aJ7yRjdZkBVbuRj7xqF/L4Fr9LXZNsrbMpG/Yx5nfLcgM52/mYJube/GY
	 /x0EAI2EhlS3PD1VRPPqnp5UMrjHYhunromVaZpU9LG7GXcR6mvkiJpSBgfrHnmjALA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979279;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rfTgcF3aeRuWdGNJNUw855+ZluJOdvc/37Me5sslXCo=;
	b=AzwK+V9dQWwcNY3yEq9hMRVCAAPuu2Sp5qmuge8qs0FmbCszGL7IO4a2TutikIpd53yr
	 AHiXpKYqWlsent33dsA4Ay7ZxXhSOPlb9chxFoV5tb0DbCFe8vSF2oyiyHEl1WxUWajNH
	 Gx/dxHbEhdvRocDIcK8ZzCfRICpOCe3t5Yu3+oL/ftWpC7ltepWBnGaHJyrfYmqQt/d72
	 QNOAbGnzI06xegf+Y5p6YkhJZlcKVTWOYOu7hE/c5xBN5y/PEdQy+V9/l1g9AcIYRDIYZ
	 vFPBo83s/VKBaXLtxfPq2NZ8iBhuY0UFvkBEWM/RPV9C6hCAiuvP+b5wG0ujMV/QyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenproject.org;
	spf=pass smtp.mailfrom=xenproject.org;
	dkim=pass header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=dRxgaZD1;
	arc=none smtp.remote-ip=104.130.215.37
Received: from mail.xenproject.org (mail.xenproject.org [104.130.215.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666F0606A693
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666F0606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenproject.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenproject.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=dRxgaZD1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date;
	bh=rfTgcF3aeRuWdGNJNUw855+ZluJOdvc/37Me5sslXCo=; b=dRxgaZD1ePQ0q5YWqx/cZsaYdn
	W+Z3fGDO8YlsZSPb5on5l0hZoAHdSy5+U4abFD3fvvMCtwHZp2Yi135h6W1Wwfu3/hqr30xUhUYD8
	jRZ9dY7fRYTmmdXOQ7oJil6aI81lBYBmNNi0unqSJnO2jYXiQQJbmLTjy9B9wy3a9Svw=;
Received: from xenbits.xenproject.org ([104.239.192.120])
	by mail.xenproject.org with esmtp (Exim 4.98.2)
	(envelope-from <roger@xenproject.org>)
	id 1xbwOY-00000007fkp-3mNc;
	Fri, 11 Dec 2026 08:54:26 +0000
Received: from 224.pool85-54-217.dynamic.orange.es ([85.54.217.224] helo=localhost)
	by xenbits.xenproject.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <roger@xenproject.org>)
	id 1xbwOY-00000001r2V-2N36;
	Fri, 11 Dec 2026 08:54:26 +0000
Date: Fri, 11 Dec 2026 09:54:21 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Kosina <jikos@kernel.org>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <axu6PdEqHoXHDX8a@Mac.lan>
References: <179697602708.1478284.7239849330416841768@proton.me>
 <179697602708.1478284.8174483922264450108@proton.me>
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
In-Reply-To: <179697602708.1478284.8174483922264450108@proton.me>

On Fri, Dec 11, 2026 at 08:00:45AM +0000, faycalbaklouti wrote:
> When a frontend publishes an impossible request producer index,
> __do_block_io_op() logs "Frontend provided bogus ring requests ...
> Halting ring processing" and the ring thread then waits on shutdown_wq
> until the backend is disconnected.  The thread called set_freezable(),
> but that wait is not freezable, so the freezer can neither freeze the
> thread nor make it reach try_to_freeze(): suspend of the backend domain
> fails with "Freezing remaining freezable tasks failed ... (1 tasks
> refusing to freeze)" until the frontend reconnects or goes away.
> 
> Wait in a freezable state instead; kthread_stop() still ends the wait.
> 
> Found in an AI-assisted review of the driver. An AI coding assistant
> wrote the patch and this text.
> 
> Fixes: a6e7af1288ee ("xen-blkback: clear PF_NOFREEZE for xen_blkif_schedule()")
> ---
> Not signed off: see the cover letter.

I got no cover letter I'm afraid.  Regardless, I don't think we can
take a patch without a SoB.

Regards, Roger.
