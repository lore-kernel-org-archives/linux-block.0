Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006607;
	b=YRLe0NASkW9/UCdRZBjKrAKd5WLZQSYG1qlMZde0D6LPhCRE4iSDbBW+su3PdKCfg2SB
	 V2hde5QHq53ArqTxyegXrNXtXwlhmJamQGMii6CJkUDfS3ANYNr49lWg5brR6Z19QUCFw
	 rVIjTy3hjOdbZBsgxGgTCGnhuVROjPi9KD7Aubq4qIfRfpJq+8LWD1nTR5xMGIeaiqCOF
	 Vs2URtWLa2Vl4jIRZvdCnC9abRfuJjp5fuhWL1t6NRl2YiXRocXNcXMQ9CLgJxx7Y0BO6
	 2wMBNysydOZtwuUUN+Ac/f/881LszS6vI4J86znuuyDMaZmD8f5YcWU7/fK9q4mIq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006607;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=497K82z5kBxlyPkYXE/PmQh8MCJNIuiWM1ofDS1UZnQ=;
	b=SpA8NZvocVl2Ao2VWA6CsebIt8MFuvpPXzoGZCqyxNmA3xOs3tMg8NS57iRQmKwSirZX
	 fzl5QRgXAku19MgiXQwdjyca/BJJN+Sg+uQBcSppXOwtt0sCKKK41AA6AVNOyutm9ITQj
	 aIi/Z6iTpAXoYEjq9ROCQkIb3IHVdonAMJ6XrURVj8TKTleyY69C/OvBrBoD4AdQrK/1K
	 Q1KVLcP9JguHzoelB5bYAD0VmtM+PFWEX00r7uDCtmZqOD7Kwjt8mz4Mw1USo2o/8CFKB
	 S45CKJXbKv/S0YMtYoCpVPWRWG9AaVOJDsLfCpL8JMC6c7H2ZrC53sl8fo3dV1jJBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=TS7P2Fve;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8B0606A33C
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 16:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8B0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=TS7P2Fve
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797006594; x=1797265794;
	bh=497K82z5kBxlyPkYXE/PmQh8MCJNIuiWM1ofDS1UZnQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=TS7P2FveDP9o+9L4drD4L7crk3mXE0/fl+wjq1XmsfxgGMJmYrYYpeteYfP/v/Xy2
	 v/MgrcaFMxqZpjIG46jnTCosvtF87b7Q5cs7/nKlRQJKF4mtQtjUICL4j69UJdBCow
	 brujdK7SUFIeF8DiC0amhBqq/6w0CixJEbHdNy8f+8J6sRRiPnLR1HG1Ut+Io5E+mr
	 vdhLjXFeUrOl/Z4mhG2iZJNauLg0xBUMKX1r/nXyD3TQ/S2jLH9Xp6eCcLYX2OJbR6
	 k6itmLbWH4HqhcrbEeqshS6Qy3WlRYkjUphRwYB1I1S3ITyRtTKzvimB/TtUr6pimS
	 ZAwBkH5HQQoNA==
Date: Fri, 11 Dec 2026 08:19:27 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jiri Kosina <jikos@kernel.org>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 0/2] xen-blkback: freezable halted ring, no idle wakeups
Message-ID: <179697602708.1478284.7239849330416841768@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 3517e0a35c37d73dc265d963caecccc69b754a86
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
Message-ID: <20261211081927.DIf-4-PCrKhTGGe30qFWA9lvGP73NqqEWDkD85BgQNU@z>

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
--=20
2.43.0


