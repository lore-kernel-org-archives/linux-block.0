Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257972;
	b=WUArv8arUFXfvVlK3nIB0ngYUqlhCpts5iNPHCejNF0dZjDmc85KgeSIRw4x8+5T+0bu
	 TpK/I7H+4YuwtDYlfoSbO+0pDaZUITT+pd8gTyzgYl5XTv3NG46r1rAdS1FBqUxLtgvv/
	 pNukWfprnF+dfud23uRVLX8PE/y33icBviUZ+iFG7Zvg4CrepIXATz5qB5uC+jtJHf3P3
	 ufWTKZ13IW2NVD803JZy6wIudQMRiAqrihTj2kbV+MLZmRHrhlx1cpkAlomQB94PYuuCD
	 GfpCJN+6RAxz5pXgM/j1AAwx5k4N2rf+ovJwao6bpwORkEgf3kXuBpOuzGlfWUHJP3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
	b=IogvxB5hccbLxEds0CE/XpSQhD0kPq5Xu5GrSFfy7yLNt3ODO3oGSSAkIOSq2M8LI16J
	 27FyeKa2Z4rVAIXmuSG4oyuBYCfn+XaBO+z/q8n1JMCi6Xcq8nOfCL3LNGLwO4kTsTE8W
	 bLBTydpM7EDuSYki1Iwlg+E6iFkebXxr6n5D130hdBTEIoZKoDjoW86A+AMTUwGQQJbxi
	 duEQvcS3tNte6N4kZ7BuFsU97Edh9MlXLz79PysVOQefjGrdqBSxxgft5lczACT09bPpb
	 c1bl7x1UkZ/JXytvMjWUBSPGYbTPVVh9ovnpwtq/7EdTFE6ZAOsyvgp5QN9L4ekSlAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtv73wyQ;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9AB606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 00:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtv73wyQ
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71b45386310so6738188eaf.3
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 16:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257971; x=1796862771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
        b=xtv73wyQfR/YV7TvDYYLaPQgIXawMTZ8Fz9w/EkbeSL2jkUtG+DcGp8UEbGI8ozZLC
         vdIKWvOVUzUC/wdvUJiRQg6b4DxW13uUCHPhh7oiZRWpIbwxVXXZHbKjS1Y8WJUAleCM
         ZUDDAnUeLvn48WKlDdDhLtHVXnonqYzAvYjAfgfXl7rLMLXOFc0BfL+IZbc3X/duU62/
         Get7NUlCsxTD9hcIxzyom0sHStfmc+6ogBzoItfBgXnEy+IiSnwex44IMi5AtF6p1lPa
         pELf5mqc5s6qDw4E/xGpLKIw5MDF/gG4X337yjkkB0N4y07xe+GDkhS7XLEiDwvyYofA
         9m3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257971; x=1796862771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
        b=KAkU1XPPqD0tYV5qLDZ0ykF8JykkDIwT5GjxpSx0AdGFciLtEjWU0m2qa7tcyPP2/c
         ORGLHJvicF32r9+pyeiW4CZaZG2eUtBrRsYbGHXRHzAdlzjIvGo+Cjlo852ih+IF7mw2
         vd+Ld/G0TYxAZGLsqAh+SjAq8scCEMXk/uz5A+wY6YagwyUcyHB/Qa0N4cosvM1h31J8
         MERdnmgPBLXZjZL96k9phrX8xy+6yWtgnJcNJzAiIKg2ur8kdgvhncT+hPdiUhwxbPMs
         mhn21MzXBz0uu1PFf5ydnJTq5utuszFKUNM1hZ8hAG/ZtuclPAZYzyoXNqGpuwUaxs/d
         dxQA==
X-Forwarded-Encrypted: i=1; AL+hErEq020ytVap9fNbK++R0syDPlhGWzZZnveVOrmIIPMcameKbWWlmEbsfLYlJH8HoKn2Up7nezu9FOsQuA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8XporsL1PnsI2qoM0LjYR2dKUeg//gyvIKVwkWZjCIsQgok3rE
	pUPqKRVG+sc7MAuX1fqMp7P0ZXo1Qu0DTt+CsUimwQVSL2B0BbmmXYCy
X-Gm-Gg: AZFdTZfBp54vWoZSxQWNaYnAbdZ1/ePqb/ITZSglq6VWQ0B8bwmFSbtfmcTlbgLk3nV
	OCWD/BPXFe98Z1WTtldPsWtlEyRO0sy+5qGSbOYCO4ItZ8TPpyOlIuuBllIT8bDpeUjSXFbbmpx
	/aDSjJyV+D8g7e9pdu1fStnNjAJRl3o3YR+CWJJWpYcjG6sJZ/Ml1zChaCeWX7IvI1fidvtwEW+
	soIZSifjRNABlYijr5TJ4VWkCejD+tcrJrFhHucO3BL7AKXIkgpG5srsR8tTG+5ga5at8z60/rz
	3nkO2QVeCFdCLewK9Ah4skzU0ptObzAsL8xSOUG5YkwNU05+MWWf7B4XJPsdpACw1sHXkQhXpiL
	icfxYfv3iQzKV+rAlZ+gurfHbc1dOqQFD7Cu521tj9L9ccqoeIua1uJ3FGhQut6AujSKZmGV0mv
	lKPyTcH8AmCsO/Sfjb0mbq1n/sW9ZGfAExcjdcZ/W7jUOKVWa34ZZvAZIXXzQQiU6ys+70D68Ea
	DC3voP+RWX+IC43I9jHgYhuAcm8mrq+ThgNLVe2tJQ9Dot+YESA7p2n97glDRCkVOnbAVbuY3ll
	Ye6pUZbFn95gwxXYLSf79Xfr2Nw5I8frCWBRRtvfojueUKljdIe+HFhITENLXc8EJsolgulnUbY
	I3OLWhoTTufDUWjJGBQMfwvrf88tuEbzYoqVyYu2kYJ3AZGkyOVol9N8bnw==
X-Received: by 2002:a05:6820:2209:b0:71b:bfbf:c524 with SMTP id 006d021491bc7-71bbfbfd7dcmr11251563eaf.59.1796257970746;
        Wed, 02 Dec 2026 16:32:50 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm32213309a34.22.2026.12.02.16.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:32:50 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/5] ublk: fail READ/WRITE if the result from the server is invalid
Date: Wed,  2 Dec 2026 18:32:31 -0600
Message-ID: <20261203003236.1514775-3-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203003236.1514775-1-tom.leiming@gmail.com>
References: <20261203003236.1514775-1-tom.leiming@gmail.com>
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

__ublk_complete_rq() passes io->res from the server straight to
blk_update_request(). If it isn't a multiple of the logical block size,
the data moves by io->res bytes but the start sector by io->res >> 9,
so the requeued rest is read or written at the wrong place.

Fail a READ or WRITE with -EIO if io->res isn't a multiple of the
logical block size or is larger than the request, as is already done
for a READ that returns 0. Fail a WRITE that returns 0 too, so that it
can't be requeued forever once a short WRITE is completed by io->res
again.

The byte count of a READ's data that is copied only in part from the
server's buffer has the same problem. Fail the READ if that count isn't
a multiple of the logical block size.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
---
 drivers/block/ublk_drv.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 0699f22714fd..10dd20e7a3de 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1488,6 +1488,23 @@ static inline bool ublk_need_unmap_req(const struct request *req)
 	       (req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_DRV_IN);
 }
 
+static inline bool ublk_req_is_rw(const struct request *req)
+{
+	return req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_WRITE;
+}
+
+/*
+ * A short READ or WRITE is completed by @bytes and its rest is requeued.
+ * @bytes has to be whole logical blocks, so that the rest starts at the
+ * right sector, and not zero, or the request is requeued forever.
+ */
+static inline bool ublk_short_rw_valid(const struct request *req,
+				       unsigned int bytes)
+{
+	return bytes && bytes < blk_rq_bytes(req) &&
+		IS_ALIGNED(bytes, queue_logical_block_size(req->q));
+}
+
 static unsigned int ublk_map_io(const struct request *req,
 				const struct ublk_io *io)
 {
@@ -1577,15 +1594,21 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	blk_status_t res = BLK_STS_OK;
 	bool requeue;
 
-	/* failed read IO if nothing is read */
-	if (!io->res && req_op(req) == REQ_OP_READ)
-		io->res = -EIO;
-
 	if (io->res < 0) {
 		res = errno_to_blk_status(io->res);
 		goto exit;
 	}
 
+	/*
+	 * The result of READ and WRITE is the number of bytes done. Fail an
+	 * invalid one: more than the request, not aligned, or nothing done.
+	 */
+	if (unlikely(io->res != blk_rq_bytes(req)) && ublk_req_is_rw(req) &&
+	    !ublk_short_rw_valid(req, io->res)) {
+		res = BLK_STS_IOERR;
+		goto exit;
+	}
+
 	/* shmem zero copy: no data to unmap, pages already shared */
 	if (!need_map || !ublk_need_unmap_req(req) ||
 	    ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag))
@@ -1600,7 +1623,7 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	 * Re-read simply for this unlikely case.
 	 */
 	if (unlikely(unmapped_bytes < io->res)) {
-		if (unlikely(!unmapped_bytes)) {
+		if (!ublk_short_rw_valid(req, unmapped_bytes)) {
 			res = BLK_STS_IOERR;
 			goto exit;
 		}
-- 
2.56.1

