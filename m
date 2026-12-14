Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=e4d8qfBIkw54CO7sQgCQv8v5hKOKKEOgT5FPSMb3Atcol7rFkG9Scej5qKQqEpGGiH+G
	 xViW3QzH6hGm1kbRVjHdDGRjiHyMdMxhdE1GO8VvTrVi+O0RZCKypwyZrnk6IQ/JSoKVO
	 SYRtHIqXH2BwLnePBianLJIkf1wrUNRl++9drHcO4c3EcMCQDUa1Y2WaqIZt/XS6lKq85
	 Pa9sps1XZNtMv76/hZCKeAEGB7ylUcYW+dGT9wdwg0nWxcKh42IwRRVceVbVLDwN17z9Q
	 yo92eINPqmXFhC5xLHpVJnQa2mbfL8oVdeX80E+u+fNnuR4l/gsfkEAKQZQoiznpvPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kGBUCTkxccTXz25xgK8sfoNTV6MzdIH55t19+phh1rY=;
	b=xwlavKp+VmpTDBGKBi9wdaJmVQeEEGyHEXIf++spMxsroLbO/0PJoQEUJ4F36oD01iIi
	 iiZ2q5A04L4OvqeEb8TEbqpM/6lTJiLABAox4vk5BZqaYe/NggHvcaU0/iYHX5Y8h8+Cr
	 RWYuC2Zy6Dzdh7yPd0V3IFHpWJnWARLXBIqtDTltsgLSeCGLxJ7N0zKSqmTF0LMp3Io/w
	 R+W7E1FIApdvrJzZWnQ7nxt28zO4unnPqRDG9z71gkLHZM5H6gNQC10Z0s8IKkEMkfwUJ
	 1WoPg2v5fwyF6pdObcvNyI5mOHG5Dd+TNgkMmw0Zj7Fz9FV/8m6QE9hO0CuVFHr6nIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJ2EwETC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB3E60753C0;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJ2EwETC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042081F01566;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=kGBUCTkxccTXz25xgK8sfoNTV6MzdIH55t19+phh1rY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HJ2EwETCVF/Ie6PdDAOIdkgc/PgXRl785qV+zoQjPS2HiywXzxE5Gyyt3Ehq3ldgW
	 xWJ+6haxnzRXRkofQ5sINs62KSJdhbBmaiLTCLOUkFGCu+uF/Kbj07wsiINyKNTe3y
	 xPj8XWsaVgVfquNnOWRHHFAkE/mJ6NHjWQYE5YWSu+5OnjywWPg11lhL3rM+FLEtiy
	 t80socFFiIjQo8oiqUSuFDZSvZnIVp1Zwghb/SmBFbH1r/UWwuvPwsT8lb6eg1v8JY
	 IsmxDps8PDzc40wPWQZKOdiqQvNbCVjXY0T27zMpjpOqWjv2P0JCNfx1/+ugQIWkCw
	 pFii2wG9mmsDg==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Justin Sanders <justin@coraid.com>, linux-block@vger.kernel.org, Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH] aoe: initialise aoenet before publishing the char device
Message-ID: <20261214-eccentric-nice-okapi-cdfefa@quoll>
References: <20261211145306.1635232-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145306.1635232-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 22:53:05 +0800, Yuanfu Xie wrote:
> aoe_init() registers the /dev/etherd character device with aoechr_init()
> before aoenet_init() initialises the module-static transmit state in
> drivers/block/aoe/aoenet.c (skbtxq, txwq and txlock are file-scope BSS
> objects, only initialised by aoenet_init()).  register_chrdev()
> (aoechr.c:291, inside aoechr_init()) makes major 152 reachable as soon
> as it returns, so for the rest of aoe_init() a root user writing
> /dev/etherd/discover reaches aoechr_write() -> discover() ->
> aoecmd_cfg() -> aoenet_xmit(), which takes the uninitialised txlock
> (spinlock bad magic) and then calls skb_queue_tail() on the all-zero
> skbtxq: __skb_insert() writes prev->next with
> prev == skbtxq.prev == NULL and the kernel oopses with a NULL pointer
> write in skb_queue_tail().
> 
> Trace from a v7.3 KASAN test kernel with an unmodified aoe module; a
> test module held aoe_init() at the end of aoeblk_init(), before
> aoenet_init(), while a shell wrote to /dev/etherd/discover:
> 
>  BUG: KASAN: null-ptr-deref in skb_queue_tail+0x58/0x90
>  Write of size 8 at addr 0000000000000000 by task sh/76
>  CPU: 1 UID: 0 PID: 76 Comm: sh Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   skb_queue_tail+0x58/0x90
>   aoenet_xmit+0xad/0x100 [aoe]
>   aoecmd_cfg+0x323/0x420 [aoe]
>   aoechr_write+0x9d/0xd0 [aoe]
>   vfs_write+0x1b1/0x7d0
>   ksys_write+0xc9/0x160
>   do_syscall_64+0x116/0x5f0
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  Oops: Oops: 0002 [#1] SMP KASAN NOPTI
> 
> Move aoenet_init() ahead of aoechr_init() and reorder the failure-path
> labels to unwind in the new order; aoe_exit() already tears aoenet down
> first, so it needs no change.
> 
> Fixes: eb086ec59667 ("aoe: use a kernel thread for transmissions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/block/aoe/aoemain.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> aoe module built from the unmodified v7.3 source: with a test module
> holding aoe_init() for 3 s at the end of aoeblk_init(), before
> aoenet_init(), a root shell writing to /dev/etherd/discover produced
> the report above in 3/3 runs; with this patch applied the same test
> gave no report in 1/1 run and the module initialised normally.
> checkpatch --strict is clean.  The aoe_init() order is unchanged on the
> torvalds tree as of 2026-12-10 (aoemain.c checked directly), where the
> patch applies.  Call-trace frames above the faulting function and the
> user-register lines are trimmed from the trace.
> 
> A reproducer is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




