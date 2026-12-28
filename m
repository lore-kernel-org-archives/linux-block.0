Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466086;
	b=IrwojlEMMFWVeRy/n3x2l49YXwVn5wptqTwafPuvwUPfKJk9gLo8wQbWQkIOryJxnxd4
	 heSxtpMkKkDahbrm2NtUGRDu5eFHUCuWe+emOaKcJQ7LO0QYsEHEKpC2FIbWRqOd0T/0P
	 uRiYGrK+p11jFdihNAX4oDr9swcFKNWXnjRDcIZzSttNYBAi3CTpp4tTKxQmyfXGLEqbk
	 jeDm6xwebBZAwEXmBmVLA7RRlgUZotwnUfpPybSG9A63aN6JacMl+1DlJqjbJf46Fxj3p
	 giKeXeyfRmEPajL1Bzi1o9/CAx1E2LyUsV3/PKAdxwnJ4pjtVcbqBah5fOF6KoW9ytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BUFOGC1mhkHxWSu/2BgMN1uwzInoPDXp7oZLPhU4eN8=;
	b=UnyrzTn2RqSD2166n896t4ow12WRiaYxgXYPSi/PlS0XO5kb7VadWmT2R5yWRC2tYFIw
	 BVMpDtzr0b5kvgh6u2RL/dxcH8byZDCCPJw4+SiJwfI4Uj4qimJIE1RXrM+yvjg6JYhHp
	 xJbRuZPi10LsBRJAMMBrlwKVPKM9Lj2jOMErl4aQdWroC1Z3JhOVlUZI4kcCi+9Xv6Dii
	 Skvw6v4csVgj7HhaDm5ZYRY2bajzso2owJZgO7su2QVUQLGSXEhH3sCcDU6boFrpIOC9V
	 u64xp3EbO6o6oUKx7l1YcHv9sw9F9tx8TGAr/caLSwTJLwQqQqCgD756Xpw4tNoIhbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDXV4XCu;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264DB606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264DB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDXV4XCu
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8664d69383eso3812251a34.3
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466084; x=1799070884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BUFOGC1mhkHxWSu/2BgMN1uwzInoPDXp7oZLPhU4eN8=;
        b=eDXV4XCuDyrk3lhPKzl/czXq6UBKjkpEMwKtzDsAm0CmlxWAMdo47k1NoVOHlvUQiS
         y/RI4VQO3awj3mDySGf2VXhgu/Q0rb/I/SumspUd1dzYnOvictbVOgn2QIUAJbbOf6W3
         y0wpQDuqcz8QgislD0L04uh6+GK2IrbcEC1b6QQsZxGTTt/PnoH6060HkSgvDH8d66S5
         xlS0KT0r0tGKAhS3Gt75tyWmjQ3YPx4ZcX6ppWG2NMprQsg3OTCF0NbiW523JjCLkQj+
         z+93EmlmjF6/cVr8xTm803UCjyJ+n0TP259VUkqnLc4tol8n6s9j32NxjaQDHsJuXpZd
         vfuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466084; x=1799070884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BUFOGC1mhkHxWSu/2BgMN1uwzInoPDXp7oZLPhU4eN8=;
        b=BCPWM35fZxNGzv144lusMCjfkd4h0gibMeNYdwykO7PbWxkQo+XW1ew8Y/bk90EYx0
         IGlDak2fDREYVhAuKKFsb542+xt2osaqBxNj2v+uKS1uT80LbjOcfjD2o4IimG7ptMhk
         KZKbH98zwOL+IFfRXTF7sBHBHTk4TKZJfmM1UkCFLd33mr1l8xdVNVwz7wgadkzqoiHJ
         rcgd6c6i65SGGDs9a5Tyu3scEoXlFXaama2vbgFltLFMnpjwjleZCbyJDA75BvMb9CCx
         cPRN8ih2FGlDAvRY3gQQJFzWnpPLoK/jU9jSDIBEhtLkMs+VUNPNyYjYy0sQ75663lG/
         bShw==
X-Forwarded-Encrypted: i=1; AL+hErHqTS7LWCERQWz3OzWA1ui3W8l79+cEGzer6TzxBIT4dSzZx7cR8MtcSsyBdJvvl9ydxRXQF63ATPjJ5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTGB9ioKQ3BU+NKDbfaWszWrESj+vqbEenYrTIclb+4JA5FxW6
	/4j+B+hb5RpYzSpLVAHKU1ZSz5Imr8n4ILPp6hqkA0JwXZ6ZCw1FIu3h
X-Gm-Gg: AZFdTZee1eYv2jzVixCctuCoawN+2tShUYrHrLYqAUJceIp0VK6TMKDgzQQeIUpyIhQ
	mH+lLPUhucgMIiUaQc/7korCQnSLZ2WKKvUm8GSN6m4OKnKifQif7VRedCa/y3DGtjqMc/fIbrH
	dcK/6VdyLhJ4lfMPuTbXu2nhLgytDhuD1NN7LgdmlkHGyOXM6SOjE2HG8N3aMZunUNNIxjAWnjW
	PX3yqD29bOmH2NsbJ7+60BzUI+MDJuVWDMMORQr+tTBxNY0xGuG0HN5FMGNTuP65fyNGd5nWTs4
	i7nsRKxycnpsF68S6n+1/wpUzI+5MPRzU41dNh0W++45LQQL6CCHEx45h7/UFe/bUQawMu437Rp
	2rKi2E9beFPs2eryToRjts9tKQeyIbKtzwXUaUnDbniv9O494WS88G+LE53FHIZtzmnd1J8XJBV
	eJY4E8M4zb7d3Div5n3Ry/NmFfIF8bes7dsyVt4M+lRzVBofiDOwJJZAtxbDRDt0UXgUEAFskLh
	FVPNC/YGSkyo5aV13wl8hCOWqFZEd5I/pFpp/UY5ZcRAeXjBH/B6HGVmKDIUHvt8y00HiJ7qgbu
	qjXpuynuWI7SATuOShoiyVuNYJPhoHueqJFqPbkAIIklMJwgHNVpYFOwL63D9ylCCpHIgrMfOsJ
	MFKqHGUeUC5kYWB2WpGnZF9D1PW+j22VAJoG6q91IRDr+GkGeOFGAnwfGugmrkF0iM3sJVxl/ox
	KukUxM4R8GJNVd+naO0p8jdA6ZNBa+drHxyDpLUOBLkS0ds5eG/LjP76kum18W
X-Received: by 2002:a05:6808:1a25:b0:595:972d:50b with SMTP id 5614622812f47-595972d078dmr7860b6e.45.1798466084124;
        Mon, 28 Dec 2026 05:54:44 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:43 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 14/15] ublk: don't skip a completed flush data request in ublk_cancel_cmd()
Date: Mon, 28 Dec 2026 21:53:22 +0800
Message-ID: <20261228135323.3014430-15-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

[ Upstream commit a302f0c1a03d626d07a5058f6493350ad47f563e ]

ublk_cancel_cmd() doesn't cancel a command whose request is started,
because task work may be queued for it. A flush data request stays
started after ublk ends it, while it waits for its post-flush, and
ublk server can fetch its tag again meanwhile. The cancel callback
then skips that command each time io_uring retries.

So killing ublk server while emulated FUA writes are running hangs for
ever: the commands of these tags are never canceled, ublk char device
isn't released, the requests owned by the dead server aren't aborted,
and the post-flush isn't issued while flush data requests are in
flight:

  kublk add -t loop -q 2 -d 16 -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=fua --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=30 &
  sleep 1.5
  kill -9 <pid of ublk server>

No task work can be queued for a request which ublk has ended, and
such a request is MQ_RQ_COMPLETE since the previous patch. Skip the
command only if its request is in flight.

Fixes: f40139fde527 ("ublk: fix race between io_uring_cmd_complete_in_task and ublk_cancel_cmd")
Cc: stable@vger.kernel.org
Reported-by: Jens Axboe <axboe@kernel.dk>
Closes: https://lore.kernel.org/linux-block/50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/9172bc9fe8c44aecff68be1e6528be57c880ee58.1797605771.git.tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index bcfe09372369..c5f598b9ec0e 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1628,17 +1628,20 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, unsigned tag,
 		return;
 
 	/*
-	 * Don't try to cancel this command if the request is started for
+	 * Don't try to cancel this command if the request is in flight for
 	 * avoiding race between io_uring_cmd_done() and
 	 * io_uring_cmd_complete_in_task().
 	 *
-	 * Either the started request will be aborted via __ublk_abort_rq(),
-	 * then this uring_cmd is canceled next time, or it will be done in
+	 * Either the request will be aborted via __ublk_abort_rq(), then
+	 * this uring_cmd is canceled next time, or it will be done in
 	 * task work function ublk_dispatch_req() because io_uring guarantees
 	 * that ublk_dispatch_req() is always called
+	 *
+	 * A completed request isn't in the way: ublk has ended it, and it
+	 * may wait for a post-flush while this command is fetched again.
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_request_started(req) && req->tag == tag)
+	if (req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT && req->tag == tag)
 		return;
 
 	spin_lock(&ubq->cancel_lock);
-- 
2.56.1

