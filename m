Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990811;
	b=x1b/kN1STYOll9hDYfL+s1FPYie0Pxja4gdMf8UkgnURhz19fqkjOz91sYMsS7/RXgsk
	 zJT5uBGgW4mLXZqyiH5wLnsh/kxNwY87zINDccg+hghI4xwOKYyg0Lqr40YcgJqyflxPR
	 5d13MNZgWXRTgz+mzkILeq9dbB1gVlHHLOm9YDkmI234rW0kQSN5pf/z3YKHn7Ryo+SsS
	 gEfz5g1OZ/9Lyb62vtjaDjS04sHud807ov1joG6anAEInLP8/DHV4AgZUKAOp1AtM6gHK
	 +W6PS1xaJYcahdqyBekReEvNT658hXxWtII558uaMpEHsZJAPg/XbY/qG6GvcbQbK8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990811;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GghNDjD42Be1ULEdiCTzx3vOOX2nn19cRMznBtVx/U4=;
	b=HzR05oxPhe3aJpSBqX3cpqqOzGmH7ZxRd+eHiZR7Q9niyT3FGqe8ha5BDDkJ8+lIe+2f
	 i5P7AUU1R7ErKwa2S776z5J52y/WvWrpY9rEvhpqTS/ITMxh+pbGMA7bl9opKL1TATCJu
	 NJRVLVtNfuUuamwRDvUl+BhG3Js6cib4tj3NnRH8+FzP6xGfpaQc2IiHUM4OhbAlRTYXa
	 vI3ztTndbvngLqN0Usj9t+QDpEbUxkErtMcl/7M1J14lngUMy1aPMQxIanmESVeYvMTvg
	 IfFSRaWXHQfZEm46nK1RCZDPRvjgHGCz/wX2+EHv5kC73v7DDHdmdQEZptqhav1h0NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=OXr4CYcL;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9711606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 12:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9711606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=OXr4CYcL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796990809; x=1797250009;
	bh=GghNDjD42Be1ULEdiCTzx3vOOX2nn19cRMznBtVx/U4=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OXr4CYcLcOqH+tL8Dc+FRt+0iR4PMfYfJT8JfmA9LzEzpIhc09dH2CVIkR3xe9DKK
	 7cEQVzNLk75adDR63c3xrXuL/qQEQtNHNpbEaSMXLdYyiztGM65+4eZhMc1mnU6cWR
	 Ss99beZZrvw8SZlhxo1U70Xt6CAM8vO/cFVduFg4eoa8vqZVsH9nHmwEXHpFpEot6L
	 YiCjPaPpCIKBdklJHSmwwDuuwMdBWW8wFBhyreyNLzRMwnfr6h0HE6ngtAioyku+6s
	 3SBwNYvuRGuZYiIvorC4Uu/VVfvaNlcxUE4R7qz9YY3F7w9H5vhLIyYUYas4YpJZ5P
	 P5WjoazpPR+jQ==
Date: Fri, 11 Dec 2026 09:36:32 +0000
To: linux-block@vger.kernel.org
From: faycalbaklouti <uugzozefng@proton.me>
Subject: Re: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <179698119360.1607380.484291333233126350@proton.me>
In-Reply-To: <axu6PdEqHoXHDX8a@Mac.lan>
References: <179697602708.1478284.7239849330416841768@proton.me> <179697602708.1478284.8174483922264450108@proton.me> <axu6PdEqHoXHDX8a@Mac.lan>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 9ed5706fdecaa34f3fa8ec42f4972e3a19e76511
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261211093632.T74IpnfnfLy3LEoknDx3tHsmkR8RUPpM_zH4AiDpMr8@z>

On Fri, Dec 11, 2026 at 09:54:21AM +0100, Roger Pau Monn=C3=A9 wrote:
> I got no cover letter I'm afraid.  Regardless, I don't think we can
> take a patch without a SoB.

Sorry, my mail provider held the cover letter back. Here it is; it also
says why there's no SoB.

Patch 1 fixes a case where suspend cannot freeze the backend's tasks.
A ring thread that halts after a bogus request index waits where the
freezer cannot reach it, for as long as that guest stays connected.

Patch 2 stops idle ring threads from waking up 10 times a second.
They sleep until a request, a grant expiry or a kick.  One 100 ms
poll for the whole backend now detects resizes.

Tested on bare metal (Xeon E-2386G, Xen 4.19.6), dom0 as backend on
Linux 6.18.64 (Qubes OS 4.3), 17 idle guests, 80 rings.  Stock and
patched modules came from one tree and were swapped at run time, two
alternating runs each, five 60 s windows per run.  The first two had
guest boot I/O; mean (min-max) of the other six windows per module:

                               stock               patched
  wakeups/s per ring thread    9.621 (9.615-9.633) 0.020 (0.006-0.045)
  dom0 context switches/s      1938 (1865-2002)    546 (522-575)
  physical CPU idle entries/s  2892 (2737-3106)    1577 (1504-1639)

Over all ten windows per module, the first row reads 10.70 and 1.00.
It leaves out the new poll (10 wakeups/s by design).  Xen reports no
package C-states on this CPU, so I have no power figures.

Both modules also ran, once each: checksummed guest I/O, 10 attach and
detach cycles, an HVM guest with a stubdomain, an online resize and
parameter writes on 16 idle rings, memory pressure in dom0 and 100
reconnects.  All checksums matched; dom0 logged no warning or oops.

Patch 1: after a test frontend published an out-of-range index, "echo
freeze > /sys/power/state" with pm_test=3Dfreezer failed after 20 s on
the stock module (1 task refusing to freeze) and completed with patch
1 alone and with both.  A reproducer is available to the maintainers
on request.

Not tested: a real suspend (the server has no S3), lockdep, KASAN, any
run on mainline (only compiled there, W=3D1, x86-64; mainline's driver
has a barrier and a device reference that 6.18.64 lacks), 32-bit,
frontends other than Linux.

I can't add a Signed-off-by to these: I'm an anonymous reporter, and the
kernel needs a known identity. If you find them useful, please take them
over under your own name.

The patches, their changelogs and the tests were written and run with
an AI coding assistant.

faycalbaklouti (2):
  xen-blkback: make the halted-ring wait freezable
  xen-blkback: don't wake up idle ring threads every 100 ms

 drivers/block/xen-blkback/blkback.c | 178 +++++++++++++++++++++++++---
 drivers/block/xen-blkback/common.h  |   9 ++
 drivers/block/xen-blkback/xenbus.c  | 117 ++++++++++++++++--
 3 files changed, 274 insertions(+), 30 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808

