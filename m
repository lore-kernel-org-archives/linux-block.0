Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263269;
	b=aV4B3VFdevsW+V22NDz4wtEC4hR5WTp/4AwSZv7eS02RWKvSH7PuntqKZglY4g0xjHOF
	 0CqrxYDOPIbsgrDp/dScJ1ohQ4RIgy7D+Tt521E6G8DjSkqMRZYv27gPfEvVOTkgdpi2c
	 /5zFvTAS990xztmEJghL88dfTZynWMeCdvgz3DesB69Wsv/rTzP9tFPrWG9pkpgZ86NrO
	 1hroyNEJcWTam/qv/2IJyKplJPCw8232RBvQU80YYDLuCXF1AmBroPsFy9T4PLxpA20Ea
	 eAMi08VuBY8JPqJAnUUsNSgM5O7VBbXMFTVWLluWB4e7Umm6Qrh6Hq18YUbEat+SXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bbcZ9rpjYe2qFvKJYhw70zYzuJveHG0ChrzeElNgNiA=;
	b=CBM/THQ+QmRNGKcfFaur7IVA2hJh4FpuMfCTxmnyN/TZWP2B4wDMv+3KIee5Dm8vf+rD
	 iD2kyrGqLwvSPRAvWqeu+ORay7TwzG6Xth2xRo15DxpsFyFPYu7+3GGkxKmJyDFPoAwz/
	 0nOpZTsgdH2ME8EkeeSUdMQF9D+50e+BzIits3RmVaVltKa1iGi4QwixVDTZuuLtttosD
	 P1e1DgLRVS8L5mM84n6p93+BqHjXGlI+SSNBSjC1xBUA5KJL+ZjsKLxsKdBoUtA6UKBra
	 N7hS+sThFhaSP0R8JRrUtLgzQe8cXtcyxjkVArdWbPEj/13zalVxvCCnoZ34vCOTHTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=jrBUD2f1;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A3A606A335
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A3A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=jrBUD2f1
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXN4MsYzlfl7X;
	Thu,  3 Dec 2026 02:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263264; x=1798855265; bh=bbcZ9
	rpjYe2qFvKJYhw70zYzuJveHG0ChrzeElNgNiA=; b=jrBUD2f10jvstFYsxdCc+
	jTByJNv5ZHxUkDNbsMHP+G9UpCM5MDC/eX+A5JCtlKGW1W4oL3f46XXaxjnl2ZUf
	HX+7taLCMECJN8bdYYshaJAn6OEc99WkNeV3qOR/Jf6qmA7XJ7R5VGPt6ZQdwg3f
	/qKtbnV+VBphhSdWpGRvfehk5m1rsrx73kMm3cKODIKcJzy52aJXM3oZ4F836tr1
	4gaGf68OZjBXTa1UJyG1f2LHcxuufXxSkSbs+RAXQ6/8LSRsM0A4QSuKORLi1rPe
	zbBtE3efH2+tgCT89dftrwt7lOfStMGf0JcgFHHm/zim2hIfyVUGBcTvGhGT+UYO
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id AKzoMedRq508; Thu,  3 Dec 2026 02:01:04 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXJ2GxyzlfvqQ;
	Thu,  3 Dec 2026 02:01:04 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 20/52] blk-iocost: Annotate struct ioc fields protected by ioc->lock
Date: Wed,  2 Dec 2026 17:59:43 -0800
Message-ID: <a542987deb343361c9b8a18af68a5cb141987b05.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Add __guarded_by(&lock) annotations to the members of struct ioc that
are only accessed with ioc->lock held: vrate_min, vrate_max, the active
iocg list, the running state, the vtime error accumulator, the
weights_updated flag, the debt forgiveness state, the autop state and
the user_qos_params / user_cost_model flags. This allows Clang's context
analysis to verify that these members are only accessed with ioc->lock
held.

Annotate ioc_autop_idx(), ioc_start_period() and
hweight_after_donation() with __must_hold(&ioc->lock) since all their
callers hold ioc->lock. Use scoped_guard(spinlock_init) for the
initialization of the guarded members in blk_iocost_init().

The remaining unannotated members are read without holding ioc->lock,
e.g. from the issue path, from tracepoints or under the period
seqcount.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-iocost.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/block/blk-iocost.c b/block/blk-iocost.c
index 6d348df003a4..a66fe7e75df4 100644
--- a/block/blk-iocost.c
+++ b/block/blk-iocost.c
@@ -415,18 +415,18 @@ struct ioc {
 	struct ioc_margins		margins;
 	u32				period_us;
 	u32				timer_slack_ns;
-	u64				vrate_min;
-	u64				vrate_max;
+	u64				vrate_min __guarded_by(&lock);
+	u64				vrate_max __guarded_by(&lock);
=20
 	spinlock_t			lock;
 	struct timer_list		timer;
-	struct list_head		active_iocgs;	/* active cgroups */
+	struct list_head		active_iocgs __guarded_by(&lock); /* active cgroups *=
/
 	struct ioc_pcpu_stat __percpu	*pcpu_stat;
=20
-	enum ioc_running		running;
+	enum ioc_running		running __guarded_by(&lock);
 	atomic64_t			vtime_rate;
 	u64				vtime_base_rate;
-	s64				vtime_err;
+	s64				vtime_err __guarded_by(&lock);
=20
 	seqcount_spinlock_t		period_seqcount;
 	u64				period_at;	/* wallclock starttime */
@@ -435,19 +435,19 @@ struct ioc {
 	atomic64_t			cur_period;	/* inc'd each period */
 	int				busy_level;	/* saturation history */
=20
-	bool				weights_updated;
+	bool				weights_updated __guarded_by(&lock);
 	atomic_t			hweight_gen;	/* for lazy hweights */
=20
 	/* debt forgivness */
-	u64				dfgv_period_at;
-	u64				dfgv_period_rem;
-	u64				dfgv_usage_us_sum;
-
-	u64				autop_too_fast_at;
-	u64				autop_too_slow_at;
-	int				autop_idx;
-	bool				user_qos_params:1;
-	bool				user_cost_model:1;
+	u64				dfgv_period_at __guarded_by(&lock);
+	u64				dfgv_period_rem __guarded_by(&lock);
+	u64				dfgv_usage_us_sum __guarded_by(&lock);
+
+	u64				autop_too_fast_at __guarded_by(&lock);
+	u64				autop_too_slow_at __guarded_by(&lock);
+	int				autop_idx __guarded_by(&lock);
+	bool				user_qos_params:1 __guarded_by(&lock);
+	bool				user_cost_model:1 __guarded_by(&lock);
 };
=20
 struct iocg_pcpu_stat {
@@ -840,6 +840,7 @@ static void ioc_refresh_period_us(struct ioc *ioc)
  *  the init path.
  */
 static int ioc_autop_idx(struct ioc *ioc, struct gendisk *disk)
+	__must_hold(&ioc->lock)
 {
 	int idx =3D ioc->autop_idx;
 	const struct ioc_params *p =3D &autop[idx];
@@ -1107,6 +1108,7 @@ static void ioc_now(struct ioc *ioc, struct ioc_now=
 *now)
 }
=20
 static void ioc_start_period(struct ioc *ioc, struct ioc_now *now)
+	__must_hold(&ioc->lock)
 {
 	WARN_ON_ONCE(ioc->running !=3D IOC_RUNNING);
=20
@@ -1826,6 +1828,7 @@ static void iocg_flush_stat(struct list_head *targe=
t_iocgs, struct ioc_now *now)
 static u32 hweight_after_donation(struct ioc *ioc, struct ioc_gq *iocg,
 				  u32 old_hwi, u32 hwm, u32 usage,
 				  struct ioc_now *now)
+	__must_hold(&ioc->lock)
 {
 	u64 vtime =3D atomic64_read(&iocg->vtime);
 	s64 excess, delta, target, new_hwi;
@@ -3048,11 +3051,11 @@ static int blk_iocost_init(struct gendisk *disk)
 		local64_set(&ccs->rq_wait_ns, 0);
 	}
=20
-	spin_lock_init(&ioc->lock);
 	timer_setup(&ioc->timer, ioc_timer_fn, 0);
-	INIT_LIST_HEAD(&ioc->active_iocgs);
-
-	ioc->running =3D IOC_IDLE;
+	scoped_guard(spinlock_init, &ioc->lock) {
+		INIT_LIST_HEAD(&ioc->active_iocgs);
+		ioc->running =3D IOC_IDLE;
+	}
 	ioc->vtime_base_rate =3D VTIME_PER_USEC;
 	atomic64_set(&ioc->vtime_rate, VTIME_PER_USEC);
 	seqcount_spinlock_init(&ioc->period_seqcount, &ioc->lock);
