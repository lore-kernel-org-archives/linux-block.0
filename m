Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500020;
	b=PopvvzmvKS/0AdrfPJD0f2vEZBmVjVxZFwB/I7nJj7fmXkPeyym4x7/CFKIPO8duv3cH
	 GjHj44D6EzTJne5oSFqAkh4N/5H9yh/FrvlkzNp/DQ4S4LgqnCEtxy13CZWCFTWkiJRTO
	 ifC8XPN7giT5Ay4zdS7VBw5mTPX0WbtaG2ew2lHTnVHJF0OYpr1zTH/PpfTcQY0pahtYz
	 dVP3IVBVMghxKsi/tIPFnxe45ti5vbSXq1hWASvhGMouZPQ2YfTOq0b6s1uNnjw6zeLrM
	 2HcL2sy8SEy+WVKOLEtub1cdaRsZGtJLAf7iJg0e2eJkY8rO66hYYY79t/e3UAv1v0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ecmBNAngaAFwyFi2Kq+8gXH4U7Z6smxD5kuXpFY1vI=;
	b=TqbvhEyJmEKwav8H6nvk99lY11tE5VT+mA/9VivrAfuMqG1d0dBokyIde9tch3Jhun/c
	 O34NsXRzER/IpsFsIVKrLB7gzy/Z0pUseClp/nqe2agQjbj3QqQnGCcbsHLlZuac7l3ZH
	 KARTxsuB4NYFJMUbICkq2nyWTfyeGyKOnfTl5uR2+jU0iC3FULSrZ7Rono4W0xFA7Ti46
	 eiH9Cj5WjNLU088w2fRAfkDPPFD1lF1b8haP54vXQuUv8/qG5CJVn46JpUjcwB5HO59bL
	 k0GT8g0AuGftbm1z8NDcYi7aUsAhudvFjCteQUNAeAZT6yjqOsTxwPzzYTVpXdhWRpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=lQdH8oDe;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480D3606A6AF
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480D3606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=lQdH8oDe
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jyskq5ryVz1XM6J7;
	Mon, 28 Dec 2026 23:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1798500010; x=1801092011; bh=4ecmBNAngaAFwyFi2Kq+8gXH4U7Z6smxD5k
	uXpFY1vI=; b=lQdH8oDeiXPPzX0DCKup0TMEX86WmvzIKOMRPqxZqiXchRHl2BQ
	VfV27mYxf9oPG8eNeZacw2KFZDaeipmDtKcpJ4VoifI7f/yW2AJdDqBLyPCtJGbD
	tssC+MuoQ4HdTkDThY/9ucpYvfci2u8OIrHza1GjsdYrPebNu95ejimpapvzkL51
	GgBkRkgfgYIyEAJoEbU3vEE4z/S/rBeMwQz9vW0Ve0CBMkov6B4Qylu6wZ3GAos5
	lGOqQbaSrwVI3zHNGnnS2677T3TRbRBKJRyLF5xdBPoGMIlVubWL0GBd9nAxiHCp
	XHMVUf2LlMV5rZkRDoddlY9OuZ1fxHucEnA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id pwwcz5fN20F7; Mon, 28 Dec 2026 23:20:10 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskd5njGz1XM30w;
	Mon, 28 Dec 2026 23:20:09 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 0/9] nbd: Defer request transmission to a workqueue
Date: Mon, 28 Dec 2026 15:19:49 -0800
Message-ID: <cover.1798499051.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Hi Jens,

The NBD driver transmits requests over sockets owned by user space
directly from nbd_queue_rq(). Hence, sk_lock is acquired while blk-mq
holds q->q_usage_counter and set->srcu. Since other kernel code acquires
sk_lock before fs_reclaim, mm->mmap_lock and other subsystem locks,
syzbot reports multiple circular locking dependencies. Socket lockdep
reclassification, the existing workaround, introduces new races and
module reference count leaks, and does not suppress all of these reports.

This patch series fixes these lockdep complaints by deferring request
transmission to a workqueue, similar to the loop driver, and by removing
the socket lockdep reclassification code. Since requests are no longer
transmitted from a context in which signals can be pending, the
partial-send handling code is removed.

This patch series is organized as follows:
 - Patches 1 and 2 fix existing bugs: a missing wakeup and a lock
   inversion involving cpu_hotplug_lock.
 - Patch 3 enables Clang context analysis for the NBD driver.
 - Patches 4 and 5 prepare for deferring request transmission.
 - Patch 6 defers request transmission to a workqueue.
 - Patches 7 and 8 remove code that is no longer necessary.
 - Patch 9 passes MSG_MORE while more requests are queued.

Performance
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

All tests were run in a KVM guest with 16 vCPUs and with an in-memory
NBD server running inside the guest. "Before" is the kernel without this
series. Differences of a few percent are within the noise.

Unix sockets, median of 8 runs (4k results are in IOPS):

                               before       after    change
  4k write, QD=3D1               16.0K        15.8K      -1%
  4k read, QD=3D1                15.7K        15.5K      -1%
  4k write, QD=3D32, 1 conn      233.9K       231.7K     -1%
  4k read, QD=3D32, 1 conn       143.5K       154.1K     +7%
  4k write, QD=3D32, 4 conn      181.4K       182.4K     +1%
  4k read, QD=3D32, 4 conn       197.8K       192.8K     -3%
  4M write                     2.75 GB/s    2.98 GB/s  +8%
  4M read                      4.90 GB/s    5.35 GB/s  +9%

TCP over loopback, median of 6 (before) and 5 (after) runs (4k results ar=
e
in IOPS):

                               before       after    change
  4k write, QD=3D1               16.1K        15.9K      -2%
  4k read, QD=3D1                16.3K        16.0K      -2%
  4k write, QD=3D32, 1 conn      32.6K        40.9K     +25%
  4k read, QD=3D32, 1 conn       26.2K        30.7K     +17%
  4k write, QD=3D32, 4 conn      90.7K        130.8K    +44%
  4k read, QD=3D32, 4 conn       95.8K        123.8K    +29%
  4k write, QD=3D32, kTLS        26.5K        30.7K     +16%
  4k read, QD=3D32, kTLS         29.1K        31.8K      +9%
  4M write                     2.35 GB/s    3.34 GB/s +42%
  4M read                      4.26 GB/s    4.75 GB/s +12%

Average latency of 4k reads and write throughput during writeback:

                               before       after
  TCP, 1 Gbit/s, latency       30.3 ms      29.3 ms
  TCP, 10 Gbit/s, latency      0.41 ms      3.91 ms
  TCP, 10 Gbit/s, throughput   690 MB/s     910 MB/s
  Unix, latency                0.21 ms      1.47 ms
  Unix, throughput             1447 MB/s    2234 MB/s

Hence, there is one remaining regression: reads that are submitted during
writeback over a fast link take longer. Reads no longer wait for queued
writes, but a read still has to wait for the write that is being
transmitted. That write can be up to 4 MiB since commit 9b8b84879d4a
("block: Increase BLK_DEF_MAX_SECTORS_CAP"). Setting max_sectors_kb to
1024 reduces the latency at 10 Gbit/s to about 1.2 ms but also reduces
the throughput of large direct writes by about 40%. Hence, this series
does not change the default.

Testing
=3D=3D=3D=3D=3D=3D=3D

The following has been tested with lockdep and KASAN enabled, over TCP
and over Unix sockets, without triggering any lockdep or KASAN reports:
 - Data verification with one and with multiple connections. For TCP, als=
o
   with kTLS.
 - Reconnecting and disconnecting under load.
 - NBD_DISCONNECT, NBD_CLEAR_SOCK and signals sent to NBD_DO_IT.
 - A server that stops responding, with a timeout configured.
 - Requests that fail validation while the socket is corked.

The mount_clear_sock workload of blktests nbd/003 takes as long as before
this series. The other blktests have not been run and behavior under
memory pressure has not been tested.

If no timeout has been configured and the server stops reading while
keeping the connection open, NBD_CLEAR_SOCK and netlink disconnect block
on nsock->tx_lock until the server resumes. This happens with and without
this series and is not addressed here. Killing the process that submits
I/O in this state over a Unix socket, after NBD_CLEAR_SOCK was issued,
triggered the following crash without this series but not with it. Patch =
6
makes the code involved unreachable and patch 8 removes it:

  BUG: kernel NULL pointer dereference, address: 00000000000000f8
  Workqueue: events nbd_pending_cmd_work
  RIP: 0010:nbd_pending_cmd_work+0x21/0x120

An AI coding assistant has been used to prepare these patches and also
this cover letter.

Changes since v1
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Changes requested by Josef:
 - Removed the nbd_reclassify_socket() call that was added by commit
   553d28925fde ("nbd: Reclassify sockets in the reconnect path"). This
   fixes the build.
 - Changed the send workqueue from WQ_UNBOUND into WQ_PERCPU. This
   addresses the QD=3D1 regression that was also a concern for Jens: abou=
t
   18% in my measurements of v1 and 1-2% in the above measurements.
 - Added a second list for writes such that reads do not wait behind
   queued writes. With v1, Josef measured an increase of the read latency
   during writeback from 35 ms to 930 ms at 1 Gbit/s. With v2 there is no
   increase at that speed. To prevent write starvation, at most 16 other
   requests are sent while a write is waiting.
 - Added patch 9, which passes MSG_MORE while more requests are queued.
   The socket is uncorked by calling splice_eof() such that this also
   works for kTLS and such that TCP_CORK is preserved if it has been set
   by user space.

Other functional changes:
 - Patch 2: added the missing READ_ONCE() calls in find_fallback().
 - Patch 6: nbd_tx_work() requeues itself after 5 ms or if need_resched()
   returns true instead of running for as long as requests are queued.
   nbd_clear_que() calls drain_workqueue() instead of flush_workqueue().
 - Patch 6: dropped BLK_MQ_F_BLOCKING because nbd_queue_rq() no longer
   sleeps. nbd_clear_que() uses an expedited RCU grace period such that
   NBD_CLEAR_SOCK remains fast.

Other changes:
 - Added patch 3, which enables context analysis, and annotated the new
   request lists with __guarded_by().
 - Moved the sk_set_memalloc() patch from position 5 to position 2.
 - Combined v1 patches 7 and 8 into patch 8.
 - Patch 1: added a Fixes: tag.
 - Patch 5: corrected the description of the race between
   nbd_add_socket() and I/O.
 - Patches 6 and 7: added references to three more syzbot reports
   (reported by Wahid).
 - Patch 8: described a NULL pointer dereference in the partial-send
   handling.
 - Rebased on top of the latest block/for-next branch.

Please consider this patch series for the next merge window.

Thanks,

Bart.

Link: https://lore.kernel.org/linux-block/cover.1794865298.git.bvanassche=
@acm.org/ [v1]

Bart Van Assche (9):
  nbd: Wake up config->conn_wait when setting NBD_RT_DISCONNECTED
  nbd: Call sk_set_memalloc() outside nsock->tx_lock
  nbd: Enable context analysis
  nbd: Requeue requests directly in nbd_send_cmd()
  nbd: Stop taking a config_refs reference per request
  nbd: Defer request transmission to a workqueue
  nbd: Remove socket lockdep reclassification
  nbd: Remove the partial-send handling
  nbd: Pass MSG_MORE while more requests are queued

 drivers/block/Makefile |   2 +
 drivers/block/nbd.c    | 502 ++++++++++++++++++++---------------------
 2 files changed, 250 insertions(+), 254 deletions(-)

