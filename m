Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976070;
	b=5gdnIqER9KrRJ4YG8u9l6cUmUsRbKCHERNru6hnEeROgRYz0hHJW/tDXTuLE8tSYvrgV
	 ir8VOSzxXyp7eG7OYaUqGymEtmcUY1nYJ8mfDpZRRLMfCI/Et5+emC/KPdJKuAJurw/Q6
	 EhOm05eI0StNOcOiGgWmPukQ2k5sqfw14/PYxPZe/jDMOiNknOHpR3fkBPlRo8ri4SKvL
	 KJRvaQkxv1vMkTqLb+PAdLd8HFy+C9TuAXIVgp/T3biJboKzTdQjXtZxqCiuvnjGaaVVj
	 Hj+QCmf+bGGguBMNeIbWU0Oa5Hf00R+Z6aITISjbPxgyuZUQFStg4X2LBobW8uozuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976070;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jufprPsnaLGjDANd+VO7q2HbQewKL9D2b52yOnTglVc=;
	b=x6O96UWmeRTDekJZGKIaw3+y5jm83vQZr6s0EAAkzsoKbkgqwHraIx8c4eSPyBBjKLwa
	 LtowhKRYnVOpPNCm8t3vBePFYVe+BvUmD9dDgDQqjlr5dqTFe3kcbshPe3kmUWFe1N4MK
	 piPRFQCx7Qq3TRpgXBKVWv58SxI+OmKF9NHr7+xs6qpwSYyP13gwOs5XGSwcT5DoBDCOt
	 lN4lhVf1R7YQ7Xoyw7cXkBewHdSVz7lmjqEr99FpNqzdvEUwCAEOORpelOW5cge3WB1Xy
	 8yC2P7q1LHG+hT9WFNRoFD41jLSmyCq7uwbH0oohp9NQ+RekSe57QFJpYCO1PmWrE8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=KvsokS68;
	arc=none smtp.remote-ip=109.224.244.31
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch [109.224.244.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE83A606A32F
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE83A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=KvsokS68
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796976067; x=1797235267;
	bh=jufprPsnaLGjDANd+VO7q2HbQewKL9D2b52yOnTglVc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KvsokS68/yfPP/UlJhojml8uwLpdfxldebP6P0NRju0MkYbYW7u0fGUuvCUltH8Kq
	 rMyTh/tL9RUs25/umiv6BKpFbUEr7lcTBaEU/JmecoNuNM+B4hkB0wE0GTycoVM1yg
	 V1Qhi1bI7DWsJJPicO43RrEngZSsgAPyZcMtrxiQTBv9pJ697p8T75vJ9rAibI18LB
	 IyTDyaEVVmLKmOXiwLqFYtLzassLYqGmz3YXoHp34ZqqU/QTng9fllU2YlqNSQ3wlU
	 YcEmzGYIeOczdefjjYy6U/F4Vovb7N6lvHUb0ftGL2jQrvNob/LgOknN37QYLb+VPr
	 Yb1ygYYCL3RIg==
Date: Fri, 11 Dec 2026 08:00:58 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jiri Kosina <jikos@kernel.org>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 2/2] xen-blkback: don't wake up idle ring threads every 100 ms
Message-ID: <179697602708.1478284.2095028812104724264@proton.me>
In-Reply-To: <179697602708.1478284.7239849330416841768@proton.me>
References: <179697602708.1478284.7239849330416841768@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 46c7265fd63ab04225e43da87579afd54f49e6bd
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

Every blkback ring thread waits for requests with a 100 ms timeout
(LRU_INTERVAL) so that it can purge persistent grants, trim its free page
pool and notice a resize of the backing device.  An idle ring therefore
wakes up about 10 times per second even when there is nothing to do.
A dom0 serving a desktop with many guests has one such thread per ring:
guests x disks x queues (a 4 vCPU guest with 4 disks alone has 16), i.e.
hundreds of timer wakeups and remote-wakeup IPIs per second.

Only do the periodic housekeeping while it can have an effect:

 - While requests are in flight, purge work is pending, the free page
   pool is above max_buffer_pages, a memory-pressure squeeze is active,
   the grant tree is above max_persistent_grants or overflowed, or
   log_stats is set, keep the LRU_INTERVAL timeout, as before.
 - Otherwise, if unused persistent grants remain and they can expire,
   sleep until the oldest one expires (as computed by
   purge_persistent_gnt() while it already walks the tree), but not before
   the next purge is allowed.  Timer wheel timeouts expire up to 1/8 late,
   so sleep at most 7/8 of the remaining time and look again.  Unused
   grants are still unmapped within one LRU_INTERVAL of their expiry, plus
   the same timer rounding (up to ~8 ms) as stock, and the purge still
   runs at most once per LRU_INTERVAL; it just runs a few times per expiry
   instead of all the time.  The purge check is now time_after_eq(), the
   test xen_blkif_sleep_time() uses for "due", so purges can be 100
   jiffies apart instead of 101: about 1% more tree walks on a ring that
   never sleeps at HZ=3D1000 (10% at HZ=3D100).
 - Otherwise sleep for as long as possible.  The limit is MAX_JIFFY_OFFSET
   rather than MAX_SCHEDULE_TIMEOUT: on 32-bit, a ring idle for more than
   LONG_MAX jiffies (24.8 days at HZ=3D1000) would otherwise find next_lru
   in the future and not purge for up to as long again.

Things that used to be noticed by the periodic wakeup now wake the
threads explicitly:

 - reclaim_memory() (memory pressure) kicks rings whose free page pool is
   not empty, so the squeeze is applied promptly even on idle rings
   (before, an idle ring saw the 10 ms squeeze window only by chance).
 - Writing max_buffer_pages, max_persistent_grants,
   persistent_grant_unused_seconds or log_stats kicks all rings, so that
   e.g. lowering the grant timeout still takes effect on idle rings.
 - Online resize of the backing device is detected by one delayed work
   that polls the size of all VBDs every 100 ms and kicks all rings of a
   VBD whose size changed; the resize itself is still done by the ring
   threads.  The interval is kept because toolstacks rely on the backend
   noticing a resize without guest I/O: Qubes OS extends the LV and then
   runs a guest service that reads the disk through the page cache and
   grows the filesystem.  This leaves 10 wakeups per second for the whole
   backend instead of 10 per ring.  As all rings of the VBD are kicked,
   each of them may write the new size to xenstore, as can happen today
   when the rings race.  If no ring thread can do the resize because
   bogus requests halted them, the poll kicks them every 100 ms until the
   frontend reconnects; each kick is a flag write and an empty wake_up().

A kick sets a flag and wakes the thread.  A full barrier before setting
and after clearing the flag makes sure that a kick sent while the thread
handles the previous one is not lost (this is the "R" pattern of
tools/memory-model, which needs smp_mb() on both sides).

The size poll, the parameter hook and reclaim_memory() look at the rings
of any VBD under rings_lock, so xen_blkif_alloc_rings() now initialises
the rings before publishing them; before, the array was published first
and its wait queues initialised afterwards.  vbd->size and
buffer_squeeze_end are now accessed with READ_ONCE()/WRITE_ONCE() where
they are shared, the sleep time is computed from a single read of
jiffies, and the unused grant timeout is converted to jiffies by one
helper, with a 64-bit multiplication clamped to MAX_JIFFY_OFFSET
(HZ * persistent_grant_unused_seconds is an unsigned int product and
can wrap).

As the thread may now sleep for a very long time, wait in a freezable
state so that it can still be frozen for system suspend.

An AI coding assistant wrote this patch and its description.
---
Not signed off: see the cover letter.

 drivers/block/xen-blkback/blkback.c | 174 +++++++++++++++++++++++++---
 drivers/block/xen-blkback/common.h  |   9 ++
 drivers/block/xen-blkback/xenbus.c  | 117 +++++++++++++++++--
 3 files changed, 272 insertions(+), 28 deletions(-)

diff --git a/drivers/block/xen-blkback/blkback.c b/drivers/block/xen-blkbac=
k/blkback.c
index af980407845c..1049a5d6ad02 100644
--- a/drivers/block/xen-blkback/blkback.c
+++ b/drivers/block/xen-blkback/blkback.c
@@ -52,6 +52,40 @@
 #include <xen/grant_table.h>
 #include "common.h"
=20
+/*
+ * Idle ring threads do not wake up periodically, so tell them when one of=
 the
+ * housekeeping parameters below changes, to keep it effective at once.
+ */
+static int xen_blkif_set_int_param(const char *val,
+=09=09=09=09   const struct kernel_param *kp)
+{
+=09int ret =3D param_set_int(val, kp);
+
+=09if (!ret)
+=09=09xen_blkif_kick_all();
+=09return ret;
+}
+
+static const struct kernel_param_ops xen_blkif_int_param_ops =3D {
+=09.set =3D xen_blkif_set_int_param,
+=09.get =3D param_get_int,
+};
+
+static int xen_blkif_set_uint_param(const char *val,
+=09=09=09=09    const struct kernel_param *kp)
+{
+=09int ret =3D param_set_uint(val, kp);
+
+=09if (!ret)
+=09=09xen_blkif_kick_all();
+=09return ret;
+}
+
+static const struct kernel_param_ops xen_blkif_uint_param_ops =3D {
+=09.set =3D xen_blkif_set_uint_param,
+=09.get =3D param_get_uint,
+};
+
 /*
  * Maximum number of unused free pages to keep in the internal buffer.
  * Setting this to a value too low will reduce memory used in each backend=
,
@@ -63,7 +97,9 @@
  */
=20
 static int max_buffer_pages =3D 1024;
-module_param_named(max_buffer_pages, max_buffer_pages, int, 0644);
+module_param_cb(max_buffer_pages, &xen_blkif_int_param_ops, &max_buffer_pa=
ges,
+=09=090644);
+__MODULE_PARM_TYPE(max_buffer_pages, "int");
 MODULE_PARM_DESC(max_buffer_pages,
 "Maximum number of free pages to keep in each block backend buffer");
=20
@@ -79,7 +115,9 @@ MODULE_PARM_DESC(max_buffer_pages,
  */
=20
 static int max_pgrants =3D 1056;
-module_param_named(max_persistent_grants, max_pgrants, int, 0644);
+module_param_cb(max_persistent_grants, &xen_blkif_int_param_ops, &max_pgra=
nts,
+=09=090644);
+__MODULE_PARM_TYPE(max_persistent_grants, "int");
 MODULE_PARM_DESC(max_persistent_grants,
                  "Maximum number of grants to map persistently");
=20
@@ -89,8 +127,9 @@ MODULE_PARM_DESC(max_persistent_grants,
  */
=20
 static unsigned int pgrant_timeout =3D 60;
-module_param_named(persistent_grant_unused_seconds, pgrant_timeout,
-=09=09   uint, 0644);
+module_param_cb(persistent_grant_unused_seconds, &xen_blkif_uint_param_ops=
,
+=09=09&pgrant_timeout, 0644);
+__MODULE_PARM_TYPE(persistent_grant_unused_seconds, "uint");
 MODULE_PARM_DESC(persistent_grant_unused_seconds,
 =09=09 "Time in seconds an unused persistent grant is allowed to "
 =09=09 "remain allocated. Default is 60, 0 means unlimited.");
@@ -128,14 +167,25 @@ MODULE_PARM_DESC(max_ring_page_order, "Maximum order =
of pages to be used for the
=20
 /* Run-time switchable: /sys/module/blkback/parameters/ */
 static unsigned int log_stats;
-module_param(log_stats, int, 0644);
+module_param_cb(log_stats, &xen_blkif_int_param_ops, &log_stats, 0644);
+__MODULE_PARM_TYPE(log_stats, "int");
=20
 #define BLKBACK_INVALID_HANDLE (~0)
=20
+/*
+ * persistent_grant_unused_seconds in jiffies: secs_to_jiffies() without t=
he
+ * overflow of a 32-bit multiplication, clamped like msecs_to_jiffies().
+ */
+static unsigned long pgrant_timeout_jiffies(void)
+{
+=09return min_t(u64, (u64)READ_ONCE(pgrant_timeout) * HZ,
+=09=09     MAX_JIFFY_OFFSET);
+}
+
 static inline bool persistent_gnt_timeout(struct persistent_gnt *persisten=
t_gnt)
 {
 =09return pgrant_timeout && (jiffies - persistent_gnt->last_used >=3D
-=09=09=09HZ * pgrant_timeout);
+=09=09=09pgrant_timeout_jiffies());
 }
=20
 #define vaddr(page) ((unsigned long)pfn_to_kaddr(page_to_pfn(page)))
@@ -334,9 +384,12 @@ static void purge_persistent_gnt(struct xen_blkif_ring=
 *ring)
 =09struct persistent_gnt *persistent_gnt;
 =09struct rb_node *n;
 =09unsigned int num_clean, total;
-=09bool scan_used =3D false;
+=09bool scan_used =3D false, in_use =3D false;
+=09unsigned long oldest =3D jiffies;
 =09struct rb_root *root;
=20
+=09ring->pgnt_expires_valid =3D false;
+
 =09if (work_busy(&ring->persistent_purge_work)) {
 =09=09pr_alert_ratelimited("Scheduled work from previous purge is still bu=
sy, cannot purge list\n");
 =09=09goto out;
@@ -372,10 +425,15 @@ static void purge_persistent_gnt(struct xen_blkif_rin=
g *ring)
 =09=09BUG_ON(persistent_gnt->handle =3D=3D
 =09=09=09BLKBACK_INVALID_HANDLE);
=20
-=09=09if (persistent_gnt->active)
+=09=09if (persistent_gnt->active) {
+=09=09=09in_use =3D true;
 =09=09=09continue;
-=09=09if (!scan_used && !persistent_gnt_timeout(persistent_gnt))
+=09=09}
+=09=09if (!scan_used && !persistent_gnt_timeout(persistent_gnt)) {
+=09=09=09if (time_before(persistent_gnt->last_used, oldest))
+=09=09=09=09oldest =3D persistent_gnt->last_used;
 =09=09=09continue;
+=09=09}
 =09=09if (scan_used && total >=3D num_clean)
 =09=09=09continue;
=20
@@ -395,6 +453,12 @@ static void purge_persistent_gnt(struct xen_blkif_ring=
 *ring)
 =09=09goto purge_list;
 =09}
=20
+=09/* All remaining grants are unused and none has expired yet. */
+=09if (!in_use && !scan_used && pgrant_timeout) {
+=09=09ring->pgnt_expires =3D oldest + pgrant_timeout_jiffies();
+=09=09ring->pgnt_expires_valid =3D true;
+=09}
+
 =09if (total) {
 =09=09ring->persistent_gnt_c -=3D total;
 =09=09ring->blkif->vbd.overflow_max_grants =3D 0;
@@ -483,7 +547,7 @@ static void xen_vbd_resize(struct xen_blkif *blkif)
 =09pr_info("VBD Resize: Domid: %d, Device: (%d, %d)\n",
 =09=09blkif->domid, MAJOR(vbd->pdevice), MINOR(vbd->pdevice));
 =09pr_info("VBD Resize: new size %llu\n", new_size);
-=09vbd->size =3D new_size;
+=09WRITE_ONCE(vbd->size, new_size);
 again:
 =09err =3D xenbus_transaction_start(&xbt);
 =09if (err) {
@@ -532,6 +596,74 @@ irqreturn_t xen_blkif_be_int(int irq, void *dev_id)
 =09return IRQ_HANDLED;
 }
=20
+/*
+ * Make the ring thread run its housekeeping (resize check, persistent gra=
nt
+ * purge, free page pool shrinking) once, even if it is idle.
+ */
+void xen_blkif_ring_kick(struct xen_blkif_ring *ring)
+{
+=09smp_mb(); /* store the reason for the kick *before* the flag */
+=09WRITE_ONCE(ring->kicked, true);
+=09wake_up(&ring->wq);
+}
+
+/*
+ * How long the ring thread may wait for a request.  While requests are in
+ * flight or there is still something to purge or shrink, do the housekeep=
ing
+ * every LRU_INTERVAL.  Otherwise sleep until the oldest unused persistent
+ * grant expires, or for as long as possible: the frontend, reclaim_memory=
(),
+ * module parameter changes and the size poll in xenbus.c wake the thread =
when
+ * there is work.
+ */
+static unsigned long xen_blkif_sleep_time(struct xen_blkif_ring *ring)
+{
+=09struct xen_blkif *blkif =3D ring->blkif;
+=09unsigned long lru =3D msecs_to_jiffies(LRU_INTERVAL);
+=09unsigned long now =3D jiffies;=09/* read jiffies once */
+=09unsigned long target, left;
+
+=09/* Pairs with atomic_dec_and_test() in the I/O completion path. */
+=09if (atomic_read_acquire(&ring->inflight) ||
+=09    work_busy(&ring->persistent_purge_work) ||
+=09    READ_ONCE(ring->free_pages.num_pages) > max_buffer_pages ||
+=09    time_before(now, READ_ONCE(blkif->buffer_squeeze_end)) ||
+=09    blkif->vbd.overflow_max_grants ||
+=09    ring->persistent_gnt_c > max_pgrants || log_stats)
+=09=09return lru;
+
+=09/*
+=09 * Nothing can expire.  Not MAX_SCHEDULE_TIMEOUT: on 32-bit, next_lru
+=09 * must not fall more than LONG_MAX jiffies behind, or time_after_eq()
+=09 * would hold off the purge for as long again.
+=09 */
+=09if (!ring->persistent_gnt_c || !pgrant_timeout)
+=09=09return MAX_JIFFY_OFFSET;
+
+=09if (!ring->pgnt_expires_valid)
+=09=09return lru;
+
+=09/*
+=09 * Wake up when the oldest unused grant has expired, but not before the
+=09 * next purge is allowed (at most one purge per LRU_INTERVAL, as before=
).
+=09 */
+=09target =3D ring->pgnt_expires;
+=09if (time_before(target, ring->next_lru))
+=09=09target =3D ring->next_lru;
+=09if (!time_before(now, target))
+=09=09return lru;
+
+=09/*
+=09 * Timer wheel timeouts never expire early, but long ones expire up to
+=09 * 1/8 late (see the granularity table in kernel/time/timer.c).  Sleep
+=09 * at most 7/8 of the remaining time and look again, so that unused
+=09 * grants are unmapped within one LRU_INTERVAL of their expiry, as with
+=09 * the periodic scan this replaces: a few wakeups per expiry instead of
+=09 * one every LRU_INTERVAL.
+=09 */
+=09left =3D target - now;=09/* >=3D 1 */
+=09return left - left / 8;
+}
+
 /*
  * SCHEDULER FUNCTIONS
  */
@@ -565,17 +697,27 @@ int xen_blkif_schedule(void *arg)
 =09while (!kthread_should_stop()) {
 =09=09if (try_to_freeze())
 =09=09=09continue;
-=09=09if (unlikely(vbd->size !=3D vbd_sz(vbd)))
+=09=09if (unlikely(READ_ONCE(vbd->size) !=3D vbd_sz(vbd)))
 =09=09=09xen_vbd_resize(blkif);
=20
-=09=09timeout =3D msecs_to_jiffies(LRU_INTERVAL);
+=09=09timeout =3D xen_blkif_sleep_time(ring);
=20
-=09=09timeout =3D wait_event_interruptible_timeout(
+=09=09/* Freezable: the timeout may be very long. */
+=09=09timeout =3D wait_event_freezable_timeout(
 =09=09=09ring->wq,
-=09=09=09ring->waiting_reqs || kthread_should_stop(),
+=09=09=09ring->waiting_reqs || READ_ONCE(ring->kicked) ||
+=09=09=09kthread_should_stop(),
 =09=09=09timeout);
 =09=09if (timeout =3D=3D 0)
 =09=09=09goto purge_gnt_list;
+=09=09if (READ_ONCE(ring->kicked)) {
+=09=09=09WRITE_ONCE(ring->kicked, false);
+=09=09=09smp_mb(); /* clear flag *before* reading what it signals */
+=09=09=09/* Parameters may have changed: rescan the grants. */
+=09=09=09ring->pgnt_expires_valid =3D false;
+=09=09=09if (!ring->waiting_reqs)
+=09=09=09=09goto purge_gnt_list;
+=09=09}
 =09=09timeout =3D wait_event_interruptible_timeout(
 =09=09=09ring->pending_free_wq,
 =09=09=09!list_empty(&ring->pending_free) ||
@@ -603,13 +745,13 @@ int xen_blkif_schedule(void *arg)
=20
 purge_gnt_list:
 =09=09if (blkif->vbd.feature_gnt_persistent &&
-=09=09    time_after(jiffies, ring->next_lru)) {
+=09=09    time_after_eq(jiffies, ring->next_lru)) {
 =09=09=09purge_persistent_gnt(ring);
 =09=09=09ring->next_lru =3D jiffies + msecs_to_jiffies(LRU_INTERVAL);
 =09=09}
=20
 =09=09/* Shrink the free pages pool if it is too large. */
-=09=09if (time_before(jiffies, blkif->buffer_squeeze_end))
+=09=09if (time_before(jiffies, READ_ONCE(blkif->buffer_squeeze_end)))
 =09=09=09gnttab_page_cache_shrink(&ring->free_pages, 0);
 =09=09else
 =09=09=09gnttab_page_cache_shrink(&ring->free_pages,
diff --git a/drivers/block/xen-blkback/common.h b/drivers/block/xen-blkback=
/common.h
index f5890b3f1df9..2b6b94d00002 100644
--- a/drivers/block/xen-blkback/common.h
+++ b/drivers/block/xen-blkback/common.h
@@ -224,6 +224,8 @@ struct xen_vbd {
 =09struct file=09=09*bdev_file;
 =09/* Cached size parameter. */
 =09sector_t=09=09size;
+=09/* Entry in the list of VBDs whose size is polled. */
+=09struct list_head=09size_poll_node;
 =09unsigned int=09=09flush_support:1;
 =09unsigned int=09=09discard_secure:1;
 =09/* Connect-time cached feature_persistent parameter value */
@@ -263,6 +265,8 @@ struct xen_blkif_ring {
 =09/* One thread per blkif ring. */
 =09struct task_struct=09*xenblkd;
 =09unsigned int=09=09waiting_reqs;
+=09/* Set by xen_blkif_ring_kick() to make an idle thread loop once. */
+=09bool=09=09=09kicked;
=20
 =09/* List of all 'pending_req' available */
 =09struct list_head=09pending_free;
@@ -275,6 +279,9 @@ struct xen_blkif_ring {
 =09unsigned int=09=09persistent_gnt_c;
 =09atomic_t=09=09persistent_gnt_in_use;
 =09unsigned long           next_lru;
+=09/* When the oldest unused persistent grant expires, if valid. */
+=09unsigned long=09=09pgnt_expires;
+=09bool=09=09=09pgnt_expires_valid;
=20
 =09/* Statistics. */
 =09unsigned long=09=09st_print;
@@ -386,6 +393,8 @@ void xen_blkif_xenbus_fini(void);
=20
 irqreturn_t xen_blkif_be_int(int irq, void *dev_id);
 int xen_blkif_schedule(void *arg);
+void xen_blkif_ring_kick(struct xen_blkif_ring *ring);
+void xen_blkif_kick_all(void);
 void xen_blkbk_free_caches(struct xen_blkif_ring *ring);
=20
 int xen_blkbk_flush_diskcache(struct xenbus_transaction xbt,
diff --git a/drivers/block/xen-blkback/xenbus.c b/drivers/block/xen-blkback=
/xenbus.c
index 63b8d5b743d2..c1f3f6bd8dcb 100644
--- a/drivers/block/xen-blkback/xenbus.c
+++ b/drivers/block/xen-blkback/xenbus.c
@@ -138,15 +138,8 @@ static int xen_blkif_alloc_rings(struct xen_blkif *blk=
if,
 =09if (!rings)
 =09=09return -ENOMEM;
=20
-=09write_lock(&blkif->rings_lock);
-
-=09blkif->rings =3D rings;
-=09blkif->nr_rings =3D nr_rings;
-
-=09write_unlock(&blkif->rings_lock);
-
-=09for (r =3D 0; r < blkif->nr_rings; r++) {
-=09=09struct xen_blkif_ring *ring =3D &blkif->rings[r];
+=09for (r =3D 0; r < nr_rings; r++) {
+=09=09struct xen_blkif_ring *ring =3D &rings[r];
=20
 =09=09spin_lock_init(&ring->blk_ring_lock);
 =09=09init_waitqueue_head(&ring->wq);
@@ -163,6 +156,18 @@ static int xen_blkif_alloc_rings(struct xen_blkif *blk=
if,
 =09=09ring->active =3D true;
 =09}
=20
+=09/*
+=09 * Publish the rings only once they are fully initialised:
+=09 * reclaim_memory() and xen_vbd_size_poll() may look at them under
+=09 * the read lock at any time.
+=09 */
+=09write_lock(&blkif->rings_lock);
+
+=09blkif->rings =3D rings;
+=09blkif->nr_rings =3D nr_rings;
+
+=09write_unlock(&blkif->rings_lock);
+
 =09return 0;
 }
=20
@@ -185,6 +190,7 @@ static struct xen_blkif *xen_blkif_alloc(domid_t domid)
 =09atomic_set(&blkif->refcnt, 1);
 =09init_completion(&blkif->drain_complete);
 =09rwlock_init(&blkif->rings_lock);
+=09INIT_LIST_HEAD(&blkif->vbd.size_poll_node);
=20
 =09/*
 =09 * Because freeing back to the cache may be deferred, it is not
@@ -494,8 +500,78 @@ static void xenvbd_sysfs_delif(struct xenbus_device *d=
ev)
 =09device_remove_file(&dev->dev, &dev_attr_physical_device);
 }
=20
+/*
+ * Online resize of the backing device is detected by polling its size.  D=
o
+ * that for all VBDs from one delayed work instead of waking every ring
+ * thread periodically, so that idle ring threads can sleep.  The interval=
 is
+ * kept at 100 ms because toolstacks rely on a resize being noticed prompt=
ly
+ * without guest I/O (e.g. Qubes OS resizes the LV, then asks the guest to
+ * grow its filesystem).
+ */
+#define XEN_VBD_SIZE_POLL_MS 100
+static LIST_HEAD(xen_vbd_size_poll_list);
+static DEFINE_MUTEX(xen_vbd_size_poll_lock);
+static void xen_vbd_size_poll(struct work_struct *work);
+static DECLARE_DELAYED_WORK(xen_vbd_size_poll_work, xen_vbd_size_poll);
+
+/* Make every ring thread of a VBD run its housekeeping once. */
+static void xen_blkif_kick_rings(struct xen_blkif *blkif)
+{
+=09unsigned int i;
+
+=09read_lock(&blkif->rings_lock);
+=09for (i =3D 0; i < blkif->nr_rings; i++)
+=09=09xen_blkif_ring_kick(&blkif->rings[i]);
+=09read_unlock(&blkif->rings_lock);
+}
+
+/* Called when a housekeeping module parameter changes. */
+void xen_blkif_kick_all(void)
+{
+=09struct xen_vbd *vbd;
+
+=09mutex_lock(&xen_vbd_size_poll_lock);
+=09list_for_each_entry(vbd, &xen_vbd_size_poll_list, size_poll_node)
+=09=09xen_blkif_kick_rings(container_of(vbd, struct xen_blkif, vbd));
+=09mutex_unlock(&xen_vbd_size_poll_lock);
+}
+
+static void xen_vbd_size_poll(struct work_struct *work)
+{
+=09struct xen_vbd *vbd;
+
+=09mutex_lock(&xen_vbd_size_poll_lock);
+=09list_for_each_entry(vbd, &xen_vbd_size_poll_list, size_poll_node) {
+=09=09if (READ_ONCE(vbd->size) =3D=3D vbd_sz(vbd))
+=09=09=09continue;
+=09=09/*
+=09=09 * The ring threads do the resize, see xen_blkif_schedule().
+=09=09 * Kick all of them, as each used to check the size.
+=09=09 */
+=09=09xen_blkif_kick_rings(container_of(vbd, struct xen_blkif, vbd));
+=09}
+=09if (!list_empty(&xen_vbd_size_poll_list))
+=09=09queue_delayed_work(system_power_efficient_wq,
+=09=09=09=09   &xen_vbd_size_poll_work,
+=09=09=09=09   msecs_to_jiffies(XEN_VBD_SIZE_POLL_MS));
+=09mutex_unlock(&xen_vbd_size_poll_lock);
+}
+
+static void xen_vbd_size_poll_add(struct xen_vbd *vbd)
+{
+=09mutex_lock(&xen_vbd_size_poll_lock);
+=09list_add(&vbd->size_poll_node, &xen_vbd_size_poll_list);
+=09queue_delayed_work(system_power_efficient_wq, &xen_vbd_size_poll_work,
+=09=09=09   msecs_to_jiffies(XEN_VBD_SIZE_POLL_MS));
+=09mutex_unlock(&xen_vbd_size_poll_lock);
+}
+
 static void xen_vbd_free(struct xen_vbd *vbd)
 {
+=09mutex_lock(&xen_vbd_size_poll_lock);
+=09list_del_init(&vbd->size_poll_node);
+=09mutex_unlock(&xen_vbd_size_poll_lock);
+
 =09if (vbd->bdev_file)
 =09=09fput(vbd->bdev_file);
 =09vbd->bdev_file =3D NULL;
@@ -543,6 +619,8 @@ static int xen_vbd_create(struct xen_blkif *blkif, blki=
f_vdev_t handle,
 =09if (bdev_max_secure_erase_sectors(file_bdev(bdev_file)))
 =09=09vbd->discard_secure =3D true;
=20
+=09xen_vbd_size_poll_add(vbd);
+
 =09pr_debug("Successful creation of handle=3D%04x (dom=3D%u)\n",
 =09=09handle, blkif->domid);
 =09return 0;
@@ -891,11 +969,25 @@ MODULE_PARM_DESC(buffer_squeeze_duration_ms,
 static void reclaim_memory(struct xenbus_device *dev)
 {
 =09struct backend_info *be =3D dev_get_drvdata(&dev->dev);
+=09struct xen_blkif *blkif;
+=09unsigned int i;
=20
-=09if (!be)
+=09/* Probe and remove hold reclaim_sem; checking blkif is defensive. */
+=09if (!be || !be->blkif)
 =09=09return;
-=09be->blkif->buffer_squeeze_end =3D jiffies +
-=09=09msecs_to_jiffies(buffer_squeeze_duration_ms);
+=09blkif =3D be->blkif;
+=09WRITE_ONCE(blkif->buffer_squeeze_end,
+=09=09   jiffies + msecs_to_jiffies(buffer_squeeze_duration_ms));
+
+=09/* Idle ring threads do not wake up by themselves to see the above. */
+=09read_lock(&blkif->rings_lock);
+=09for (i =3D 0; i < blkif->nr_rings; i++) {
+=09=09struct xen_blkif_ring *ring =3D &blkif->rings[i];
+
+=09=09if (READ_ONCE(ring->free_pages.num_pages))
+=09=09=09xen_blkif_ring_kick(ring);
+=09}
+=09read_unlock(&blkif->rings_lock);
 }
=20
 /* ** Connection ** */
@@ -1200,4 +1292,5 @@ int xen_blkif_xenbus_init(void)
 void xen_blkif_xenbus_fini(void)
 {
 =09xenbus_unregister_driver(&xen_blkbk_driver);
+=09cancel_delayed_work_sync(&xen_vbd_size_poll_work);
 }
--=20
2.43.0


