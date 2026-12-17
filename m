Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490741;
	b=hfa4ryaB/3ooI780JP+cwPeo2pdsiChj6/jPMQD1eyJzhNDEv26SzYZsGbnwwBcbFlar
	 +XhN+R7wqyqjwZjkdloxC0eEt7L5uLt5At2S1vMyoa+gd+Yip2py/KdSsIy8PUWMAzjoB
	 I5jTZMqcOUdk1W8X37pRd76T1huqea04XB+RWI4fUJwC7bnVNGCyc0XtsBVlF0cVYzRds
	 5PD3y3WW32qET/ZLrZRCRfGdjOH4BjRqHnn7I3bG1XXrpBlWJSySubzVt6Gdqhmo8su1k
	 4uz/Vt5cEFmIBNtkCPKuKbzN/IDEympLX71B44Q7elOabrNxkRLfurTUzOPdEWlq0zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490741;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:X-Mailer:To:
	 Content-Transfer-Encoding:Message-Id:Mime-Version:Subject:Date:
	 X-Original-From:Content-Type:Cc:From;
	bh=NtXfNYm8Gu6Ruyly+z1eQqGGj+XsLoCJ20KYEGqJ9ao=;
	b=cYCPlO1XyBc0J1msFMA6BBkVhuG3qlV8j5FlDhA/XfY2P0oT+qm9LLgCRNqFrRoyvjdI
	 JbJWblnPi7HFIq2b4NpAYKhJS4bhy1mwNneaGdmYJQJ/o+Rd9YMeeDaFwTWNpi0w4EQtF
	 /+yI3/4lnsxREI9k4ZSL+6zOfVvEk+xuT9a5cID+yQRYq6jmOFZjR44iU67Om2fK+13LE
	 KtVh1BVUa9NTSOG39pQ4u4SQ7X/+e/l26SdZU3SokX+6ZykHKwX3v0VRnQkQN3MPCV+wv
	 iVum/PI1KEnTFChdJPwAPaNbZ4cqpS3yqOYZ+/AbzMYLlelmm2mDj7sCCbzSmX9wxcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ElzpxQoF;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B8C606A32C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 06:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B8C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ElzpxQoF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797490735; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=NtXfNYm8Gu6Ruyly+z1eQqGGj+XsLoCJ20KYEGqJ9ao=;
 b=ElzpxQoFf9owGkNillUDTrBYfLYNiqnKa5Q642JpeqLGORUgTQ/1q0SADQQyeLQhpEmAHw
 Jr4G90tZzxAyTrg8b7Nak8fz+E14lyLydQSmJI3XzDpGA61kArye0BqmqXchmW1+9hxL07
 cL9s3/aaRWebeW0UXHCd4B1hc5t3c4EWNM2bh4rlEKORQBCW0+xqltiqBmdVTUSK+MYpp8
 dEYjK1PstZmUSduuberBQCiXg0B4eVHuNwUSB4E7VjD34r42a167shr7hrPrZLFm0XRyDo
 oAdF7Rlzrg28Ll8kS4jS6XrfckGTeEHdp3zGsm2+w+/ju/LYNa3KbVZgYCIKGQ==
X-Lms-Return-Path: <lba+26b23882c+91661c+vger.kernel.org+changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
To: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, 
	"Jens Axboe" <axboe@kernel.dk>
Content-Transfer-Encoding: 7bit
Message-Id: <20261217065839.3994629-1-changfengnan@bytedance.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH v2 0/3] md/raid0: support single- and cross-chunk I/O polling
Date: Thu, 17 Dec 2026 06:58:36 +0000
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, <linux-raid@vger.kernel.org>, 
	<linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
From: "Fengnan Chang" <changfengnan@bytedance.com>

Enable I/O polling on MD RAID0 for both single-chunk and cross-chunk
READ/WRITE bios.

In v1 [1], polling was limited to single-chunk bios, and Yu Kuai asked
whether polling can be enabled in the more common cross-chunk case [2].
v2 addresses this with a 1-to-N polled clone group serialized via
orig_bio->bi_cookie, while keeping strict REQ_NOWAIT splitting semantics
(commit 9cea62b2cbab ("block: don't allow splitting of a REQ_NOWAIT
bio")) and falling back to IRQ when a bio wraps onto the same member
disk (>= 2 stripes) so multi-stripe I/O retains blk_plug merging.

Series layout and merge dependency:
- Patch 1/3 (block/blk-mq.c): prevents blocking (!REQ_NOWAIT) REQ_POLLED
  bios from sleeping on HCTX_TYPE_POLL tag exhaustion when the submitter
  is also the sole poller (e.g. io_uring IOPOLL over XFS/iomap). This
  patch MUST be merged before patches 2/3 and 3/3; otherwise enabling
  polling on RAID0 exposes XFS/iomap writes to poll-tag self-deadlocks
  when member poll queue depth is exceeded.
- Patch 2/3 (drivers/md/md.{h,c}): adds the MD core polled clone
  infrastructure (dedicated poll_clone_set, WQ_MEM_RECLAIM suspend
  deferral, and md_poll_bio / clone helpers).
- Patch 3/3 (drivers/md/raid0.c): wires up RAID0 single- and cross-chunk
  I/O polling.

Changes since v1:
- Add patch 1/3 (blk-mq poll-tag exhaustion fallback to IRQ) so blocking
  polled bios from iomap/stacked drivers cannot self-deadlock.
- Split MD changes into MD core infrastructure (patch 2/3) and RAID0
  enablement (patch 3/3).
- Support cross-chunk polling (up to one clone per member disk) via a
  1-to-N polled clone group; fall back to IRQ for >= 2-stripe bios.
- Drop the v1 change adding BIOSET_PERCPU_CACHE to io_clone_set; instead
  add a dedicated lazily initialized poll_clone_set (BIOSET_PERCPU_CACHE)
  so polled GFP_NOWAIT allocations never drain the IRQ io_clone_set
  reserve and non-polling arrays do not allocate a poll bioset.
- Defer non-NOWAIT bios during mddev_suspend() on poll-enabled arrays
  via md_defer_wq (WQ_MEM_RECLAIM) to avoid suspend self-deadlocks.
- Do not set REQ_NOMERGE on polled clones, matching block/fops.c and
  fs/iomap/direct-io.c.

Note: As in dm and bare blk-mq devices, there is a small pre-existing
race window if a member disk loses its poll queues (e.g. during NVMe
reset) after raid0_rdev_can_poll() checks BLK_FEAT_POLL; in that case
blk_mq_submit_bio() fails the clone with BLK_STS_NOTSUPP once
blk_mq_can_poll() returns false.

Verification summary (v7.4-rc4 + this series):
1. Functional & stress tests (null_blk hw_queue_depth=64, XFS, dm-stripe):
   - Bare null_blk + XFS QD=128 (> 64): passes without timeout (patch 1/3).
   - null_blk shared_tag_bitmap=1 + XFS QD=32: preserves polling.
   - Raw MD & XFS over 64 KiB/4 KiB chunk RAID0: 4k, 8k cross-chunk, and
     128k aligned (2-chunk) all poll; 128k unaligned (3-chunk) and 256k
     (4-chunk) cleanly fall back to IRQ.
   - Strict RWF_NOWAIT on raw RAID0: 128k returns -EAGAIN with zero
     partial write; 4k succeeds.
   - Suspend stress: 200x mddev_suspend()/mddev_resume() via raid_disks
     during mixed 4k polled + 64k multi-bio fragmented XFS IOPOLL writes
     (md_suspend_defer_work_fn triggered 92 times, zero hangs/warnings).
   - Non-pollable RAID0 (poll_queues=0 member) and live RAID0 -> RAID5
     takeover (121x suspend_lo/hi cycles post-takeover): io_poll=0 and
     md_suspend_defer_work_fn=0.
   - Exact IO accounting (reads/writes/sectors/inflight=0) and dm-stripe
     over RAID0 128k polling.

2. Bare-metal benchmark (2x Samsung PM1743 NVMe, 64 KiB chunk RAID0, XFS
   single 64 KiB-aligned extent, nvme.poll_queues=2, fio io_uring
   direct=1 fixedbufs=1 registerfiles=1, hipri=1 vs hipri=0):

   Workload             | IRQ IOPS (mean/p99 us)  | IOPOLL IOPS (mean/p99)  | Delta  | NVMe IRQs
   ---------------------+-------------------------+-------------------------+--------+------------
   4k randread QD64     | 545,645 (115.5 / 171.0) | 767,719 ( 82.1 / 140.3) | +40.7% | 3.67M -> 3
   4k randread QD128    | 546,421 (232.5 / 288.8) | 835,448 (152.0 / 226.3) | +52.9% | 3.68M -> 0
   4k randwrite QD1     | 110,858 (  7.6 /   8.6) | 132,854 (  6.3 /   6.5) | +19.8% |  766K -> 3
   4k randwrite QD64    | 482,732 (130.6 / 138.2) | 735,997 ( 85.6 / 121.3) | +52.5% | 3.35M -> 0
   8k xchunk rd QD64    | 316,385 (199.2 / 317.4) | 522,212 (120.8 / 329.7) | +65.1% | 4.13M -> 2
   8k xchunk wr QD1     |  97,637 (  8.2 /  10.6) | 123,408 (  6.3 /   7.1) | +26.4% | 1.35M -> 0
   8k xchunk wr QD16    | 280,985 ( 53.5 /  59.6) | 488,584 ( 30.7 /  39.2) | +73.9% | 3.90M -> 1
   8k xchunk wr QD64    | 284,755 (221.3 / 230.4) | 515,230 (122.3 / 134.1) | +80.9% | 3.95M -> 0
   128k aligned wr QD1  |  49,208 ( 13.8 /  20.1) |  52,714 ( 12.8 /  17.8) |  +7.1% |  679K -> 0
   128k unalign wr QD1  |  48,234 ( 13.9 /  20.1) |  50,385 ( 12.8 /  15.9) |  +4.5% | IRQ fallback
   256k 4-chunk wr QD1  |  26,704 ( 25.5 /  30.3) |  26,615 ( 25.3 /  28.0) |  -0.3% | IRQ fallback
   seq-4k read QD64     | 537,897 (117.2 / 122.4) | 853,348 ( 73.9 / 103.9) | +58.6% | 3.71M -> 0
   seq-4k write QD64    | 488,933 (128.9 / 138.2) | 759,125 ( 83.0 / 117.2) | +55.3% | 3.39M -> 0

[1] https://lore.kernel.org/all/20261201021717.135003-1-changfengnan@bytedance.com/
[2] https://lore.kernel.org/all/4685396b-8c91-43fb-92a5-a0c5d8f90e95@fygo.io/

Fengnan Chang (3):
  block: fall back to IRQ queue when poll tag allocation would sleep
  md: add polled clone and suspend deferral infrastructure
  md/raid0: support single- and cross-chunk I/O polling

 block/blk-mq.c     |  50 +++++--
 drivers/md/md.c    | 350 ++++++++++++++++++++++++++++++++++++++++++++-
 drivers/md/md.h    |  25 ++++
 drivers/md/raid0.c | 166 ++++++++++++++++++---
 4 files changed, 555 insertions(+), 36 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.39.5
