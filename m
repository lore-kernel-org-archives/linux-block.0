Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849160;
	b=wEwf9cfc3RmpTboPPTO7V/63NN5bLgPSjFhuC17edmAmtWD0u9GyUIo2KZ0XFFJNFeyD
	 ry4ozSUAZW31eHZZqwl3jT7fKKpqey3A/PZN61yt917uNhap1jPZlcz7G/fYiocaBgg/9
	 XaOQRwx9HQ8OpbKSkhsEh3g1dvVn5jPZzGS975Zg2nvc50RMZkRtKidRJxYngM1UqQqCD
	 8QjZItsKIbu+GYLSQlH3jUPtwKyuBq7azPSxRS50IVCvWR2ZvXqgLKCbvDIFbSa08qTVb
	 rF4sCqWs65CIwM++9IUr75okJAsmuARw2zxWaYTCL/RS7epN1ofvzN+A9/ax7TdLn3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=77m6oNM+lFBixgO5ouGTKOjlH4mT5pmrOdlA3i0XLu4=;
	b=kS7KN/BT/jTtOBuIJfESmxYf/PMdOE09nRzZKuBXgvpaRuQ8x2Y5gLwJIaJ9DVWJCfNi
	 NzBMMT1C6e3rR9xiD6ETM1Qgj3xj4Z0ZANSt2NnpKi1x2kCh2j8tpSRMsnO+a3g2rDhpF
	 Ml4PdmR6YDjv4iBRHRBws2F5qhuV7bbNl4yWFUwYgyunC1GqlNTyQBSUu8ml2nnae/UQ8
	 FGai7gVDGiUOLC+A71BWs0v10tgXthVXMwymWcgspwMneQ6I+wCS9OWfFVGyrOvRl5GoI
	 l24pC4Mc1fpUoO3lUKxJAbdQzmBbOK6LLoD3J8wl6km4rTPX2GvDKi0tcBEWniZ4bBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAvTTs9+;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF631606A687
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 20:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF631606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAvTTs9+
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so1165878f8f.3
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 12:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849158; x=1797453958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77m6oNM+lFBixgO5ouGTKOjlH4mT5pmrOdlA3i0XLu4=;
        b=jAvTTs9+AtsfEWh0KnMgX5J5+cd2icoIiwxVxfKFwMRqUoTLmUJ5sev+ex1L1CAUgO
         /aVMGxjMGswMvCbUESrACa5xUK3ob9QHiaMrYoceMLAD0H0WSNtthRAG4a/y4Nvv6qFw
         pOhEbTcejDFLecF5nVPcHnmGnBqVd8EHkl+Cdoq92PfuZoW29hUNYnW8XxE2mFXX/ABd
         +bAl4znWD1FebfnKlqG7cdSWDN8Yyzd3mlQFuvLBqwJbflrqfUngKUIxfeCsktn1qDa4
         21P/1b2IXn/PJRm9mqEjILFE7KFdpKwvFJvE5bkhaYeMfXOhULzQc/M7XMY8vLz0TC+c
         PuLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849158; x=1797453958;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=77m6oNM+lFBixgO5ouGTKOjlH4mT5pmrOdlA3i0XLu4=;
        b=NgoMn8MoqT8sgdUhaCxOed5sywq575nZHUjm89bcdXyOPcCZLH4iBm38PCzTKSIFLU
         kM1oZYanP65TxmDMnMdrdDPLoZk5cN6S1mpYXUwGwfBxBHWUcITtrPHdVkuNQdyHjqGX
         NMuoRraiLyTuIjeSQMKWfWEsqlCKKvrPx96d9fgyocPxaXdH9cvVnAmUgvd25r2ioJKj
         sJ8NAfaJ/IhqU/jbiFLw0nLtQQgqhXe4PU/XzXl5O2f/bUeyE60vGi5uoW4VHJuvAqiV
         Qju0738MmATwnJFaIulm6OaZ+eP03yN0L97KFmRmdLBTKQpom27I0tYDdNG88RXVO3Gq
         1lqQ==
X-Forwarded-Encrypted: i=1; AL+hErE9+s6/6nJED9zmfL8CcOXCp340ODVFTAHyEc+EK/yBWvY/KoaSD5lpyiUK5OTZvN4/8miuP0W1gY2I0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z94DNuw2ef1D6yNnQxIAkO4DEBkj5qs4ByuKwCmulPa/c95DheW
	522vizSKcXTcH5olWdyRptcCVQ2MxYge15y0TlF7WBHPyupkGpV8Vp5kplx6KQ==
X-Gm-Gg: AZFdTZdamBPmeq0tzf2Dag8X7XpXvrgt8KZeUmtYXRHbN8rrMyTSuVtbf8ixIbjZUzk
	wcJKTjjZWqRWwJKK20tFnfK/GCrlE4LnFFP1QuzXHN1HhU9D5DcjlL9k8ML17m0OUd0jzmPDElx
	8POG7r5Vygs9OnD4fBHOVXcwWmKK9FH6XvhE9AxB/lVAyvEuIXPktsYnPM3UXRAWo0ARthAjxvq
	kSZSXv6FhuZA7nmitiR7g2Oxonz8E41nbilGbZlHT0TSmBwoAeJrP51FK8+U9RjIt3Rrjathlox
	kWWf45C1Bl7/3GRWWS8ozURbXeIw46n+105+/KXxGRZDAwYxffvxKMjKetg7FPMhmFD4I4gFrHd
	YOsrhZMZeDkCqsdmODXXviS4IktCVKwyILiejqsteA8KXHjn8cJG7/C8UMYutR1S957Kq7SGOg/
	1dWbYb18O8m3ZV5Cs5Ey/EX4EcjhL+IznXiZRpSoJtXHeT1MeZ4QtpphAsjY5pF7QV8VdOeapZS
	uReGzUafuJL0e1m6FwXSnhDqnjk+RYFayWaPrHYiYstzMKi0kdQCvJrSOdskWo8cL278WE+4hec
	EYIhT5u14hxvkMJ5AOKG7NTHrgOAts8rmF1gAjUTsWUfhvBl7reiB2k3pA==
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc0ed34bf1mr76880065e9.14.1796849157685;
        Wed, 09 Dec 2026 12:45:57 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9042:bb82:1baa:def2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ad3975asm3156855e9.3.2026.12.09.12.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:45:56 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Jason Xing <kerneljasonxing@gmail.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] relay: set buf->cpu before relay_open_buf() can fail
Date: Wed,  9 Dec 2026 21:45:46 +0100
Message-ID: <20261209.relay-buf-cpu-v1@kernel-lab>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relay_open_buf() only sets buf->cpu once the buffer file has been
created. If creating the file fails, the error path calls
relay_destroy_buf(), which clears chan->buf[buf->cpu] - with buf->cpu
still 0 from the zeroed allocation. When this happens for CPU 1 or later
during relay_open(), it wipes the pointer to the CPU 0 buffer that was
already set up. The free_bufs loop in relay_open() then skips CPU 0, so
that buffer and its file are leaked.

For blktrace this leaves debugfs block/<disk>/trace0 behind after a
failed BLKTRACESETUP, and every later setup on that disk fails with -EIO
because "trace0" already exists, until reboot.

The same error path is reached from relay_prepare_cpu() when a CPU comes
online. There it clears the CPU 0 slot of a channel that is in use, and
the next relay_reserve() on CPU 0 dereferences NULL. With blktrace set up
while CPU 1 was offline, a failed allocation while onlining CPU 1 followed
by BLKTRACESTART crashes in relay_blktrace_event():

  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:relay_blktrace_event+0x153/0xc50
  Call Trace:
   trace_note
   blk_trace_startstop
   blk_trace_ioctl

Set buf->cpu right after the buffer is allocated, so the error path only
clears the slot of the CPU being set up, which is still empty.

Tested in QEMU (2 CPUs, KASAN) with fail-nth fault injection, stepping
through every allocation: on BLKTRACESETUP, before the change a failed
kasprintf() for the "trace1" file name leaves trace0 behind and the next
setup returns -EIO; on onlining CPU 1 with a channel open, the kernel
crashes as above. After the change no file is left behind, and all
failed CPU onlines, including those failing inside relay_open_buf(),
followed by tracing on CPU 0 complete without a crash.

Triage, the reproducers, the patch and this changelog were done with an
AI coding assistant (Claude Opus 5.5). I reviewed the change and re-ran
the tests above.

Fixes: 23c887522e91 ("[PATCH] Relay: add CPU hotplug support")
Signed-off-by: Björn Bärtschi <linuxsatellite@gmail.com>
---
Found while testing error paths of blktrace setup [1]. Both
reproducers (fail-nth based, the second one needs CPU hotplug) are small
C programs; they follow in a reply to this mail.

[1] https://lore.kernel.org/all/20261203194013.1458370-1-linuxsatellite@gmail.com/

 kernel/relay.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/relay.c b/kernel/relay.c
index 62b059ff2759..c8b6b8a9403a 100644
--- a/kernel/relay.c
+++ b/kernel/relay.c
@@ -388,6 +388,7 @@ static struct rchan_buf *relay_open_buf(struct rchan *chan, unsigned int cpu)
 	buf = relay_create_buf(chan);
 	if (!buf)
 		return NULL;
+	buf->cpu = cpu;
 
 	if (chan->has_base_filename) {
 		dentry = relay_create_buf_file(chan, buf, cpu);
@@ -403,7 +404,6 @@ static struct rchan_buf *relay_open_buf(struct rchan *chan, unsigned int cpu)
 			goto free_buf;
 	}
 
- 	buf->cpu = cpu;
  	__relay_reset(buf, 1);
 
  	if(chan->is_global) {
-- 
2.43.0

