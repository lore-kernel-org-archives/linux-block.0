Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466057;
	b=UVDwzsK7MdZlY11VuT87SWAbWXLggg4bM908KB1FxpSgz9tvvilwyHKt3W4Lo6fXaeAN
	 EHzrXoHivMTZZ2zNIJVnvSvC1fdp06mufwGwCxqZCMCJWnHTFRfXeGdad+Ve5VokSG5nV
	 UsVMIZOj2Ndj9wlUZLSmIItZKqkEqMWUu+5IYQUF9BVaSH8UgcSej38qKOr78mXsLF1yr
	 DnDax6T/iCxtHTbdVWd5ENcmNiKOTv5xODUlXbKZYL+5I5M32JnOHPTA66ibezBSUFnna
	 M6ULqEjPR8TAc4YWze1a64eHxsf8rEZuA+CAzb8UVsGCVBYXqRX1VqWfdJGuc+ua2LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fTddxrVO63bASWC58PSEkfNKZVgPx7KA7RYWtdSPMdY=;
	b=mEbGHjIqc+BmT6LCxugDDm8722SRwI6NsSEs2HEA6yUWqSxvoiXjkbhq9dfh7tyFzEb0
	 jnk9wPanevjeLjpLk6I1/lHQdYT8ner532rd++MAHFGreseC+QnJUHvmTcTw7VRUtRibL
	 0BUbMqNSm1UoVElbdWnQBuYPuGO5MrBVGEePP9xggcCXK07GLdPLbA3xfS35p1YitDH7B
	 ADkLjQxBMKyoo9oWhAeJTl1ugknEYAE2/+E8/D4s+QgE0jE1lqtzmtT1qYr9W2HPT+83m
	 tOwQw1TP+fa4hXJ62JuqhvcONYR9a4wvDv073usLKK3P/FV3KejUUIMaPxp7qABLhKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdPPTAT3;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB76606A690
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB76606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdPPTAT3
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866af72be6cso1065428a34.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466056; x=1799070856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTddxrVO63bASWC58PSEkfNKZVgPx7KA7RYWtdSPMdY=;
        b=BdPPTAT3jad2NkCibS31oZlLu3kzapnv1KRyHxPpxe7i6LHYkN+4jsqvmmHbWJOwTc
         Ka7ICMu9B/aFMTg/VqZOtvQUX1/Oaw1vG6NNYnDF1nZ6kmrae2tmmK2atk7JLpavnpmi
         g5LFnhbPFFNM5iA0khc+XZ9FDmVZPdZmeh0t5VqvSXqjCGt1aolubtwpIGM/PsdDh/98
         2hcQkwOyby6JXfftjcyGMPvML7wkSBCxPOhOj7mNR7fKjmwYgvz1lPpADZKE7AZAOVaJ
         XziFMLjd0T1PB1xNv5rSFORSQVCF3eP07dYCM08xL0byHKUJlaFMwQaiT6g9UZGeVkZV
         XUjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466056; x=1799070856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fTddxrVO63bASWC58PSEkfNKZVgPx7KA7RYWtdSPMdY=;
        b=ylK9J1ZdCNS8h4xJEJ3Fj/P/LlkduvlNJvXx0t6BK7zJTgDcVNL1JYtjO0em2Q5igc
         RmsvTL+inAgkvRQQ42JIZSRmdSoxDM68WXr3I+uc0tjMVudiQ05IntLh3xJuuo04LME0
         YTGmp7G+QRuIeJvos7vOBfrJxq6kSzKLRRIO0Al3jnYsZSLqGIowbJZ7eKqAqdI1oSwk
         xFfWBlGTFmV1TaNcHWJ6RhQPe6gVwgfV3wc/OpeOiNXAaX/agne64LhzQSRMgMZRAR51
         CCwRDERXIXF8rPrg+JK3GY1UWeV8CgC3anlRSliYxBhmDZfYQjq4d1hS505ixER//G8r
         EfeQ==
X-Forwarded-Encrypted: i=1; AL+hErFMdyGVIF2WlHBLaYR6/ufQtJ8XYA2vSSj/Wn2vd21nJR/4EeM/bmlYnoi1DV8iWl0wjYaNC0hEeJ/OLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFffkVLwYKlcD5QgX7hxyTOx9jLkRX6Y6iSyBhDSufFCk0juAgj
	1GWPHHL1OnCjrqJlk3z6Xnr2QCyRaFQt5f0JWuorSxbPt3ODSzof7XWr
X-Gm-Gg: AZFdTZevN7qwnmsj2vKzq8nHII3EenlxQDN1QaySkcMrrU8ERUknPTftDNmJQcYacWK
	uZaLTMgohGZmn6E/hVHojpgDKXnSt2v0ujlTgHZqIJDWW7SiEZSb17o2QN4+Ir1gQRXWVek2tpR
	PrScJDJ3OJLe1j7QcKoA3x1I0bUW0cknf5OMtZ9vwuxP3obMqmQXfSuBpnTpvNsd2ZU9sN99FsB
	L315C5JTgVTOQjyFef+hbOP8/rfaQIJxcK1uYve6nP0JvISWeaBr6pFiAd2mfKAB7Pz9suNK7SW
	5x6gp1MS6AokmcNQh5cC4CFJlHIcMzXtdqLmaEa0heRN5oWWyf7BROewSaAbrrAteorz6OrGqdm
	BH6pgHXTyOc42yoz4KOdW42IpfSZgBC6abVmzd9uWPvUzisu5Gjq9//KTKHjwvwFGJq0sg0a3Uq
	ckOBGcBXLUjjqKQSPNPFGSWuSqdqzWhI4+WzoRP4YmJLHwoo/5m2q91FXnt8mUngksERs7OFBL0
	dcYaZMTN+RJrM+3TgQPC+OfpvR3sqdmUmAial2XEjVQ3Vi3VUvv+UDS7QObnC388IES/yrLvKNM
	HaRp4xG5apuAUhmkuGm+v1AJe+wrimMW+TD3SnzQzH7PGlqb4/5yINNFUvNZPdrFf0pPj00zo4I
	VsfsjghYRMsWPqgeNoFINUZreizBKfZ4yJeD3cKfIOHkISToETvAg+dpzeEGflZRCOQKYWrfKb+
	vm7dfvXlv51fiaX5yBo8aZkKHzmZSv792iFGc2uvo=
X-Received: by 2002:a05:6808:178e:b0:4d6:90d4:6bb with SMTP id 5614622812f47-5899e4ba024mr18458429b6e.45.1798466055712;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Ming Lei <ming.lei@redhat.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 08/15] ublk: remove struct ublk_rq_data
Date: Mon, 28 Dec 2026 21:53:16 +0800
Message-ID: <20261228135323.3014430-9-tom.leiming@gmail.com>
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

From: Caleb Sander Mateos <csander@purestorage.com>

[ Upstream commit 7ba962f4d73b2b768c977db2c7cd9551798bba26 ]

__ublk_check_and_get_req() attempts to atomically look up the struct
request for a ublk I/O and take a reference on it. However, the request
can be freed between the lookup on the tagset in blk_mq_tag_to_rq() and
the increment of its reference count in ublk_get_req_ref(), for example
if an elevator switch happens concurrently.

Fix the potential use after free by moving the reference count from
ublk_rq_data to ublk_io. Move the fields buf_index and buf_ctx_handle
too to reduce the number of cache lines touched when dispatching and
completing a ublk I/O, allowing ublk_rq_data to be removed entirely.

[ Ming: adapted: 6.12.y has no zero copy and no auto-registered buffers,
  and it still queues requests by ublk_rq_data->node, so keep that
  struct and move only the reference count. It is a kref in 6.12.y: make
  it a refcount_t in struct ublk_io, and drop the two kref release
  functions. ]

Suggested-by: Ming Lei <ming.lei@redhat.com>
Signed-off-by: Caleb Sander Mateos <csander@purestorage.com>
Fixes: 62fe99cef94a ("ublk: add read()/write() support for ublk char device")
Reviewed-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20250620151008.3976463-3-csander@purestorage.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 96 ++++++++++++++++++----------------------
 1 file changed, 44 insertions(+), 52 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 8a37c405e9f6..244623fbad10 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -69,8 +69,6 @@
 
 struct ublk_rq_data {
 	struct llist_node node;
-
-	struct kref ref;
 };
 
 struct ublk_uring_cmd_pdu {
@@ -126,6 +124,17 @@ struct ublk_io {
 	int res;
 
 	struct io_uring_cmd *cmd;
+
+	/*
+	 * The number of uses of this I/O by the ublk server
+	 * if user copy is enabled:
+	 * - 1 from dispatch to the server until UBLK_IO_COMMIT_AND_FETCH_REQ
+	 * - 1 for each inflight ublk_ch_{read,write}_iter() call
+	 * The I/O can only be completed once all references are dropped.
+	 * User copy operations are only permitted if the reference count is
+	 * nonzero.
+	 */
+	refcount_t ref;
 };
 
 struct ublk_queue {
@@ -472,7 +481,6 @@ static blk_status_t ublk_setup_iod_zoned(struct ublk_queue *ubq,
 #endif
 
 static inline void __ublk_complete_rq(struct request *req);
-static void ublk_complete_rq(struct kref *ref);
 
 static dev_t ublk_chr_devt;
 static const struct class ublk_chr_class = {
@@ -609,34 +617,27 @@ static inline bool ublk_need_req_ref(const struct ublk_queue *ubq)
 }
 
 static inline void ublk_init_req_ref(const struct ublk_queue *ubq,
-		struct request *req)
+		struct ublk_io *io)
 {
-	if (ublk_need_req_ref(ubq)) {
-		struct ublk_rq_data *data = blk_mq_rq_to_pdu(req);
-
-		kref_init(&data->ref);
-	}
+	if (ublk_need_req_ref(ubq))
+		refcount_set(&io->ref, 1);
 }
 
 static inline bool ublk_get_req_ref(const struct ublk_queue *ubq,
-		struct request *req)
+		struct ublk_io *io)
 {
-	if (ublk_need_req_ref(ubq)) {
-		struct ublk_rq_data *data = blk_mq_rq_to_pdu(req);
-
-		return kref_get_unless_zero(&data->ref);
-	}
+	if (ublk_need_req_ref(ubq))
+		return refcount_inc_not_zero(&io->ref);
 
 	return true;
 }
 
 static inline void ublk_put_req_ref(const struct ublk_queue *ubq,
-		struct request *req)
+		struct ublk_io *io, struct request *req)
 {
 	if (ublk_need_req_ref(ubq)) {
-		struct ublk_rq_data *data = blk_mq_rq_to_pdu(req);
-
-		kref_put(&data->ref, ublk_complete_rq);
+		if (refcount_dec_and_test(&io->ref))
+			__ublk_complete_rq(req);
 	} else {
 		__ublk_complete_rq(req);
 	}
@@ -1126,15 +1127,6 @@ static inline void __ublk_complete_rq(struct request *req)
 	ublk_end_request(req, res);
 }
 
-static void ublk_complete_rq(struct kref *ref)
-{
-	struct ublk_rq_data *data = container_of(ref, struct ublk_rq_data,
-			ref);
-	struct request *req = blk_mq_rq_from_pdu(data);
-
-	__ublk_complete_rq(req);
-}
-
 static void ublk_do_fail_rq(struct request *req)
 {
 	struct ublk_queue *ubq = req->mq_hctx->driver_data;
@@ -1145,15 +1137,6 @@ static void ublk_do_fail_rq(struct request *req)
 		__ublk_complete_rq(req);
 }
 
-static void ublk_fail_rq_fn(struct kref *ref)
-{
-	struct ublk_rq_data *data = container_of(ref, struct ublk_rq_data,
-			ref);
-	struct request *req = blk_mq_rq_from_pdu(data);
-
-	ublk_do_fail_rq(req);
-}
-
 /*
  * Since __ublk_rq_task_work always fails requests immediately during
  * exiting, __ublk_fail_req() is only called from abort context during
@@ -1168,9 +1151,8 @@ static void __ublk_fail_req(struct ublk_queue *ubq, struct ublk_io *io,
 	WARN_ON_ONCE(io->flags & UBLK_IO_FLAG_ACTIVE);
 
 	if (ublk_need_req_ref(ubq)) {
-		struct ublk_rq_data *data = blk_mq_rq_to_pdu(req);
-
-		kref_put(&data->ref, ublk_fail_rq_fn);
+		if (refcount_dec_and_test(&io->ref))
+			ublk_do_fail_rq(req);
 	} else {
 		ublk_do_fail_rq(req);
 	}
@@ -1279,7 +1261,7 @@ static inline void __ublk_rq_task_work(struct request *req,
 			mapped_bytes >> 9;
 	}
 
-	ublk_init_req_ref(ubq, req);
+	ublk_init_req_ref(ubq, io);
 	ubq_complete_io_cmd(io, UBLK_IO_RES_OK, issue_flags);
 }
 
@@ -1489,7 +1471,7 @@ static void ublk_commit_completion(struct ublk_device *ub,
 		req->__sector = ub_cmd->zone_append_lba;
 
 	if (likely(!blk_should_fake_timeout(req->q)))
-		ublk_put_req_ref(ubq, req);
+		ublk_put_req_ref(ubq, io, req);
 }
 
 /*
@@ -2041,8 +2023,9 @@ static int __ublk_ch_uring_cmd(struct io_uring_cmd *cmd,
 }
 
 static inline struct request *__ublk_check_and_get_req(struct ublk_device *ub,
-		struct ublk_queue *ubq, int tag, size_t offset)
+		struct ublk_queue *ubq, struct ublk_io *io, size_t offset)
 {
+	unsigned int tag = io - ubq->ios;
 	struct request *req;
 
 	if (!ublk_need_req_ref(ubq))
@@ -2052,7 +2035,7 @@ static inline struct request *__ublk_check_and_get_req(struct ublk_device *ub,
 	if (!req)
 		return NULL;
 
-	if (!ublk_get_req_ref(ubq, req))
+	if (!ublk_get_req_ref(ubq, io))
 		return NULL;
 
 	if (unlikely(!blk_mq_request_started(req) || req->tag != tag))
@@ -2066,7 +2049,7 @@ static inline struct request *__ublk_check_and_get_req(struct ublk_device *ub,
 
 	return req;
 fail_put:
-	ublk_put_req_ref(ubq, req);
+	ublk_put_req_ref(ubq, io, req);
 	return NULL;
 }
 
@@ -2135,7 +2118,8 @@ static inline bool ublk_check_ubuf_dir(const struct request *req,
 }
 
 static struct request *ublk_check_and_get_req(struct kiocb *iocb,
-		struct iov_iter *iter, size_t *off, int dir)
+		struct iov_iter *iter, size_t *off, int dir,
+		struct ublk_io **io)
 {
 	struct ublk_device *ub = iocb->ki_filp->private_data;
 	struct ublk_queue *ubq;
@@ -2166,7 +2150,8 @@ static struct request *ublk_check_and_get_req(struct kiocb *iocb,
 	if (tag >= ubq->q_depth)
 		return ERR_PTR(-EINVAL);
 
-	req = __ublk_check_and_get_req(ub, ubq, tag, buf_off);
+	*io = &ubq->ios[tag];
+	req = __ublk_check_and_get_req(ub, ubq, *io, buf_off);
 	if (!req)
 		return ERR_PTR(-EINVAL);
 
@@ -2179,7 +2164,7 @@ static struct request *ublk_check_and_get_req(struct kiocb *iocb,
 	*off = buf_off;
 	return req;
 fail:
-	ublk_put_req_ref(ubq, req);
+	ublk_put_req_ref(ubq, *io, req);
 	return ERR_PTR(-EACCES);
 }
 
@@ -2187,16 +2172,17 @@ static ssize_t ublk_ch_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct ublk_queue *ubq;
 	struct request *req;
+	struct ublk_io *io;
 	size_t buf_off;
 	size_t ret;
 
-	req = ublk_check_and_get_req(iocb, to, &buf_off, ITER_DEST);
+	req = ublk_check_and_get_req(iocb, to, &buf_off, ITER_DEST, &io);
 	if (IS_ERR(req))
 		return PTR_ERR(req);
 
 	ret = ublk_copy_user_pages(req, buf_off, to, ITER_DEST);
 	ubq = req->mq_hctx->driver_data;
-	ublk_put_req_ref(ubq, req);
+	ublk_put_req_ref(ubq, io, req);
 
 	return ret;
 }
@@ -2205,16 +2191,17 @@ static ssize_t ublk_ch_write_iter(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct ublk_queue *ubq;
 	struct request *req;
+	struct ublk_io *io;
 	size_t buf_off;
 	size_t ret;
 
-	req = ublk_check_and_get_req(iocb, from, &buf_off, ITER_SOURCE);
+	req = ublk_check_and_get_req(iocb, from, &buf_off, ITER_SOURCE, &io);
 	if (IS_ERR(req))
 		return PTR_ERR(req);
 
 	ret = ublk_copy_user_pages(req, buf_off, from, ITER_SOURCE);
 	ubq = req->mq_hctx->driver_data;
-	ublk_put_req_ref(ubq, req);
+	ublk_put_req_ref(ubq, io, req);
 
 	return ret;
 }
@@ -2233,6 +2220,10 @@ static void ublk_deinit_queue(struct ublk_device *ub, int q_id)
 {
 	int size = ublk_queue_cmd_buf_size(ub, q_id);
 	struct ublk_queue *ubq = ublk_get_queue(ub, q_id);
+	int i;
+
+	for (i = 0; i < ubq->q_depth; i++)
+		WARN_ON_ONCE(refcount_read(&ubq->ios[i].ref));
 
 	if (ubq->ubq_daemon)
 		put_task_struct(ubq->ubq_daemon);
@@ -2985,6 +2976,7 @@ static void ublk_queue_reinit(struct ublk_device *ub, struct ublk_queue *ubq)
 		io->flags = 0;
 		io->cmd = NULL;
 		io->addr = 0;
+		WARN_ON_ONCE(refcount_read(&io->ref));
 	}
 }
 
-- 
2.56.1

