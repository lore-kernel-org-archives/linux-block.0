Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045649;
	b=F0NGUr8sl+SegTgTW5uMJsOohAcyxZO8YB2S/fZMHczdDgjYentlKL15sR/kCcmxItPq
	 f3ZqE539Mv6iU3sY89JWPoFtQtngJrUQ/dySNGbfWcBedSm7dsqoKilKjX3++HrvxVC9A
	 KnztAwwiSf0+c8wlU4dCmCZ27ZiiH7R8fW6vrjZkiO07L1PNPktYwSKRlchMW4litHSzL
	 /cJKMLKn040CSeuTku6GDl8KYCHsgI/imyrJD8hdKUGKjAJEyt+4JbhoQ3Q0z2Oa0GfBl
	 ONtJTeGSLhOK3O0ylF2ludjuNhD1UH4WblR8g7xdXMY085F/AvC2+4+Jx4j08YaBB0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WPBRKgz6fO4PB1pzROzuivXx/KoYUhwg71YfIXWvdhM=;
	b=U1tOoG4Xa3leLXOqMZGggGS1qexbuIlbl+oeQSH5I6WRuzw3k7sPMXiuk7bzH8izpXf1
	 eWnlIuqEtMWtxgKMYOAP+M0oaMN7Gm5Bws7+YKDUCiovo1ab83rrtALa9Nov6nHnodZYr
	 8jcfNSKHcn3YBm0wcKvN7aNd5zjXjeujMZoE5nBCYwNmhTReuO4omD0/4jE7OFAYyxx62
	 Vtg63fM2Pw2bIJ7LYWqok17FYa9P3FPsaTgFjD0aQusCG2ZV9Twb60B0oMmRqbS+EZ1L7
	 bEVxPdLVU5tIC5LBd3nnS2b7zB9a83gyFB6QYhvjD0/qYO06mWyo/h2WW+9IqB8j6OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUOFzrEP;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647F4606A320
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 13:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647F4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUOFzrEP
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a06e79e152so4996605b3a.0
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 05:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045649; x=1796650449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPBRKgz6fO4PB1pzROzuivXx/KoYUhwg71YfIXWvdhM=;
        b=gUOFzrEPDneMX9SsW82XhfmNJ74Rl+b7qkAXGaiIMncf6NiM0oCMEXRMaz5c5QPOKY
         K4YRcPKaEi734Oww+QSFexpbUzoKA60+bwOYL+m+QI4d95FTjgOM29rfBqUu88GoEq4I
         7YJBOY4RdbFM0lzz8Gw3dbGRneFBylcmV6u+aZSD++4kPXPF1wmHr9mZxhOzUjV6Gzl9
         q4l8jdpBt95TNrHM8fpe1JOwcgGrbpRxfkxzKLBydRhpKlTqaMTHqvnZtkse208KTG3q
         U+MO+Zy3/caMVqsmg3+jnPYW42sGLgJRHcJRsKunTz0hjADt944tWy1RA0Zl9vx3k82r
         ud1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045649; x=1796650449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPBRKgz6fO4PB1pzROzuivXx/KoYUhwg71YfIXWvdhM=;
        b=pZJ9ihjsXxtgmsB3qFzoKIwfG5QpBn2a4uPg8+j4AoAkNjLQAfK2A3DEwz7ypYMHEt
         w7ttUbWN9ro7gQ9k1hH9GB3v8EC8+vs0Q+DIhgMBeQr9La5cHlUD0eORvobCtVbS92cb
         5nOx6BMvscizGVFS1yB8MyneqVXzKtAVb6oLMeGz0Q5AHdTUcvbncikX25B+devSPtVb
         AY2Nd/bq2PNIT3gEiyEdr5KSZOAzGtGs0tarJNQA+COomsMNH4kJepajjwiV29oi+B+U
         mm6QimCdXZN0Eb+vsATkNOlW+DCrfCjj8d9Q5n1RCL360gnnFs8RNTMnrXw1r+A7Dh7Z
         QgkA==
X-Forwarded-Encrypted: i=1; AL+hErGeyD0ErEc9LIsdxQbJbJNVkpKdrJedILvn34gv1crqoEUJlDaG4pXL89werVrRWHj11739LnUF+lPAAw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/cwD/1B9dlG+36b8INfo7BlxD3rNEVtvruapc4fcBOvjZw1S8G
	ys17CNcjufeFF01gocvQVhVfLMFzovuY0FcdTIgLospldBKDjgdy1pyW6Qt57Q==
X-Gm-Gg: AZFdTZc1xJUPI8HDnymRa+jDzL5v69Z9HzNwGRG8RRNon+WZwYrKKOk7LEM7RW5cZ5b
	Lnv6B5WKRtlTIovutSe2s6+m5Ql3GQIlTh3m1WweRqA7XdBi90FR96faKSLVcKig/RPH85jmjmI
	79YbYTSx5zw2NDLKhmaxgW5OfpYhi23bLPa8dbR4TTJKg2dPGrLFawyZ8gcJcuSyxStiR2P2FI6
	VuVd0FJk5n/wwjZOPihwT422DKB4jLuLU22mtrwBLgT9E6f+mSA04BZMc4sBez5S/Mdd5koKgl9
	GYQBXkc1tWhd/YChtn0uyYaufYLNFIzPN8OjK/d2RBjBeLn7pvCBWClDJa2ZPolhJk7IhmDW7G0
	9vqRjbrdxBaD87KlUInmPjRoq83k114pmDuoP9MLvk1ZHVdS79ntCgBCgR1P4+hDeOIQZ47TZHj
	nlaqVeqXlBLNPR3hpPc5F2r7v/DkW643hWH/vEEf6HtNsqrrFOYci8/sY9zC0BQvVxtd2SkNo2A
	O3pzpgeEp629XZr2C0gyXeYhkS22Aa9A6n95h120480t+JsT1fi/29y12TKHhx9JNkS4NFB5evh
	AMmB3Xh9583k3tRbM8lzrByh2x6jE2i4y3uBwadP9KA1VkYU8huo9F8/xWvXbJOMz2okvLgSejK
	pnl+1V9rnfcF+O10jDV3U3YGnLn8BytLAhxzlIrwvE25EzgWN10JCG5lw
X-Received: by 2002:a05:6a00:4513:b0:898:efb4:ec4 with SMTP id d2e1a72fcca58-8c87d51890amr28637581b3a.55.1796045648705;
        Mon, 30 Nov 2026 05:34:08 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm17568584b3a.48.2026.11.30.05.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:34:08 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>
Subject: [PATCH] blk-cgroup: publish delay before enabling throttling
Date: Mon, 30 Nov 2026 21:34:03 +0800
Message-Id: <20261130133403.3789095-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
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

blkcg_set_delay() sets blkg->use_delay to -1 before storing
blkg->delay_nsec, so another CPU can see throttling enabled with a zero
or stale delay:

  // Initially: use_delay == 0, delay_nsec == 0

  CPU 0                               CPU 1
  -----                               -----
  // blkcg_set_delay()                // blkcg_maybe_throttle_blkg()
  atomic_try_cmpxchg(&blkg->use_delay,
                     &old, -1);
                                      use_delay =
                                        atomic_read(&blkg->use_delay);
                                        // sees -1
                                      this_delay =
                                        atomic64_read(&blkg->delay_nsec);
                                        // sees 0, skips throttling
  atomic64_set(&blkg->delay_nsec,
               delay);

Store delay_nsec before enabling use_delay, and pair
atomic_try_cmpxchg() with atomic_read_acquire(&blkg->use_delay) in
blkcg_maybe_throttle_blkg() so the delay_nsec load is ordered after the
use_delay check.

Fixes: 54c52e10dc9b ("blk-iocost: switch to fixed non-auto-decaying use_delay")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
Found by auditing atomic operations used for synchronization.
A similar fix can be found in 6df8e84aa6b5.
---
 block/blk-cgroup.c | 3 ++-
 block/blk-cgroup.h | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 5b7a32293dc6..cf0a85a821d7 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -1944,7 +1944,8 @@ static void blkcg_maybe_throttle_blkg(struct blkcg_gq *blkg, bool use_memdelay)
 	int tok;
 
 	while (blkg->parent) {
-		int use_delay = atomic_read(&blkg->use_delay);
+		/* Pairs with atomic_try_cmpxchg() in blkcg_set_delay(). */
+		int use_delay = atomic_read_acquire(&blkg->use_delay);
 
 		if (use_delay) {
 			u64 this_delay;
diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 1fd60cb4157c..a0b092cdd2fd 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -437,11 +437,11 @@ static inline void blkcg_set_delay(struct blkcg_gq *blkg, u64 delay)
 {
 	int old = atomic_read(&blkg->use_delay);
 
+	atomic64_set(&blkg->delay_nsec, delay);
+
 	/* We only want 1 person setting the congestion count for this blkg. */
 	if (!old && atomic_try_cmpxchg(&blkg->use_delay, &old, -1))
 		blkcg_inc_congestion_count(blkg->blkcg);
-
-	atomic64_set(&blkg->delay_nsec, delay);
 }
 
 /**

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.34.1


