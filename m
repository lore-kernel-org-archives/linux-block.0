Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654041;
	b=zpdrMG99U/MRJyhMqW5YG2Sh4KBPS998BKsjG9MQeuR4F14K28HY3/vE0K0oBwdxU74d
	 H5HO+uD1DlGAUhW34ewXtmvN3Bl/MVwSikrhhn6hLZfk65O0pXQF6Bu2zW63BRyNoMIoO
	 u34drp9/xRvfwt/Ui4rNJReLCsLQBFzakR5jJr81ZhAuCtZknuVMjI95vhvI7yl8N9P7n
	 YCoImqU8uEoWNqACf3Go9PGrkhFdaOzjQxzq+O4nfHJ1aZ/oe5+q2TNgmR1ySSdgIj0xm
	 iBOmFMZHMdp93UAkPFQyJAorHXMH0y0YE36rTPNUhItoVwGlj6RJaCWwDBOcyH0G+pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=U1mHGvg0kRizU535YID6meyJ9tIiFe5qUZ0JANpjtpE=;
	b=WswzonhQGethlEuYtI66CuK+uRrbSfqJTbrQ3aQQxqYiFlurrCwpMuS2c6fYZldHXV81
	 miGtQryAUTpB3W3SSLtOQGok5Q0lGAXVa5jQjyxUBDTbHynQxikbUG1CXCFuYWlsET9aU
	 1aUJJQGd5JApeEP+FRnRpM2ObBAmuFO+8g7mdedhDWaTBAedotvZImH/CU8X6tge6VxY/
	 vlGI6M2V9S6el0XlUmfzOHrMyE+dYPvLwD5DcK3sp7iY/v0tRyAaAgei4axsUjfEx5gEF
	 TAlIlgHrHj3FmsBNvOj7bm+bCWPCCS74VALxLtAB9eGfzta/arHo8RDXIS4akkgcO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nv2rk6lT;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E283606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 14:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E283606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nv2rk6lT
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so23779961fa.0
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 06:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654039; x=1797258839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U1mHGvg0kRizU535YID6meyJ9tIiFe5qUZ0JANpjtpE=;
        b=Nv2rk6lTCNK1x8RPTkPkbZJ9JOFil28sqiRa4hvcDWNYRlbWHWG/N4jmY2/hUQmdqo
         t7raGs4fpsWEMD4JIqA/J9HNLljWR8MjbTB31rbfQRwFkWupQDU8GeLfzLabNlxh0vAM
         Q9l6wa3bL1y+yQ88IwHP3Jl1iptd7Z6sGEpK8iVvJXJFfTAWeWSXO8RsvcRqP/4SGhuA
         1cRKZtBVr5yPdCnIAWSHvnK0erdkrbO7ovJBsLlrydDQEQB9sXJz/c/Mdi4CIwwBqYiB
         2rU039UCkNyCtqoytlO9B3UK4HKJV+1Yp5UJg1eHopahEPtmLuKYdr+rITglL9G99q1h
         VMQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654039; x=1797258839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1mHGvg0kRizU535YID6meyJ9tIiFe5qUZ0JANpjtpE=;
        b=YSDzhKeWtiDE3KWUXFYEYEzJdP4aOOBe/tk4I/Df7j7Bi1D/v9F7MluuVH71DymxLP
         EK+CjNpniXe9gmFsqIDPp3LmtQGv0uU8xs0LayDeakNPgwbVYIvl+9J3bcwWq+47s6cm
         4Khdmqorxjaij4l6mV6ux3vbICU13uNXslWz32ycd/5x34f98ZRXdGF9iy7h1k3EDXIQ
         0JUG/rUgK/6DaGXTru1kw4bpoCQKQ4oDnOd6YW+d6kTMT+UGAs96r3/G7XqviBlyppVE
         Fsd03Lb1WD4GkiuetezSBsGYJbmYsUluQQmW30rxRzHF1uX+aROd7xidXR42X7KPrsmu
         VA2g==
X-Gm-Message-State: AB4q+uGxqpq6zQrn5/6LMtMZzehkQaQH+Bjdye9gRqUEh7LohbrXhSGG
	iJhUVOShIK8l6ifYII/hSQY5WH9K6qyCdB0c/W93gIrXKE8vLk2JcJxjnQp8RmGG
X-Gm-Gg: AZFdTZfAaOiYGYN4fstE7HwQfcrFWvRm4K61LTngXhEG2iHY5eO/zJF03r5BbHJtRDW
	tvzR56lv/YDYXvjF/JTn6/CZJfPTp9FFddXB0HlcZtGMYTxw2NMJoRtRKmQ8b6r119nugTUAo4B
	AmDOfFqhUuQ300hgjh3yK2Ei8rvPxqDSyRAd55eCAFcHP2ox18JTb0ynAtPm/q3W6VlvBkI5qqA
	/ekz2hFAMPmMv0odoZw7t6CzacupQdVphKB/WexaP/1zIzQfWbjSUSfLHuGteVC14WSl4vJ80Ro
	5xGyq50wiiHZDNGDKQoG98cgBw3lCU6rm9HCqfj0Dh9ZXNEwHCDqQSZscPlfqAANOA+SOixGhLZ
	z846HkCtbsezTrHB6AV1uJQCt7pTrLky/oAf5//yuaY5fU4HD/EdARiQyHUqBsRTzBTau0nhHI1
	qPHy/Pjcpg6nuDyyQ2IXb/gexFvvFR7AnabuajJns0N0vbpn0jk3+47/Dq/u7UPuc/l/WBO6X1U
	ft2KjRg/PJm9Zo8CTImJxrTrcaUNiXVvuExpIGEqd0M96Qa+pS2PiR2Vejj3XHOfhA1M7n3MIRD
	+GZhHKQy3iM3vHPWOWRdjqB3k38LY3R0yulHZyesxq8MuiNUtMSnNWrZNf5ewVQFU/uZ
X-Received: by 2002:a05:6512:3a8f:b0:5c3:9f38:36ad with SMTP id 2adb3069b0e04-5c39f383865mr1067389e87.6.1796654039127;
        Mon, 07 Dec 2026 06:33:59 -0800 (PST)
Received: from localhost.localdomain ([185.237.97.169])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02b55a57asm6082551fa.36.2026.12.07.06.33.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 06:33:58 -0800 (PST)
From: Mikhail Gavrilenko <qrutyq@gmail.com>
To: axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	colyli@fygo.io,
	zhengqixing@huawei.com,
	Mikhail Gavrilenko <qrutyq@gmail.com>
Subject: [PATCH] badblocks: fix infinite loop on ranges of 2^31 sectors or more
Date: Mon,  7 Dec 2026 17:33:54 +0300
Message-ID: <20261207143354.40115-1-qrutyq@gmail.com>
X-Mailer: git-send-email 2.49.0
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

_badblocks_clear() and _badblocks_check() walk the requested range in a
loop and advance it by 'len' on each iteration. 'len' is an int, but it
is assigned the whole remaining length when the range does not overlap
any table entry, and the distance to the next entry otherwise. Both are
sector_t values.

For a remaining length of 2^31 sectors (1 TiB) or more the assignment
truncates. The result is either 0, or a negative value that grows the
remaining length to a multiple of 2^32, which then truncates to 0. From
that point 'sectors' never decreases and the loop never ends. In
_badblocks_clear() this happens under write_seqlock_irq(), so the CPU
spins with interrupts disabled until the watchdog fires.

The int variables date from the multiple-ranges rewrite, but they were
not reachable with large values while the 'sectors' argument was an int
and got truncated on entry. Since commit d301f164c3fb ("badblocks: use
sector_t instead of int to avoid truncation of badblocks length") the
argument is a sector_t, so lengths above INT_MAX reach these loops.

It can be triggered through null_blk configfs by a privileged user:

  modprobe null_blk nr_devices=0
  mkdir /sys/kernel/config/nullb/nb0
  echo "-0-2147483647" > /sys/kernel/config/nullb/nb0/badblocks

The helpers that return int (front_clear(), front_splitting_clear())
only return the length of a single table entry, which is at most
BB_MAX_LEN, so they are fine. The same holds for the other 'len'
variables in badblocks.c (in _badblocks_set(), insert_at() and
can_front_overwrite()): they only hold the length of a single table
entry and cannot truncate.

Make 'len' a sector_t in both _badblocks_clear() and
_badblocks_check().

Fixes: d301f164c3fb ("badblocks: use sector_t instead of int to avoid truncation of badblocks length")
Cc: stable@vger.kernel.org
Signed-off-by: Mikhail Gavrilenko <qrutyq@gmail.com>
---
Affects v6.15 and later.

Tested with the null_blk reproducer above in a Lima (aarch64) guest
on v7.4-rc6 with a Fedora 43 config.

Without the patch, writing "-0-2147483647" hangs the guest.
With the patch, clears of 2^31-1, 2^31, 2^32, 2^32+5 and 2^40 sectors
all complete. Setting entries at sectors 100, 5000000000 and 9000000000
and clearing [0, 2^33) removes exactly the first two.

The _badblocks_check() change is build-tested only.

This is independent of the rounding/overflow series for badblocks.c
from Ramesh Adhikari: that one does not touch the 'len' variables and
does not fix this hang, which also occurs with bb->shift == 0.

 block/badblocks.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index ece64e76fe8f..1d7f14c1d747 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1050,7 +1050,8 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 {
 	struct badblocks_context bad;
 	int prev = -1, hint = -1;
-	int len = 0, cleared = 0;
+	sector_t len = 0;
+	int cleared = 0;
 	u64 *p;
 
 	if (bb->shift < 0)
@@ -1191,7 +1192,8 @@ static int _badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 	int unacked_badblocks = 0;
 	int acked_badblocks = 0;
 	u64 *p = bb->page;
-	int len, rv;
+	sector_t len;
+	int rv;
 
 re_check:
 	bad.start = s;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.49.0

