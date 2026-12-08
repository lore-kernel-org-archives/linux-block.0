Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721738;
	b=hKnATMXTgqyg1rqEPvgrpS6E0uKguudpiPsl7ezNXu8uQZSPQYljAMIuj+wUX/0C4G/x
	 HlCCHDgplOceooLsX0WsOyg44yUo0ASfjms2LvDlF+toRW5dVJrCzJYf8M5TNapqmUpsk
	 8DaXRfY9GqJWBaKTcNX5NHeAIWVl2BW2NKYQsKIkEDyi58lpL3iMMK1mRshz+6u9ZULoI
	 d613pCKG4VidcT/wxUekMaHXheQUhL8+KZedsfLHdh2y8DU1V17wud/m29hMfaMNc7MY4
	 kAQBg3hkIXr3+EeaZ1VB4tYx+HJrfadwE4JoySnZS+vrY1wqWPhnNnAHXkKEojQFE6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721738;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AHu/AXAsjpsMsU0d71oDoGvUHY0L8e85uXku/5lQpyk=;
	b=tcH4Xh9lLcAicCTd74KQ0TupVGD2YyqQv0o8yrx7gZALuIG4qmEMSRlY3z4znjofz53h
	 p2UDHEYw0kA11lXkhz6izGIHAsBCvitEnKd1UXnh30xr84DwnSWmTfT8oTU02HCLxg1bj
	 693XVPNHBdYYcLt2I+fn6hnvw6vuxKJ3jYqH+avERCgVwupeX/XcQCRlp+zYliaR2T2aX
	 s4sji2nZDW66KFLD7Qf1L1ppi2gJGF++ux7IsgRmB71Xsm1NVJeThOJ5LFseSjgBtzPVV
	 cD4i5zxeEM+IZCr+ZqZnTVfmakAOgiA6wXm3kg51crnBDpFUS3vx84dIYEr1n2b/eBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z44hCDv8;
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749EA606A334
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 09:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749EA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z44hCDv8
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j9uUEynldJYYtfeI3qCCQ87PEXNnIsRHOGUnI7F8Qig=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721735; v=1; x=1797326535;
 b=Z44hCDv8s6xp6FonUfrK0It9426foOgr3lrjjMNwk15q+PSePU4Fn021SZTMKqf4c7hC5uw+
 EurBQqvhmDN1MQnuZXS19mHmjfqJu6hCMxOoGp1w57m74HndJmx6rE0kUPGYrxlUxV7qKlv9sHm
 d4LBshYArzkRt/0Th4BC0te8=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12b14ab91839b99a;
	Tue, 08 Dec 2026 09:22:15 +0000
X-Mizu-Trace-ID: 12b14ab91839b99a
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Bart Van Assche <bvanassche@acm.org>,
	axboe@kernel.dk
Cc: hch@lst.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	cuitao@kylinos.cn,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v12 0/2] loop: defer the queue limits clear to a workqueue
Date: Tue,  8 Dec 2026 17:22:00 +0800
Message-ID: <20261208092202.618500-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126054223.176824-1-cui.tao@linux.dev>
References: <20261126054223.176824-1-cui.tao@linux.dev>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Tao Cui <cuitao@kylinos.cn>

The loop driver clears discard and write zeroes queue limits straight from
the workqueue that processes requests: a non-atomic struct assignment
to q->limits without freezing the queue, so lockless readers such as
bio splitting can observe torn values.  This series fixes the race
that the in-tree XXX comment has been warning about.

Patch 1/2 defers the clear to a dynamically allocated work item on a
workqueue shared by all loop devices; the work item holds lo->lo_mutex
while it updates, so unbind, rebind and removal can not race with it.

Patch 2/2 keeps the failure report at one line per mode, which
blktests loop/011 depends on.

Changes since v11:
- hold lo->lo_mutex across the binding check and the update instead of
  validating the binding twice around the freeze (Bart): unbind, rebind
  and removal are excluded by the mutex, the lockless READ_ONCE reads
  go away, and the freeze/commit/unfreeze sequence collapses to
  queue_limits_commit_update_frozen()
- pin the work item with a single disk reference instead of separate
  queue and device references (Bart)
- set the report bit independently of loop_clear_limits() (Bart):
  gating test_and_set_bit() on the queueing result logged a second
  dmesg error when the first failing request failed to allocate its
  work item; loop_clear_limits() is void again
- name the report bits in an enum and reset the report state with a
  plain store (Bart)
- drop two stale comments and destroy loop_clear_wq at the end of
  loop_exit(), in reverse of the initialization order (Bart)

Tested with PROVE_LOCKING enabled on four kernels (each patch alone and
the series, plain and lockdep): loop/011, the concurrency sweep and the
mkfs/unbind stress run clean.

v11: https://lore.kernel.org/r/20261207095341.479013-1-cui.tao@linux.dev/
v10: https://lore.kernel.org/r/20261203081657.2577866-1-cui.tao@linux.dev/
v9:  https://lore.kernel.org/r/20261126135628.495497-1-cui.tao@linux.dev/

Tao Cui (2):
  loop: defer the queue limits clear to a workqueue
  loop: report only the first unsupported-fallocate failure of each mode

 drivers/block/loop.c | 110 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 93 insertions(+), 17 deletions(-)

-- 
2.43.0

