Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238190;
	b=tZrYN2TmamvU8VtfqkjDtx7s7yGwsCW1xsdSnpYBSNNq4Ix418KhhwZQAEQcNkDxBCU4
	 0Fv5zRkjWieHlq/WTpNQXpJhq9Irob4GVb7YKEhO/HFrFORtGM1ewTbVwPp9Yl2TGIxuP
	 csgKOVi2WhHGE6xTxT7bmACqC8Xzr0awGfxaf7Ojq0QfT6SPjaAjRVK4gZt+jW4lgI8al
	 9+FjOR/corHxyjjGqPy/ZPQZQfMg1x9Xfbm7BPRAveMLqpc3ejV7p5VVM1Mmo43wCW2sE
	 73VIDqzHW4uCtDvgKXoWRMzUQa7jiVSATaFvzPg/TQ9FEgz2ZTSz35R5/YaqNeAeOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238190;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=QV1iuaLLT2P7O5RGeBjj1dEAYhcg/Ea81Y72AIO5m3c=;
	b=flh8BravZAElYumWY3kNq9PvviO5VVXjG8/yHXP+yG9AbAO4fgAyT87wnMOeR4wYrkPu
	 zYSr+6koHajJkzVyNl2YmTO2LttG3cRnUiJghErHYg6RutMeMOXeJF2N6dU2/Ra5rPulH
	 kjZlY213l98/mbzTTb7t3BaI2o2v8fFgRgxq/E6rleO5duOtSQG/jrXdq8QYUVaoMK7wW
	 0eh/q0FUrNu2lCZUk1Z8mFaQ3V9UUEAoD45O11LQikyMkODH0bLZSR1zdBYW6JWlE900i
	 7ZI14JQxo4tbgCbswypO68RmShBwc5nI3+cQfe9y5uOPSx84ZLuHVR5KCUGGccPARbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380B7606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 08:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jnv4l4dtZzMls4;
	Mon, 14 Dec 2026 09:49:43 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-block@vger.kernel.org,
	nbd@other.debian.org
Cc: Brahmajit Das <bdas@suse.de>,
	syzbot+38cb8629e443a9be91ff@syzkaller.appspotmail.com
Subject: [PATCH] nbd: refuse sockets whose lock cannot be reclassified
Date: Mon, 14 Dec 2026 14:19:30 +0530
Message-ID: <20261214084930.204893-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6b10099c.3ba11d86.1c9c77.0033.GAE@google.com>
References: <6b10099c.3ba11d86.1c9c77.0033.GAE@google.com>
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
X-Rspamd-Queue-Id: 4jnv4l4dtZzMls4

From: Brahmajit Das <bdas@suse.de>

Since commit 9280e6edf656 ("nbd: don't warn when reclassifying a busy
socket lock"), nbd_reclassify_socket() silently skips reclassification
when sock_allow_reclassification() reports that the socket lock is held.
NBD sockets come from a user supplied fd, so this happens whenever user
space or softirq processing holds the lock at the moment of
NBD_SET_SOCK or a netlink (re)connect.

NBD then goes on to use a socket that is still in the generic
sk_lock-AF_INET class, which is shared with every other TCP socket.
User space sendmsg() on any TCP socket records
sk_lock-AF_INET -> mmap_lock, while NBD records
q_usage_counter -> cmd->lock -> tx_lock -> sk_lock-AF_INET when it
shuts the socket down from recv_work(). With a filesystem on the NBD
device this closes a lockdep cycle, for example through btrfs tree
locks:

  WARNING: possible circular locking dependency detected
  ...
  -> #6 (sk_lock-AF_INET){+.+.}-{0:0}:
         lock_sock_nested+0x41/0x100 net/core/sock.c:3909
         inet_shutdown+0x6a/0x390 net/ipv4/af_inet.c:913
         nbd_mark_nsock_dead+0x2cb/0x550 drivers/block/nbd.c:319
         recv_work+0x1d14/0x1e30 drivers/block/nbd.c:1030

This is the false positive that commit d532cddb6c60 ("nbd: Reclassify
sockets to avoid lockdep circular dependency") set out to avoid.

The class of a lock that somebody else may be acquiring cannot be
changed safely, not even with lock_set_class() while holding the socket
lock and its spinlock: a CPU spinning on the lock is already inside
lockdep and can observe a mismatched key and name, which triggers a
lockdep warning of its own.

Retrying until the lock looks free is no good either: it makes us
reinitialise the lock right when it is handed to the next waiter.

So fail with -EBUSY instead of using a socket that lockdep cannot tell
apart from all other sockets. This only changes behaviour with
CONFIG_DEBUG_LOCK_ALLOC, and user space can retry.

Reported-by: syzbot+38cb8629e443a9be91ff@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=38cb8629e443a9be91ff
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")
Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 drivers/block/nbd.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b2b27f90a7ed..c09a3c62fa0d 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1242,12 +1242,20 @@ static struct socket *nbd_get_socket(struct nbd_device *nbd, unsigned long fd,
 static struct lock_class_key nbd_key[3];
 static struct lock_class_key nbd_slock_key[3];
 
-static void nbd_reclassify_socket(struct socket *sock)
+/*
+ * The socket comes from a user supplied fd, so user space or softirq
+ * processing may hold its lock while we try to reclassify it, and
+ * reinitialising a lock that is in use is not safe.  Do not use a socket
+ * that is left in the generic class either: lockdep would then tie the
+ * NBD I/O path to every other socket of that family and report false
+ * deadlocks.  Let user space retry instead.
+ */
+static int nbd_reclassify_socket(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
 
 	if (!sock_allow_reclassification(sk))
-		return;
+		return -EBUSY;
 
 	switch (sk->sk_family) {
 	case AF_INET:
@@ -1269,9 +1277,14 @@ static void nbd_reclassify_socket(struct socket *sock)
 					      &nbd_key[2]);
 		break;
 	}
+
+	return 0;
 }
 #else
-static inline void nbd_reclassify_socket(struct socket *sock) {}
+static inline int nbd_reclassify_socket(struct socket *sock)
+{
+	return 0;
+}
 #endif
 
 static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
@@ -1296,7 +1309,9 @@ static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
 	sock = nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
-	nbd_reclassify_socket(sock);
+	err = nbd_reclassify_socket(sock);
+	if (err)
+		goto put_socket;
 
 	if (!netlink && !nbd->task_setup &&
 	    !test_bit(NBD_RT_BOUND, &config->runtime_flags))
@@ -1356,7 +1371,11 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_device *nbd, unsigned long arg)
 	sock = nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
-	nbd_reclassify_socket(sock);
+	err = nbd_reclassify_socket(sock);
+	if (err) {
+		sockfd_put(sock);
+		return err;
+	}
 
 	args = kzalloc_obj(*args);
 	if (!args) {
-- 
2.56.1

