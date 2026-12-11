Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990245;
	b=uq23x2mwetZt+lDYU2jw6qDLeNX0mXy282HMxUFuupU9OCi9FJkEBnAH2h2L6wpQb9BB
	 vcnHQy35fUKjkhFuc98BlBcQ3uJJm2fcNge9QkVn+4GyJqtD02Uwcmg1AtzQXqXgest/l
	 4KWmDxLRLSFAmVHN6NUoUHs1+PyxNk91vCTlpju+lbNWK1NcOuS/xnDRkjpSRwc7bEoPz
	 z0nXeufEERoSR7ZWsWr2rhY3yqdOiYwuPCrm9t1HKc0fdqx5nhzuRI3vJ0DBqdnwjNXyo
	 thI51pIzRAzDrsiRC30Inz4PCggceaH91NBJPFn1dtY1uMC5UzzQs1xC7odWkz945SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990245;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GghNDjD42Be1ULEdiCTzx3vOOX2nn19cRMznBtVx/U4=;
	b=Dwr1kAodtN2LgCskyYytf1r76RAzyR/NQdtqRaYkFcFjRqt3gdj6saN+jNuhub28Lxt6
	 7ZG+t2BJiaPE3DO6tON1roKCxHoIkDcoARdGr7obAlfDkjbn2P80Gh/w7+Gk75wELWnlD
	 1fwCiMxsA4TmJLqVYqCdWn/+RvJ5RW1NjzlIWuQD6kr/Ew4scmLhovFknCkRdoNOzLj17
	 RJgl8zuseHh2SMqnHNtB9hSfKW7IO+FmqWuo1TO6W2Qu75dzT+BCIsXGPlzT5ugZW7SSA
	 uApvb9YcqKTDLSA+Ks0duP9ilaOVMg6565+bNsntuP/MnnDu488iTDpAoe8BZ0i2zUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GPU9Y4X0;
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5531606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 11:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5531606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GPU9Y4X0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796990241; x=1797249441;
	bh=GghNDjD42Be1ULEdiCTzx3vOOX2nn19cRMznBtVx/U4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=GPU9Y4X0T5f1vXViV9BYtjY0f46FIb3iP6IqcN0jnOVpeaIfsx2z22XMJzghrvh6r
	 2+b9lg3lNbUZc8YeCscWYNXUncwOk+vDefRs2khOOWrGNuNr4Ymxl/gEfQb/ZvdXdb
	 G8auv3KdQ8YQ4rWn5+dqV1u1lkteoYTuYrs/UX2qMH/IncRDDGz490RdibM5f9qnrR
	 lYEL2JVMSDgX5Gr+QktNNzVW03O54zYJfHeLMdhD8jO21hnRP0FqcDPxYsGdWeBB+M
	 DlXny2gHUtOcIQvN9Vp8MjOD+aONl1FyPrg0hucKPWk/A1HpnGLJ/vhTsRQ/gfyXol
	 kEaV4PseEFe+A==
Date: Fri, 11 Dec 2026 09:27:04 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Kosina <jikos@kernel.org>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <179698119360.1607380.484291333233126350@proton.me>
In-Reply-To: <axu6PdEqHoXHDX8a@Mac.lan>
References: <179697602708.1478284.7239849330416841768@proton.me> <179697602708.1478284.8174483922264450108@proton.me> <axu6PdEqHoXHDX8a@Mac.lan>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 3dec56402e2c4d2250704a321596d3c4919a794e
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

