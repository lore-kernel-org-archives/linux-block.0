Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101819;
	b=EWGIcfYh37XdnK/j2mhL4P83nymmlh0ZAS/6M3m/JaolzG9spAb1FzEOFdf+Ss3PT870
	 49H9+v+F/tFY0TdBudoymNDtNQ18aywKgTAPy2npXhrCOjt4Bkom4AVIhxUGFWeaU4vcz
	 SEhbaFnHhRU0nSLDi/P9Dnj+++QAxxLNN1yhJ/7oQPpRkAN+n9EtksXHumXM6Qyp/VsvA
	 uerCfGq9/yVYBaHLHLuwdZf22zAdIK85JksAJM/SlnWCmD9XXbVYMrCNpFAeQTJ/qVPd4
	 IhYNlIvgriv3SkI1TFRa4k13NGtf+0pZYqsf54lz6xCIz2aM23byQJEYueC5EkWT1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l98HMGe11bKShLDWSAabD8uZx72+5Y51Op4R5+71gWc=;
	b=IM+7+pkSTq2NnRvBs7mwu6uy6E8pQerZB02rbIWQASvDuc/2VYVVLjEPVY8PPyJbYOu7
	 q2nQoKZmNZZgYDWmnSNScK7NgKpRSBY2/XWpZKAWLpBiqo8oKzZF/+sOf8Xycg3wFaNgy
	 Exs/hIkXD2BlThX3xs4CQIubsN5WiwKQHqnC6RhbZpd7ykltASmYMYa0UVPz66OxzWH6K
	 Gv7htkBcbN3h1+txnAlo/ZzsFtwoj2g8qLn5yQYaD0TjrrnZP6tcycwCG71GlR8ylf28y
	 R+HkxiCruAXFH2gt+vCnRJkFMiDwyQg5xT+E9tiupMVlXuLnDHi/Vw4A4B6i19oPr9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9CUGSgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11892606A335
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 18:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9CUGSgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CAC41F01564;
	Sat, 12 Dec 2026 18:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101818;
	bh=l98HMGe11bKShLDWSAabD8uZx72+5Y51Op4R5+71gWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H9CUGSggAzsm02GFIBNOWU6eQvniJNfQJyioSrMev877HEwFKnf7edrgRNH5Fl7Cs
	 maWIMBGd3IpgWNgFQjaxkMEhx+qauWD6ZFyL4Ov1pAmISDTFqCsDsVH1YGI3V4zcGl
	 kWtS9a/XXnDasslKgmGXLKi0XUsxZOvC1i43H54ky92YDVwn3RK0IA+vD4oo0+o8k/
	 U0wdQfDv4N9swFY+3GsT5bDQrlEZlBuKFnJ22rL2lN4mV7ll2troFlDFU8fzuRTHGa
	 i/V+pflSQwdBHtRxmj7aQo7Jp5Ac84kJd0mcDeTQZ0wd9USfa/KN0zn3CHC+f5aUVN
	 31nYcqlY4hBKg==
Date: Sat, 12 Dec 2026 11:56:57 -0700
From: Keith Busch <kbusch@kernel.org>
To: Julien <nospam.kernel@gribouille.eu>
Cc: linux-nvme@lists.infradead.org, linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Subject: Re: [BUG] nvme-pci: invalid CQEs (genctr mismatch) and ext4
 corruption, then panic in blk_mq_complete_request_remote (WD SN7100,
 7.4-rc4)
Message-ID: <ax2Y-elpCPhlgq94@kbusch-mbp>
References: <179700979056.283835.5358367543506082107@gribouille.eu>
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
In-Reply-To: <179700979056.283835.5358367543506082107@gribouille.eu>

On Fri, Dec 11, 2026 at 06:30:44PM +0100, Julien wrote:
> A laptop running a v7.4-rc4 based Debian kernel logged a burst of invalid
> NVMe completions on two I/O queues, then ext4 metadata errors on the same
> drive, and panicked about 4 seconds later in the NVMe completion
> interrupt. This has happened once and I cannot reproduce it on demand.
> It has not been tested on a vanilla kernel or on v7.4-rc5/rc6.
> 
> Kernel:   Debian 7.4~rc4-1~exp1 (v7.4-rc4 based), PREEMPT(lazy)
>           Taint W only, from an unrelated amdgpu DC warning
>           (dc_dmub_srv.c:1755) about 28 hours earlier.
>           Command line includes amd_iommu=off. I/O scheduler: none.

Either:

 a. The device is buggy and wrote junk into the completion queue
 b. Some buggy software with system wide memory access scribbled on that
    completion queue (seems unlikely as that's a hell of a coincidence)
 c. Some other buggy device in your system DMA'd garbage into the
    completion queue

I think "a" is most likely. We generally can't do much about that unless
we know about some vendor quirk that can let the OS fence off some
behavior that triggers some errata. Firmware fixes are usually your best
option there, so check if there are updates available for your hardware.

Does your laptop actually have an iommu? You have the iommu option
turned off, so if you do have one, turn it on by removing your "off"
option and not passthrough (iommu.passthrough=0), and see if it goes
away. That would help rule out "c". But if you can't readily reproduce,
it may be hard to tell.

> My reading is that the drive (or something on the completion path)
> posted completions for command IDs that were not outstanding, the 4-bit
> genctr check rejected most of them, and the two that happened to match
> an idle request caused the WARN and the oops. The patch "nvme: reject
> completions for requests that are not in flight" (Chao Shi, linux-nvme,
> 22 May 2026), found with an emulated device, appears to cover the
> panic part; I could not find a later revision or a merge.

As for the "not in flight" patch: it was rejected. The driver can't tell
a bogus completion from a real one, and your log shows why that matters:
the ext4 corruption came before the crash, so junk completions were
already being accepted as successes. Crashing is better than data
corruption.
