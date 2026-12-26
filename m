Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306053;
	b=FZaAw1VIsa7I958FuNhGRUKO73lEFSG2n+tRbSK5B0S9At1gelBN3dKwUOjuOvgFXdus
	 04B1h6+7TFhb3qHTMCAL3y68TnK6hVa9r17/uNazvj/UWIjU9zdZCPwmHPDKEao+kj55m
	 8U7OtayqZ9Hz5pS2VK+RQiL+x0cSvQdc06sY2li06OBkqgfEILIPL0bB//q0qoY4Qok7W
	 SNWC9PGg4EfkQLYMjlgqHSLCqe6Cl+m2rjRs0+C9WR40qskzoRS579D23IaFbhU7BaDwO
	 yzZWexAGVccJzWYpKvKt15CTPOlh4ZjuSL/Id0yFHN1puICQRpZPW9MtR3Uu2Obtw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306053;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=Ywi2UPwJErsBNYB84Uul8M0EEKkBGQ5jMUPhU2TU/JU=;
	b=ig/g3u5Zjh62ogJaycb9kdHDtbfOUzJny6rZ2NGTDBn7K5Agri21nIznjc7EsIhXts4K
	 03dcBl1tNStE8XH1a2VpMaNKV3qPj94msoeXD9LLFpZxiURVwMFg81Ut18hpFnjhNhT0a
	 h9SS+ODb1RDhUUTuDOQZ9RnQ9lSmwsCoT75gE9iWr54N+vpGF745y5YGDixrPfqVbtEnQ
	 XlrA0xP2Au47n8rGRrzbEJGzuzFw4aZhYwm9CHfBAOAdWAqAusBf5MnAkaEs7DWTxMd6u
	 MdVAE8xfX1qenrWRP9/cNhcl2TQLhc0tx/3O8upNo7RThBpnSuVPFN39OwevAIW3CEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=2jWqQH1y;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=HqWMMAba;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27759606A31A
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 17:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27759606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=2jWqQH1y;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=HqWMMAba
DKIM-Signature: a=rsa-sha256; b=2jWqQH1ybuPDCx9SbIkajU4eGcmI0Yr30e9q8g0/3VuQMZZJ2vMcvj4OC1NNMCiMCfcNuroWacfoohKmVi35w002YTwjKdJGDccbnAwsMDIpR4jH3E/Y/T/9dpt094E0YbYfARo6p+R1AxwvuyNWUOP7FDj+49mvNhL6VcjtPXOgQZqnaVGcRWDNAL+pTfwbRSkKA51ETv/Ga6NQay774ZjWsEuio36Vmx2MBXRKeXzgql9Zw3uA7yuCrHT5cDh2/g4W90M5xZk4XVLBVOThsyL0DP/WaKaq1lznTMTC3LH9pVWHF9g5oEvbc3Z87c80opP1Gx0PzKCmBo9raTxxfg==; s=purelymail1; d=atomlin.com; v=1; bh=vqRjhghBMx7TwVJbGr9k6DsjZl3AVtJJoI8mooG/DQU=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=HqWMMAbav9sGe5cfX1HzAmWPNLoX770OGBP4ZVARRrWXD+JkTiUvoG5E4DRsljqVp820zneZ1sbWst7PNuhHcjdGmE+G49yIfVDumYwc6uBSBfvA7g3PoGl/wwdXnfll4rEnjexGTDj1uiFA/b4XWpma3s8B79iQSQ6yYH3EhTQczN0gupVdQabcBlAeQ6SMV6UJ4NhkM4ZSkk8tBkcibj5XsUivyGTRUeQqczJBAMDyoYGXJamAuKCv7YMMwhli9IyTIghBO7BsSX2UYAouiPm7yUjSgq2cR8kIq6LYBi43BMRAq/COr1KyDtYVjBkGJjWfbr6v+8Qd1DIuAM0tUw==; s=purelymail1; d=purelymail.com; v=1; bh=vqRjhghBMx7TwVJbGr9k6DsjZl3AVtJJoI8mooG/DQU=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-block@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1477491324;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 26 Dec 2026 17:27:02 +0000 (UTC)
From: Aaron Tomlin <atomlin@atomlin.com>
To: axboe@kernel.dk
Cc: tom.leiming@gmail.com,
	hare@suse.de,
	dwagner@suse.de,
	emilne@redhat.com,
	frederic@kernel.org,
	marco.crivellari@suse.com,
	tj@kernel.org,
	atomlin@atomlin.com,
	sean@ashe.io,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v6] blk-mq: dispatch kworker to housekeeping CPU when hctx cpumask is empty
Date: Sat, 26 Dec 2026 12:27:01 -0500
Message-ID: <20261226172701.1185552-1-atomlin@atomlin.com>
X-Mailer: git-send-email 2.55.0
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
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Commit a46c27026da1 ("blk-mq: don't schedule block kworker on isolated
CPUs") excluded isolated CPUs from hctx->cpumask to prevent worker
threads from executing block work on isolated CPUs. When all CPUs mapped
to a hardware queue are isolated (i.e. blk_mq_hctx_empty_cpumask(hctx)
evaluates to true), blk_mq_hctx_next_cpu() returns WORK_CPU_UNBOUND with
the intention of offloading execution.

However, kblockd_workqueue is allocated as a per-CPU workqueue
(WQ_PERCPU). When WORK_CPU_UNBOUND is queued on a per-CPU workqueue, the
workqueue core resolves the target CPU via raw_smp_processor_id().
Consequently, if a task executing on a domain-isolated CPU submits I/O
and triggers an asynchronous queue dispatch with zero delay (for
instance, upon hardware queue congestion, tag/resource exhaustion
returning BLK_STS_RESOURCE, or plugging), &hctx->run_work is queued
directly onto the local isolated CPU's worker pool. This schedules the
local per-CPU high-priority kworker (e.g. kworker/6:1H-kblockd) on
the domain-isolated CPU. In real-time environments, an active SCHED_FIFO
workload will starve this SCHED_NORMAL worker and stall hardware
dispatch, while also introducing unwanted latency jitter on
domain-isolated CPUs (e.g. via isolcpus=3Ddomain or an isolated cpuset
partition, including when combined with nohz_full), defeating that
commit's original objective.

Introduce blk_mq_hctx_unbound_cpu() to select an online housekeeping CPU
from housekeeping_cpumask(HK_TYPE_DOMAIN) via
cpumask_any_and_distribute() when executing on an isolated CPU, and
otherwise return WORK_CPU_UNBOUND. Gate the helper behind the static key
housekeeping_overridden under CONFIG_CPU_ISOLATION so that common
configurations without CPU isolation incur zero overhead across
single-queue devices, hardware queues with empty cpumasks, and offline
CPU fallback paths, while non-isolated CPUs preserve local execution
via WORK_CPU_UNBOUND. Guard the slow-path check and cpumask selection
with guard(preempt)() to stabilise smp_processor_id(), satisfy RCU
dereferencing of housekeeping_cpumask(HK_TYPE_DOMAIN), and protect the
per-CPU distribution state.

Fixes: a46c27026da1 ("blk-mq: don't schedule block kworker on isolated CPUs=
")
Cc: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Frederic Weisbecker <frederic@kernel.org>
Cc: Marco Crivellari <marco.crivellari@suse.com>
Cc: stable@vger.kernel.org
Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
---
Note: As Frederic Weisbecker pointed out on v4, workqueue-level support
(WQ_PREFER_PERCPU) is currently in development to handle isolated CPUs
automatically, at which point kblockd_workqueue will be a candidate for
simplification; in the meantime, this provides a minimal fix suitable
for backporting.

Changes since v5:

 - Rebased against block-next/block-7.5

 - Clarified in the commit log that cpu_is_isolated() checks
   HK_TYPE_DOMAIN, so the latency jitter rationale applies to
   domain-isolated CPUs (isolcpus=3Ddomain or an isolated cpuset
   partition, including when combined with nohz_full) rather than
   nohz_full alone (Marco Crivellari)

 - Replaced raw_smp_processor_id() with smp_processor_id() in
   blk_mq_hctx_unbound_cpu() since preemption is already disabled by
   guard(preempt)() (Marco Crivellari)

 - Link to v5: https://lore.kernel.org/all/20261121235203.811792-1-atomlin@=
atomlin.com/

Changes since v4:

 - Rebased against v7.4-rc1

 - Hoisted #ifdef CONFIG_CPU_ISOLATION and
   static_branch_unlikely(&housekeeping_overridden) into
   blk_mq_hctx_unbound_cpu() so blk_mq_hctx_next_cpu() retains a single
   fast-path check and non-isolated configurations avoid any RCU or
   preemption guards across all unbound fallback paths

 - Moved guard(preempt)() ahead of cpu_is_isolated(raw_smp_processor_id())
   to prevent migration between reading the local CPU ID and selecting a
   housekeeping CPU under CONFIG_PREEMPT_RCU, while satisfying
   rcu_dereference_all_check() without a separate guard(rcu)()

 - Consolidated the commit message summary into prose

 - Link to v4: https://lore.kernel.org/lkml/20261022034737.47820-1-atomlin@=
atomlin.com/

Changes since v3:

 - Create companion blktests test case (block/050) to reproduce this issue
   and verify the fix (Daniel Wagner)

 - Gate the single-queue (nr_hw_queues =3D=3D 1) check behind the static ke=
y
   housekeeping_overridden under CONFIG_CPU_ISOLATION to ensure the
   common case without CPU isolation incurs zero overhead on the fast
   path (Jens Axboe)

 - Wrap the evaluation of cpu_is_isolated() inside guard(rcu)() in
   blk_mq_hctx_unbound_cpu() to prevent an RCU lockdep warning and ensure
   safe dereferencing of the housekeeping cpumask while concurrent cpuset
   updates occur

 - Disable preemption via guard(preempt)() around cpumask_any_and_distribut=
e()
   to prevent a preemption warning under CONFIG_PREEMPT_RCU and avoid
   data races when accessing per-CPU distribution state

 - Link to v3: https://lore.kernel.org/all/20261016052203.489760-1-atomlin@=
atomlin.com/

Changes since v2:

 - Query housekeeping_cpumask(HK_TYPE_DOMAIN) instead of HK_TYPE_TIMER
   to align with cpu_is_isolated(), workqueue affinity rules, and cpuset
   isolated partitions

 - Query the housekeeping cpumask under guard(rcu)() to safely handle
   dynamic cpuset updates without lockdep warnings

 - Validate that cpumask_any_and_distribute() returns a valid cpu ID
   before returning, falling back cleanly to WORK_CPU_UNBOUND

 - Link to v2: https://lore.kernel.org/lkml/20261015020225.422107-1-atomlin=
@atomlin.com/

Changes since v1:

 - Introduce the blk_mq_hctx_unbound_cpu() helper to steer deferred work
   to an online housekeeping CPU only when executing on an isolated
   core, preserving WORK_CPU_UNBOUND and local cache locality for
   housekeeping cores

 - Apply blk_mq_hctx_unbound_cpu() across all unbound fallback paths in
   blk_mq_hctx_next_cpu(), comprehensively covering single-queue devices
   (nr_hw_queues =3D=3D 1), empty hardware queue cpumasks, and the offline
   CPU fallback path.

 - Elaborate in the commit log on the triggers for asynchronous queue
   dispatch (e.g. tag exhaustion, BLK_STS_RESOURCE backpressure, and
   plugging) and the SCHED_FIFO worker starvation hazard on isolated
   cores

 - Link to v1: https://lore.kernel.org/lkml/20261012012905.267920-1-atomlin=
@atomlin.com/
---
 block/blk-mq.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 7fc29ee5e1ec..e16a3f9ca0dd 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -2312,6 +2312,25 @@ static bool blk_mq_hctx_empty_cpumask(struct blk_mq_=
hw_ctx *hctx)
         return hctx->next_cpu >=3D nr_cpu_ids;
 }
=20
+static inline int blk_mq_hctx_unbound_cpu(void)
+{
+#ifdef CONFIG_CPU_ISOLATION
+=09if (static_branch_unlikely(&housekeeping_overridden)) {
+=09=09int cpu;
+
+=09=09guard(preempt)();
+=09=09if (!cpu_is_isolated(smp_processor_id()))
+=09=09=09return WORK_CPU_UNBOUND;
+
+=09=09cpu =3D cpumask_any_and_distribute(housekeeping_cpumask(HK_TYPE_DOMA=
IN),
+=09=09=09=09=09=09 cpu_online_mask);
+=09=09if (cpu < nr_cpu_ids)
+=09=09=09return cpu;
+=09}
+#endif
+=09return WORK_CPU_UNBOUND;
+}
+
 /*
  * It'd be great if the workqueue API had a way to pass
  * in a mask and had some smarts for more clever placement.
@@ -2325,7 +2344,7 @@ static int blk_mq_hctx_next_cpu(struct blk_mq_hw_ctx =
*hctx)
=20
 =09/* Switch to unbound if no allowable CPUs in this hctx */
 =09if (hctx->queue->nr_hw_queues =3D=3D 1 || blk_mq_hctx_empty_cpumask(hct=
x))
-=09=09return WORK_CPU_UNBOUND;
+=09=09return blk_mq_hctx_unbound_cpu();
=20
 =09if (--hctx->next_cpu_batch <=3D 0) {
 select_cpu:
@@ -2352,7 +2371,7 @@ static int blk_mq_hctx_next_cpu(struct blk_mq_hw_ctx =
*hctx)
 =09=09 */
 =09=09hctx->next_cpu =3D next_cpu;
 =09=09hctx->next_cpu_batch =3D 1;
-=09=09return WORK_CPU_UNBOUND;
+=09=09return blk_mq_hctx_unbound_cpu();
 =09}
=20
 =09hctx->next_cpu =3D next_cpu;
--=20
2.55.0

