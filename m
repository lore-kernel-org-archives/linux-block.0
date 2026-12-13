Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171229;
	b=l0G/DcdMuL8HogzdgiuOtwr9cL4spakm+ux4YTbYI+21/qJQJGtDwx/+n/szeP6shHiq
	 aG/u0IzMQp4LnEL/maG9KsOy5LrDTypx2C6EVzHPf5XSWCg5HsHlQ9Qt/2UkLklAFdNXF
	 RS8mvApXx+FedU2N+qiBYb7aRxd7qqViAjpYIAtFR9+bxl7QLewJObKKjz/VRTa9YMZPY
	 WRgGefhVuATa3tatibjMmSuXi9RvDRrJM5bNWFm+IMOmrhCgK5uFYzxrEfzVCzYsCDh+q
	 yPOwnyexS3OdAPWBOe3RLTVkH0p1hktDNgRq8MOoej79jxVR9VYw3Jx9vs9bMiEtKVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=;
	b=OFUMbIXJujk6GM1o3vF8KvFGEoISj4u+70CAc1didQf0PS8mC1dl+vefcxlPjh+FW1FA
	 HDKKv6uhoCbvvJBV/j5U+SeFL+S7yMEP4BmnRDPh5wfVE1At65V98N+MrvX+vsbseTW8u
	 ygK2FT2xLyQWCF2pqf0hkm7DG4aKGr5N1cfDZ2qddmcETFsmY4I03MWBS704d7yFqaNC9
	 MKvMpumz5vxzY95dHXK+sQhucNNsW0kvOTWl1aTMXrcswYxaCOdkfgQL/2eqYiWmsz8N4
	 GVFfTFhbwjwQb2nna32jjaQHC09fkORMHlbzu/6iqJZtiBa6abKU9HFFm8xe5POQmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="FSs/QajK";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA52C606A327
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 14:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA52C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FSs/QajK
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1282474a91.1
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 06:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797171228; x=1797776028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=;
        b=FSs/QajKhec+fa81LlGcuAdqZQRHU8Wr4P9SfoMq0GCvbrH1I0f636I6mdyLAK3UMd
         biIHDyPudcec1gQqqZyNCck/RXZnFJgi34Bero1XOnJKsCiAjOkVUjD2GnzHrYN+IG1o
         wiEqwIWW0/nydvfXC5VdPmDUYZDe/36ZgKn6vmyFNDtSerlCUejpOyaZr92j6B8XB5jC
         svYuBcyYgMR8SKzfC9oOTsfXCiIGurnTdPk1waoyjCYmfgkUfMFL5JNk61u9AqycM18v
         ONWzVABTvSBofEGhID3LHzpZKHesUTumC4jIdhzhuz+g8irg8D1geBhWW/asDlCCHZjj
         6Qyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171228; x=1797776028;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=;
        b=LN86WxM8SNIKJtAEnY+jXMftqM4Si3/HKu2P2cxqbw2HPUYb1+aaULcBNF/CzkRDeS
         xiiZHukFVREYe/J5FZ6tBMZkF/hxawbTptGNZ7RPXEm0xiJWDe7AcA1dnueuCnIShAHV
         KDTzPvwfARNx/DguWFfbR/R9ebNrgkVu1eaFwgkNdy39JLdkeUdNjOJ5to0UVd+PXEc8
         iu+ZmsxAEub1gyeK6334qpDMgRneeD3MffvmzdZEOMP4x1BzqpzFKNz0Bj0NwnL8jgTW
         0ZG1xSFRIWQcHMKnXraMojJa2dexkfOUpdap9QT7iFL1R2IAtU3TUjBEwxsJKI/aKLNv
         GVug==
X-Forwarded-Encrypted: i=1; AL+hErFiw//ik1FRI/qCatGK6TGPWHhKcaVhaNlzN8jPsp7gtJMolAr2BLnxSAWN5kzbPQ9VSoZwXr6CDlaUFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHske6NbsRD4W6iQLOzfVSOXGrW/WkebwABhn9Da+8kkW1KcpB3
	cOwmbavMJRz56A9ljISBVz37DgVRosC/JfsIDRXGXjm0aZRd9ugeIY+4UraR26Os+nI=
X-Gm-Gg: AZFdTZcQYhLJQa7CKTcpo1I5wPqtFU+zc8Kg9Phum5LoIa4FcJOQ7ApNwyiAYuuDuvK
	oFVh/c6rBRemB8HQfRRuEuiKfx/nT2KGLcz8CND7IG6xgWzhtu/uWGyfLUgdANaIL1DurZGuVcy
	tsVZfDwLgAafcCK8QyMmXeyGHfuH7svgxnLzC8NJtvP4AdsxLXfR/ebRNIoy7T6ThjALlDRFuba
	rRudIRnD9vi8nuCJxx0E2Mr+4V/gYm0WwynPREYH2sGwkrLyQkuNiCm9v9WGZd1iUFOLRgQXOGP
	APDUV63LxeTVWOnFBOItORnFM2QIKP6QhvG0JBCQ3hj0widvjcBcwetpqmFbnsLXoyJu3zg9NRt
	S82jUKuJX5xVs+q6k2s4UoHmQZp4ldo0MBVAWfp26irKk0I1JvIBfcjfhFOvC71XaUbB9zB/SgN
	+YZkuZLR0Y7Mi9T25hhYBnJerOfZZ9IG2A8yIh7WEukBpp+zJ+WvzTQ/zyUZDrQZVNBoRUKR7AC
	csOSWn8yj4rMTYRr1z89YCOhGx6skTHkNrISzM7sNNsjop75kD6X/kEEun/ODEbRSYkZHUzQcwX
	yLEqTM6S5j1tOGKPxGjAIkPJN83zGbNW16jF2G8k1KMT47PMJ4phtTgx0jQA5AEbBQKfgKnZPAq
	FJowDFlJWcO+xMBkQm9nUBZ44pZEEgdhUssSr+yDyNfr08YIC
X-Received: by 2002:a17:90b:4a05:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b8e07595acmr3244403a91.66.1797171227994;
        Sun, 13 Dec 2026 06:13:47 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm12001400a91.5.2026.12.13.06.13.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:13:47 -0800 (PST)
Message-ID: <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk>
Date: Sun, 13 Dec 2026 07:13:46 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in
 iocb_bio_iopoll()
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>, linux-block@vger.kernel.org
Cc: hch@lst.de, kbusch@kernel.org, sagi@grimberg.me,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 8:48 PM, Yehyeong Lee wrote:
> iocb_bio_iopoll() calls into ->poll with the RCU read lock held.
> nvme-tcp's ->poll handler takes the socket lock, which may sleep:
> 
>   BUG: sleeping function called from invalid context at net/core/sock.c:3910
>   in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 154, name: x1poll
>   RCU nest depth: 1, expected: 0
>   locks held by x1poll/154: 4
>    #1: (rcu_read_lock){....}-{1:3}, at: iocb_bio_iopoll+0x25/0x130
>    #3: (sk_lock-AF_INET-NVME){+.+.}-{0:0}, at: nvme_tcp_try_recv+0xcb/0x520
>   Call Trace:
>    __might_resched+0x31c/0x520
>    lock_sock_nested+0x47/0xd0
>    nvme_tcp_try_recv+0xcb/0x520
>    nvme_tcp_poll+0x141/0x3f0
>    blk_hctx_poll+0xf0/0x1f0
>    bio_poll+0x1a4/0x480
>    iocb_bio_iopoll+0x78/0x130
>    io_do_iopoll+0x4f0/0xd20
> 
> The RCU read side is only there to keep @bio from being freed while it is
> dereferenced, because the bio cache uses SLAB_TYPESAFE_BY_RCU.  It is not
> what keeps the queue, the hardware queues or the requests alive: the
> q_usage_counter reference does that.  The hctx array is only reallocated
> once a queue freeze has completed, which cannot happen while that
> reference is held.
> 
> So for the blk-mq case resolve the device, the queue and the cookie under
> RCU, grab the queue reference, and drop the RCU read lock before polling.
> A stale cookie is only a hint and is already handled by blk_mq_poll(), and
> nothing past the rcu_read_unlock() dereferences the bio or the block
> device.  The passthrough path dropped its RCU read lock for the same
> reason in commit a7a7dabb5dd7 ("nvme: core: don't hold rcu read lock in
> nvme_ns_chr_uring_cmd_iopoll").
> 
> Bio based drivers are passed the bio itself in ->poll_bio, so that case
> keeps the RCU read lock.

Have to say I hate this patch - it open codes and duplicates a bunch of
code, but worst of all it's fixing the problem in the wrong way and adds
overhead to the normal path. Nobody else sleeps in ->poll, so you work
around the issue in the core rather than fix the one problematic
nvme-tcp case. Nope.

Let's fix it where the problem is at, something like the below.

diff --git i/drivers/nvme/host/tcp.c w/drivers/nvme/host/tcp.c
index 0a21860e9ada..270a4ef9aef7 100644
--- i/drivers/nvme/host/tcp.c
+++ w/drivers/nvme/host/tcp.c
@@ -1476,6 +1476,21 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 
 static int nvme_tcp_recv_tls_record(struct nvme_tcp_queue *queue);
 
+/*
+ * nvme_tcp_recv_skb() handles its own errors, so a queue that is still
+ * enabled failed inside read_sock() or while reading a TLS record.
+ */
+static void nvme_tcp_recv_failed(struct nvme_tcp_queue *queue, int consumed)
+{
+	if (likely(consumed >= 0 || consumed == -EAGAIN || !queue->rd_enabled))
+		return;
+
+	dev_err(queue->ctrl->ctrl.device, "queue %d: receive failed: %d\n",
+		nvme_tcp_queue_id(queue), consumed);
+	queue->rd_enabled = false;
+	nvme_tcp_error_recovery(&queue->ctrl->ctrl);
+}
+
 static int nvme_tcp_try_recv(struct nvme_tcp_queue *queue)
 {
 	struct socket *sock = queue->sock;
@@ -1509,23 +1524,41 @@ static int nvme_tcp_try_recv(struct nvme_tcp_queue *queue)
 			clear_bit(NVME_TCP_Q_TLS_RECORD, &queue->flags);
 		}
 	}
-	/*
-	 * nvme_tcp_recv_skb() handles its own errors, so a queue that is
-	 * still enabled failed inside read_sock() or while reading a TLS
-	 * record. Handle it before release_sock() processes the backlog.
-	 */
-	if (unlikely(consumed < 0 && consumed != -EAGAIN &&
-		     queue->rd_enabled)) {
-		dev_err(queue->ctrl->ctrl.device,
-			"queue %d: receive failed: %d\n",
-			nvme_tcp_queue_id(queue), consumed);
-		queue->rd_enabled = false;
-		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
-	}
+	/* Handle a failure before release_sock() processes the backlog. */
+	nvme_tcp_recv_failed(queue, consumed);
 	release_sock(sk);
 	return consumed == -EAGAIN ? 0 : consumed;
 }
 
+/*
+ * Receive for ->poll, must not sleep. Called from iocb_bio_iopoll() inside an
+ * RCU read side section. Handle it like softirq.
+ */
+static int nvme_tcp_poll_recv(struct nvme_tcp_queue *queue)
+{
+	struct socket *sock = queue->sock;
+	struct sock *sk = sock->sk;
+	read_descriptor_t rd_desc;
+	int consumed, ret = 0;
+
+	rd_desc.arg.data = queue;
+	rd_desc.count = 1;
+	local_bh_disable();
+	bh_lock_sock(sk);
+	if (!sock_owned_by_user(sk)) {
+		queue->nr_cqe = 0;
+		consumed = sock->ops->read_sock(sk, &rd_desc,
+						nvme_tcp_recv_skb);
+		nvme_tcp_recv_failed(queue, consumed);
+		ret = queue->nr_cqe;
+		if (unlikely(consumed < 0 && consumed != -EAGAIN))
+			ret = consumed;
+	}
+	bh_unlock_sock(sk);
+	local_bh_enable();
+	return ret;
+}
+
 static void nvme_tcp_io_work(struct work_struct *w)
 {
 	struct nvme_tcp_queue *queue =
@@ -3420,14 +3453,19 @@ static int nvme_tcp_poll(struct blk_mq_hw_ctx *hctx, struct io_comp_batch *iob)
 	if (!test_bit(NVME_TCP_Q_LIVE, &queue->flags))
 		goto out_unlock;
 
+	/*
+	 * kTLS receive sleeps. io_work is queued from ->sk_data_ready() as
+	 * long as NVME_TCP_Q_POLLING is clear, leave a TLS queue to it.
+	 */
+	if (nvme_tcp_queue_tls(queue))
+		goto out_unlock;
+
 	sk = queue->sock->sk;
 	set_bit(NVME_TCP_Q_POLLING, &queue->flags);
 	if (sk_can_busy_loop(sk) && skb_queue_empty_lockless(&sk->sk_receive_queue))
 		sk_busy_loop(sk, true);
-	ret = nvme_tcp_try_recv(queue);
+	ret = nvme_tcp_poll_recv(queue);
 	clear_bit(NVME_TCP_Q_POLLING, &queue->flags);
-	if (ret >= 0)
-		ret = queue->nr_cqe;
 out_unlock:
 	mutex_unlock(&queue->queue_lock);
 	return ret;

-- 
Jens Axboe
