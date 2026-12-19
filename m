Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663039;
	b=uyS0/joDDSsPySuafFhDOWimtzjgi3ikmls7WpepBXMrP5lgTRR1uEtlV/GbH/DaqBiS
	 TfyNNWAfbN5nv9LdFIpPEo3zPLwJ3yr52Mz7oglxTimvBLLXMRUjLgDuwCn5wLaaXoSOz
	 RS4pW7FgqMVb3pa07iSl8eFGVNr0hNO3ZH7Q9nKgcOrsPGumYYxxhKgQ5FpOchD/H3XZv
	 AEU2O57QWtwaDfcryWalBv+mhp5bgNJXLGIIvZhoQYDM7i2q50yUGBoFg9Nnuc+gOD37X
	 F6Fs1BxqkyWeQWUx36PhqXgrHSnYyI+QCSUwBmNS1WyOI8PjsU+iiPutKBfmThm92tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663039;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rmGze76tj5pRvSn5mqwX+suokcH5HF8z2QKdSQXC078=;
	b=g3iUjub9TCIHgh7qQQHwEE4SEOoqfdFbbF+GnSqlrSUeXN+dh/r/FAgvWxocXBZPrFkv
	 1ufFd1nq3GIiedypB8ClpKTO+sita2mZOyO6mTdZhpb5PZFQwbHjsjQS2ciVqmNRXS6oY
	 mglkqU8q2PhYzl/eo8zNj1l6dcmCmDdEWViW6EHcODm+lGzjbXctTT5Ui0DnbHl19RWLQ
	 /vhOcAfc+RdeqNbdH0EqBxdIIAD2wvMMjgscdiXBHv90j4xI2LfpCSjoXmaSHspN2Nj2a
	 gQjEEbpqqgDG/+iGp/6lf82PpnHZn6QA6hfCyvk0RQ/GoN79M64+tvKA9APbXKvJuWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=r77NHptC;
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394C2606A32D
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 06:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=r77NHptC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797663029; bh=rmGze76tj5pRvSn5mqwX+suokcH5HF8z2QKdSQXC078=;
	h=From:To:Cc:Subject:Date;
	b=r77NHptCReyeNUMk1vL5DAZyWAKhFQkDq+HDyjn8We59c6eXFEUyxwCN+gpfntNLu
	 ghX9Jkeg6fEQNQXFpViVvthstBAXmpSPq+a3uLaPr8OIWkdrrvNOfSSd/A2YYdXYDK
	 yAyHDQZlDCg4DafVnQml9us+0wNv0Pt5ebm3dgG0=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id C9A80068; Sat, 19 Dec 2026 14:50:26 +0800
X-QQ-mid: xmsmtpt1797663026tsqh20unc
Message-ID: <tencent_0F3EA50900D7580C6C42C3FD433A9F455A05@qq.com>
X-QQ-XMAILINFO: N2zgDHximsrqhmw0BU1nFSG1+5uRfCfZTtbN3Nck3DWtQdwttKRxhJ6G2yrMtQ
	 fAG9qQ7v45Pr0np94R1B47g475xhvwxkzorImzaoGFM/jy8dlOQPejZspIUXbiG4+VLO6cJ4K7Cn
	 3FjhdPggo8+QM/CYIpKaYLHCHl/wg28pvQESd3v2ONL+ozlOaHDZxrlPP6PaNRqSUsHT9jSz8SPS
	 YzRAGLAS3C/UA4bGbxd9Yl+EiaststwEJ78QLrO8vSjlXMqzWjIvV/rrS27H8bIdtF95CJkBizY/
	 nZrfeOlwtY+KS6KjVpoucGXD59PjcP3bWTqZGM9nJd7PgVBHIX5kPDVF2e57GVb8JqH/1LZ+Bf/a
	 M+YETIygpgjOHh08m4o4nbvl8P24eOyhsaE8Qb+ZUOqlbX4hfSsAgMVOxk87Z/y3sCIEKhT3K6PF
	 Y9dYiwqPCLz+EzrLI7LMdKv6cRoh8GJoEeWSmyiY74+ccIGYqJM8S6gUk0NtFGALT54frr0e5brN
	 HX2OhpaXk+xPLFysAteBafsm/ffO5yeywktcPeVKEs7ZmPndFOVW1p5Z1FAmxjZdAKPk94ekH1MD
	 BHUEk162BWsBjLz+2hFoPAk4/g5g+47IuYlODNhaRKQCLl0HUWUyiO1LfVZzHaODPb5pSGTQ9ZSD
	 SwGJHFZ/3T0YtoUwgQpQ3zCOV6nnIOCjR6XO57jAFGVfLkocybYmAwdksjBSODCESMbpm3n7N58O
	 qyVhpYJDSZiHTd/GgkLfG2ER47XV0a0E18V1URGOAsr50S+TZNXYbVffFTcUd73cM/leaoxRu3/E
	 0DnM9oXmrHjvZLplErFNRLy4MHhss5i/+SILTzoKiyi42yjmAe0PRTINFePtKhNManisWf5rpB0X
	 JxgqA+f4CMB8A/rHpRPZ1RRzmC+unSIYSbaYNP903yWfIOX6Iru2gWkikFIHS8Dl4TvZtRszGOZo
	 jNY42hZ2XhmHfMQ7XT1QeKH8hgKn8YiVTSxmoOs3gEFJSAMtzYdUNxZdjS6tS24RdCpzmMxqeF3E
	 Px2GAGAnT27Gsfcn7TklH2oalHlurBEa7g6w+MO+tfbJfPH/2YuUsGpWYLXAdnOqtAYeapMzsAcd
	 NtrUu8
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Shuai Liu <847807867@qq.com>
To: Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com,
	syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com,
	Eric Dumazet <edumazet@google.com>,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	847807867@qq.com
Subject: [PATCH 1/2] nbd: reclassify the held sk_lock when the socket is busy
Date: Sat, 19 Dec 2026 14:50:25 +0800
X-OQ-MSGID: <20261219065026.1886021-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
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

Since commit 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock"),
nbd_reclassify_socket() silently skips reclassification whenever
sock_allow_reclassification() reports that the socket lock is held at
NBD_SET_SOCK or netlink (re)connect time.  NBD sockets come from a
user-supplied fd, so user space or softirq processing routinely holds
the lock at that instant; the skipped socket keeps the generic
sk_lock-AF_INET class shared with every other TCP socket.

This reintroduces the lockdep false positive that commit d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular dependency") set out to avoid:
user space sendmsg() on any TCP socket records
sk_lock -> mmap_lock, while NBD records q_usage_counter -> ... ->
sk_lock from its IO paths.  With a filesystem on the NBD device these
chains close a false cycle, which syzbot has been reporting as a family
of "possible deadlock in <various>" warnings (btrfs_search_slot,
hugetlb_vma_lock_read, ext4_convert_inline_data, vb2_core_reqbufs,
ocfs2_read_blocks).

sock_lock_init_class_and_name() also reinitializes the socket spinlock,
which can race with softirq taking bh_lock_sock() between
sock_allow_reclassification() and the reinit ("BUG: spinlock already
unlocked", reported by Josef Bacik).

Fix both by reclassifying the held lock instead: take the socket lock
and use lock_set_class() on sk_lock, which lockdep explicitly supports
for held locks (__lock_set_class() requires the lock to be held).  This
never fails, never reinitializes a live spinlock, and guarantees the
NBD class is attached even when the socket was busy at setup time.

Reported-by: syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2160e3.7c4039fe.7e963.0177.GAE@google.com/
Suggested-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 drivers/block/nbd.c | 36 ++++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b2b27f90a7ed..249045fd5cb3 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1240,35 +1240,39 @@ static struct socket *nbd_get_socket(struct nbd_device *nbd, unsigned long fd,
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 static struct lock_class_key nbd_key[3];
-static struct lock_class_key nbd_slock_key[3];
 
 static void nbd_reclassify_socket(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
-
-	if (!sock_allow_reclassification(sk))
-		return;
+	struct lock_class_key *key;
+	const char *name;
 
 	switch (sk->sk_family) {
 	case AF_INET:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET-NBD",
-					      &nbd_slock_key[0],
-					      "sk_lock-AF_INET-NBD",
-					      &nbd_key[0]);
+		key = &nbd_key[0];
+		name = "sk_lock-AF_INET-NBD";
 		break;
 	case AF_INET6:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET6-NBD",
-					      &nbd_slock_key[1],
-					      "sk_lock-AF_INET6-NBD",
-					      &nbd_key[1]);
+		key = &nbd_key[1];
+		name = "sk_lock-AF_INET6-NBD";
 		break;
 	case AF_UNIX:
-		sock_lock_init_class_and_name(sk, "slock-AF_UNIX-NBD",
-					      &nbd_slock_key[2],
-					      "sk_lock-AF_UNIX-NBD",
-					      &nbd_key[2]);
+		key = &nbd_key[2];
+		name = "sk_lock-AF_UNIX-NBD";
 		break;
+	default:
+		return;
 	}
+
+	/*
+	 * The socket is owned by user space and may already be in use, so
+	 * its spinlock must not be reinitialized and sock_allow_reclassification()
+	 * may fail at any instant.  Take the socket lock and reclassify the
+	 * held sk_lock instead, which lockdep explicitly supports.
+	 */
+	lock_sock(sk);
+	lock_set_class(&sk->sk_lock.dep_map, name, key, 0, _RET_IP_);
+	release_sock(sk);
 }
 #else
 static inline void nbd_reclassify_socket(struct socket *sock) {}
-- 
2.43.0

