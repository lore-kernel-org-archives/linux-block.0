Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663041;
	b=eYK2Cqd1eFYWAe1IWaAJfWGgRbQg9+kmGZO0nVh73mwZGeMYlXVs/RPHbApJvg8HZmxK
	 repCan64IePahqTYc0j8+c2qX6us4P8idltUY7VnJtryvhKPUCLONsg/Qh3iStzCIthsw
	 Znq3sOJQp6BYHmAW4hXtJpmwpslWmokrZCoXttHnujaXL9Okp/Q8cwL2SbM6fqhIMWJVL
	 S1UzQxi3VVwR4Wop9Vdcs3o2mybVgywa/NwNOWvjvwJy0o51oUCpkxz10W2Nqz/2UXtk5
	 nHGUXru1KAMQducCFoFTa13ggpz+Ye44ONvWMoht1/H5nky86l+vOJvD8hto3YWpN5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663041;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OqrdyDCtkPaAyh2Tr7xAIl7tvzGIE4o2o+MnngVmtXs=;
	b=SFAJNltoPnVN9FCIZ/vNtJh7OvEtu05dRvkAM/eH3Ek6Zi5N90FkJg02GMtajrGRfnEZ
	 FEmlSv5HcGhLPHeXnqRxWPNjgrJuMsBdVoOlZHO4y0fuaL6T3eDAgz2vFwLa33w8zRph9
	 sXkh7H2sIGLnTC07Yb8YNLWVNqa2qAEfi+vs7XazavK3h3IK66N2J2aB+dkinWl4pu8Gz
	 Vqb6BZG2v5q4YEvWOeHuF70PGRB/u27WaCi99L4SCd5A3Wa3NKabTxTlfAfuZgzD+cQzK
	 ralpbtiayoxgt1ieMpJorbBPEpHgHu5V6SkHURrsw14ejd+iAFpS1djANesFX3inY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RmSofhe3;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353F6606A336
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 06:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 353F6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RmSofhe3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797663030; bh=OqrdyDCtkPaAyh2Tr7xAIl7tvzGIE4o2o+MnngVmtXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RmSofhe3VQx31RvUcPI/f2eT8c+DnDyQSO48e/oRGRrfNXxgqY7IF/mlPH1a5Bmdy
	 OR9SrJ6NSPgJdwZYVMlHltO701+i7lL+5bV52vMeA/P13hlVfoyAqRaUfB57C73CBy
	 vtzSvkYkplhVcmt06dH0pDWzgI3sog0lVfX5MXuY=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id C9A80068; Sat, 19 Dec 2026 14:50:26 +0800
X-QQ-mid: xmsmtpt1797663028tasg5vkcs
Message-ID: <tencent_AFF2DF4D64B83F62CF13DCEE4BD2AA2C3008@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJQ6Sfm5w8eYWtzxFei69KBexcclC200q/OUvT9UDUy/tz3OhisZ
	 SIus6LXihtivaRId1Iur8ADq+iIP1C/rfbDxXogBFqUCMTozuC4qnVyFyiT87DKHRkxbW/J+8mTW
	 TbtWBexw+uBIsShTf4uS8m6CfFNy/kw9dn0Ck22fqaBXRXPhNANACe+NLmf0Qo4Aiy09F6wWjzuu
	 9YoM/sRhzFt24ZK0b4zG7bFlCfPa6T/Qmq8Z9oE8X69YrwlZ/ngxNizLkJVI/6SWOdp+HveKgVM6
	 AlkcsIigiQWXFNDGTgji0gL/hGYk2edD6Dk+SGygS9AUj85n6ToAR1/u+lnLMMx3U4EY0YvwjB5M
	 iluyuXeB+fvF4NgDxRHlHyg7ZBO367/2oV8ykJyBr6VziUqxCgLZ/KxLNKMqwTV7N6KGTbBe+ZtR
	 NGyv3AV/PmPhFN4gMR5bhhmhMzNAq8ur8mdR/LoI/E45+Os20zWPy6HnSeD6lCBLeI7yfs1uBwUQ
	 mA42k7UN4BOFhab+54DKGmhRsbJVczRmyI/K+1KWeY8UWWE0615/bA0dNWrh9X1N8hvGkRSbyJEn
	 cVWOSaUFY/9KV+mIiG19XOXm9gvD9pUjrBD2MBLsT3mBZLJer5a+ClZFpxUE7AsFgk3aoVJupQTA
	 Kn4tdczbO8cIZGN3hDiYba+ye0SiVcnDPwW8lonrtRIvbTwq9ta2AZO/KLcVLbNWi11aU3u0C3su
	 +O35ofwTJi5BNtItAmqJBqk6kn8bUnoyk2aSowqjHoB0KDyscMUvp9L3Jfsx9oM9zj+HrIEO2NUR
	 nBtlEItlhSqRLAOpg2JcbdM6K34R1GmLg1fgNePtG6aOIfk3OelWe0T+RKF4+crN75ianmf6+Tpq
	 zWKT8jdase9AAnSxAowB2PlkqdPhSxIqA5jPFxsShJl69r0xiwy9TGA4Hyw5x6Gu+/UGDbCNTV/a
	 bVMU8EuCfNNQ5YytBlPwvre1XZ/r3QzqiHKTAWX4qkMH/wfrkYPgR2Mni8nTYtFFF2H3L7K0Ht1P
	 ncNZKnj82hZtK/6hG+AXSeKhniAA4eVG6Wd65yXJit13dPkPY+dxj2n13Pi/p5q0evElN6IPAC3b
	 AYsSc0
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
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
Subject: [PATCH 2/2] nbd: defer socket shutdown to a workqueue
Date: Sat, 19 Dec 2026 14:50:26 +0800
X-OQ-MSGID: <20261219065026.1886021-2-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219065026.1886021-1-847807867@qq.com>
References: <20261219065026.1886021-1-847807867@qq.com>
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

nbd_mark_nsock_dead() calls kernel_sock_shutdown(), which takes the
socket lock via inet_shutdown(), while holding &nsock->tx_lock and,
transitively, the block layer chain (q_usage_counter, elevator_lock,
set->srcu, cmd->lock).  Combined with generic edges on the other side --
a setsockopt() on the same socket records sk_lock -> cpu_hotplug_lock
(TCP_TX_DELAY static branch enable), and cgroup_attach_task_all()
records cpu_hotplug_lock -> cgroup_threadgroup_rwsem while fs_reclaim
links threadgroup_rwsem to block IO -- lockdep reports a false "possible
deadlock in cgroup_attach_task_all" cycle.

Move the shutdown to system_percpu_wq, carrying its own file reference
so the socket stays alive even if user space closes the fd in the
meantime.  Fall back to a synchronous shutdown if the allocation fails.

Reported-by: syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=95c9d8eea222a3da64f8
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 drivers/block/nbd.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 249045fd5cb3..ef1a0066a4c2 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -77,6 +77,11 @@ struct link_dead_args {
 	int index;
 };
 
+struct sock_shutdown_args {
+	struct work_struct work;
+	struct socket *sock;
+};
+
 #define NBD_RT_TIMEDOUT			0
 #define NBD_RT_DISCONNECT_REQUESTED	1
 #define NBD_RT_DISCONNECTED		2
@@ -303,6 +308,16 @@ static int nbd_disconnected(struct nbd_config *config)
 		test_bit(NBD_RT_DISCONNECT_REQUESTED, &config->runtime_flags);
 }
 
+static void nbd_sock_shutdown_work(struct work_struct *work)
+{
+	struct sock_shutdown_args *args = container_of(work,
+					struct sock_shutdown_args, work);
+
+	kernel_sock_shutdown(args->sock, SHUT_RDWR);
+	fput(args->sock->file);
+	kfree(args);
+}
+
 static void nbd_mark_nsock_dead(struct nbd_device *nbd, struct nbd_sock *nsock,
 				int notify)
 {
@@ -316,7 +331,24 @@ static void nbd_mark_nsock_dead(struct nbd_device *nbd, struct nbd_sock *nsock,
 		}
 	}
 	if (!nsock->dead) {
-		kernel_sock_shutdown(nsock->sock, SHUT_RDWR);
+		struct sock_shutdown_args *args;
+
+		/*
+		 * Take the socket lock via inet_shutdown() only from a
+		 * workqueue: this path runs under tx_lock and other block
+		 * layer locks, and recording sk_lock -> cpu_hotplug_lock
+		 * (e.g. from a later setsockopt() on the same socket) with
+		 * those locks in the chain closes lockdep cycles.
+		 */
+		args = kmalloc_obj(struct sock_shutdown_args, GFP_NOIO);
+		if (args) {
+			args->sock = nsock->sock;
+			get_file(args->sock->file);
+			INIT_WORK(&args->work, nbd_sock_shutdown_work);
+			queue_work(system_percpu_wq, &args->work);
+		} else {
+			kernel_sock_shutdown(nsock->sock, SHUT_RDWR);
+		}
 		if (atomic_dec_return(&nbd->config->live_connections) == 0) {
 			if (test_and_clear_bit(NBD_RT_DISCONNECT_REQUESTED,
 					       &nbd->config->runtime_flags)) {
-- 
2.43.0

