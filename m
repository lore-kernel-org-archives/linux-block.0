Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918400;
	b=IY1NZygOydbEdSX56KoPAsiPvZcxlr340JDemUTEOVP+SKv8P9w9zp6MOtKES4Mvx5UD
	 qZBYk91Wgwmbv+OJIlyMD572yzgHmRtsW5ZJ8lDeHPqBNKae2ng7ukhcwWm0dD11/BnQ/
	 xd0HPVyDQIWugF+SVVyt9fKjL1srBPhdA1u6R/J99v9uMmmSUvGqldj4/UKHoJz9in80n
	 POwixSAS9ZlzXmRep5OqBAXSczzBGE2e5wM0SwG6r+4y796fSw/0FpyuHf6O2AgjdDl26
	 VwpRa1sCy2W4pyrUMLCwMPD/Ck6ALq6me7fp/L4thdjk6m1XkAwEL/b+y2eaAN2f+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918400;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sgrDq6nq6e/5d1IJkiZ9H4Zt6Nr6aoJSATn2tzqtLe8=;
	b=WMDUiDUNaRWwtGxek5zA6dALOu5+GqVXfYMAen3nz0U3CKw0vmUO1xfX+dUNxHNDsKPi
	 Qs0iCsrLlsu9DnSZSVXxwepreZyF2Z7UxDOYDsnBjNqVphd4IRVqC4xqREc7mePdTEufP
	 tgsUkyZpNIuxxXqB4IQbfns0OTPaqCvdvpdGIN0yn+HQqhoP/DEM1FwKZsoL/N+u8X5Gf
	 FOx/XguTRGFgLZNpRFndPq9+KFs0dxgIsAlZdITM4jusetvY2hjy6VHw3r1ElP+OpON3K
	 2YM+92U9Y1xbljRXWum/pXh9MIDDalo4HEJo+zDYNaUsj/t3rwwkEFqOhXiTcp/TIzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pDz6aZcU;
	arc=none smtp.remote-ip=95.215.58.155
Received: from mta1.migadu.com (out-155.mta1.migadu.com [95.215.58.155])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FA3606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pDz6aZcU
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1+hEV+j9iQeU1bjWThxMqGBMr5Lnz0BAFRf+q/hMdyE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796918397; v=1; x=1797523197;
 b=pDz6aZcUJ1BMNw0KrfMyqxOOdJ/92a9OGJGaTX91NF87mQoGDijYpP2Q8JRP4tWTdkNfDZ+4
 nHrIfsNxsFphxG4cYqW2UCDJ3u5WFzaVJtDwaBoZMFf5yViwrSFygwlWa/QMd0wpg4gzBeAhZL3
 NsGrnBMHUSUPC8iLyRLRZeH8=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a56a615717f1bf3e;
	Thu, 10 Dec 2026 15:59:57 +0000
X-Mizu-Trace-ID: a56a615717f1bf3e
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 15:59:56 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: linuxsatellite@gmail.com
CC: akpm@linux-foundation.org, axboe@kernel.dk, kerneljasonxing@gmail.com,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] relay: set buf->cpu before relay_open_buf() can fail
In-Reply-To: <20261209.relay-buf-cpu-v1@kernel-lab>
Message-ID: <C6929BC3-C977-4B5D-9CCC-AD03DF614BC3@linux.dev>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 9 December 2026 20:45:46 GMT, "Björn Bärtschi"
<linuxsatellite@gmail.com> wrote:
>relay_open_buf() only sets buf->cpu once the buffer file has been
>created. If creating the file fails, the error path calls
>relay_destroy_buf(), which clears chan->buf[buf->cpu] - with buf->cpu
>still 0 from the zeroed allocation. When this happens for CPU 1 or later
>during relay_open(), it wipes the pointer to the CPU 0 buffer that was
>already set up. The free_bufs loop in relay_open() then skips CPU 0, so
>that buffer and its file are leaked.
>
>For blktrace this leaves debugfs block/<disk>/trace0 behind after a
>failed BLKTRACESETUP, and every later setup on that disk fails with -EIO
>because "trace0" already exists, until reboot.
>
>The same error path is reached from relay_prepare_cpu() when a CPU comes
>online. There it clears the CPU 0 slot of a channel that is in use, and
>the next relay_reserve() on CPU 0 dereferences NULL. With blktrace set up
>while CPU 1 was offline, a failed allocation while onlining CPU 1 followed
>by BLKTRACESTART crashes in relay_blktrace_event():
>
>  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
>  RIP: 0010:relay_blktrace_event+0x153/0xc50
>  Call Trace:
>   trace_note
>   blk_trace_startstop
>   blk_trace_ioctl
>
>Set buf->cpu right after the buffer is allocated, so the error path only
>clears the slot of the CPU being set up, which is still empty.
>
>Tested in QEMU (2 CPUs, KASAN) with fail-nth fault injection, stepping
>through every allocation: on BLKTRACESETUP, before the change a failed
>kasprintf() for the "trace1" file name leaves trace0 behind and the next
>setup returns -EIO; on onlining CPU 1 with a channel open, the kernel
>crashes as above. After the change no file is left behind, and all
>failed CPU onlines, including those failing inside relay_open_buf(),
>followed by tracing on CPU 0 complete without a crash.
>
>Triage, the reproducers, the patch and this changelog were done with an
>AI coding assistant (Claude Opus 5.5). I reviewed the change and re-ran
>the tests above.

why not just do under --- ???

>
>Fixes: 23c887522e91 ("[PATCH] Relay: add CPU hotplug support")

/Shrug

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>Signed-off-by: Björn Bärtschi <linuxsatellite@gmail.com>
>---
>Found while testing error paths of blktrace setup [1]. Both
>reproducers (fail-nth based, the second one needs CPU hotplug) are small
>C programs; they follow in a reply to this mail.
>
>[1]
>https://lore.kernel.org/all/20261203194013.1458370-1-linuxsatellite@gmail.com/
>
> kernel/relay.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>
>diff --git a/kernel/relay.c b/kernel/relay.c
>index 62b059ff2759..c8b6b8a9403a 100644
>--- a/kernel/relay.c
>+++ b/kernel/relay.c
>@@ -388,6 +388,7 @@ static struct rchan_buf *relay_open_buf(struct rchan *chan, unsigned int cpu)
> 	buf = relay_create_buf(chan);
> 	if (!buf)
> 		return NULL;
>+	buf->cpu = cpu;
> 
> 	if (chan->has_base_filename) {
> 		dentry = relay_create_buf_file(chan, buf, cpu);
>@@ -403,7 +404,6 @@ static struct rchan_buf *relay_open_buf(struct rchan *chan, unsigned int cpu)
> 			goto free_buf;
> 	}
> 
>- 	buf->cpu = cpu;
>  	__relay_reset(buf, 1);
> 
>  	if(chan->is_global) {
>

--- Thanks!
