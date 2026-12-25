Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220860;
	b=0FT8OBcLgvXA4u5YNFMDDmL51finQ+mN00Cikc954zoWepcaB4g01+eL+zOpogLyD7hH
	 7nsOUTqY3qAA+/ASZdzrXafIaLeiF2iZ8TUZKvH6zeMBrpcKr2PiaKQ2BGZxbkfwNRhWg
	 iNYw4STDqS6VZUVEYy5+KMAaybvdJEOa/Z2o6W9K1CdcbFtZAEfHZGeyGx3ynMxkE2ZwM
	 2krU4HqLdbn/JF66/daQ/6HhkTjKMdS6/77LtaPCaRdFEKgYA8L67SdDLOSIIVhtebfc8
	 /mg6xVlW46M416qNryg2n3QFd2ZJHBmgvTtzIuE8Y2lF1C2MMjp9tDEzBgUjPplKuHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
	b=amkpZDio8FYw9oc6MSNz71SdBBhd9+Bi3UqKTzlp/e4ay4dgZ+l9vw72Vgm7eddCY/mv
	 80MnCAKqsKbGLlHanZUo32XWy7eCM+tYyxpC0/d35XNtA8RL60uOieuoI80tI9S2lskCU
	 F7RDG+kV3vExCPW5jfaf7e8B49P6KpCGABrNG0wHdSE8DMbie7t3fO8wleXqJaD68J3Hn
	 p9Yq43XcXxPifmD1I+lhUuYqiKBC5HMOGuiG8gaPKwjJHDTYTg48jPETdLhir7nxmrndv
	 FWsvQMESF4iHvzGq/lOWPD6bbXWlJXjps3OLvnXrX3UOGTLlW3N4VCr57gRC/w6LGRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dpmeQ2e0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8173606A321
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 17:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8173606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dpmeQ2e0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso26382145e9.3
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220858; x=1798825658; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
        b=dpmeQ2e09nB8UZjavjdC5QD0nYcFIp6JyXQ6qL9UGMPKva4MCf0HIL2tgK7k2BUGo1
         ew/cp8YHSyqQ4ue8Ooxhr+EfNGgQ1uIfGNFZvlsTK5jLLxLpVUWzZZcQrCuGqXI4j76e
         CgSetgU8wTBw5c4g/OV0K8Yw4zSqYLdks7B7PegYpftc2D90kdofypK/NRkU9VZOGiQo
         ZfkZnbbSrKCITs/PlfFcJ2TidwSwoaXcLHHM1tb1zgHYfWfrehnANCr3HPgg6uGn2e9A
         XFzdBvZCd4jZ24x85eLJstdLI3FI94DxiHL50AKHXlmkvBD1QIf6qpxmkUoJmKPEuYYn
         HL/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220858; x=1798825658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
        b=LHWEX1fYpUpWAV7oqbSgkDB8KLfsVJgrwEsefOWRV2d9sr9yH4cCw68LhcAehkPBYK
         1T0rmPZKbIXDAmWFdm6+in7O/l3VL/u52BSVB2yICFXQsMqduJJsTRjWC1pJn/C43TWE
         Mu+fqEmshbejgcdhAtqUa51DWRAeenxEx0wzm8U0ui/RLqHZDejtiGwDXtNxhhM/a/4m
         7xPw8dZFgAXmisty3Wj/RXug2PlWLJzzqvC+wWNBt+PeAvYdrqfilK+RgG8Q7yPPMxXg
         Ia4aSqgAS3lLZAVIow2h1RiV5bXzkzUbOOwfy8JVZ1uUPyJtfavtiDEzFhaNeTnv0pTc
         IWUQ==
X-Gm-Message-State: AB4q+uHlyqYufhj/UN4k12mN+8qPlkNojE30cuPFDY4aQEYpFJQFRO76
	KKQOFy0tVKDqsOt5nEt5xZ9ST6kPp7d3SaB3Qp9qzqIvOdEbfks90UxEJ7P69WSb9nMJaMtwZjv
	UxaoOtIJhxysG
X-Gm-Gg: AZFdTZdxsNhg4RY8QvTSOxJHmKOzsW2+fAXXsXkEZRJXVrlhq5Xm9pn8aZj5jLJJuIe
	Lpr3iJjsOXXJoMAmPfET6LKwV8+kgTvweV2Vg1pcS3ZOPxl7QvKiQ8n2fv67SHINl0RLKCpzBgE
	+vwfLXy20mzBcFYanBMR3D9z9PCbmqaKKJkO/nMAlTRhlmVKujEmsmSE7e4g4aZyBtzEWX48r8M
	0UFGMC31FgGsW8nED+MwBzHlF46ryiW09Fi3z0yxLTfspwvXZxaPWQeBRHhdhq13zdmzFkri1lS
	s5tonsi8bfLf7bqHF3yVtxfl6jjHn5/P0L80duY4VDeKkHzL7v84BhTRYMLK/ch7VmDY6J3I8k6
	dNZCfMdhCqEzCIrn1kqoSJwZvIkuDPuZe6rmrbKG6fOE6MktuOyAGkIO69bEGoqnT2v60YDLbYJ
	DRT3x+/e/4BCslaK1hsdhVZpBdpHyR+2Hw+eIsnTprTMwM3OPwkTMKLegNS4WJGx6lLoRLmSmca
	eSuDpz6Gm/VQhPubkyaYvUagFb0yOGYHPkKWjYeoxhfHoOGggJ67DlNNjaW3F7P50jJS7tUOCJj
	iLLA9ejR7FeUZeAynTQZJG0uWttIWlwBbyJcaYlZr1FJihMwLfHlJYnowKDBhXHxuvpcDxfcQ4/
	/A3yQ1etYDTyK8J6Cx+WIUQ==
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdcf85bcdbmr166100755e9.4.1798220858418;
        Fri, 25 Dec 2026 09:47:38 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm80545145e9.9.2026.12.25.09.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:37 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:37 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 9/9] loop: read the range past the end of the backing
 file as zeroes
Message-ID: <4aab309db8c529036f409e84efa754167e1c3662.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A read of a loop device at or past the end of its backing file fails
with an I/O error. That range exists when the backing file shrinks
after setup. Before v6.15 only direct I/O failed there; buffered mode
returned zeroes. Commit f2fed441c69b ("loop: stop using
vfs_iter_{read,write} for buffered I/O") moved buffered reads onto the
direct I/O completion path, and the error comes from commit
f9de14bc7e7a ("loop: handle short DIO reads"), which needed a way to
end a read that makes no progress.

Treat the range as if the backing file were sparse up to the device
size: a read that makes no progress at the end of the file completes
with zeroes. Real I/O errors from the backing file still propagate, and
the buffer is still zero-filled before completion, so stale memory
never reaches the reader (commit 306df0716aa2 ("loop: zero fill bio
instead of return -EIO for partial read")). Writes there already
succeed and extend the backing file.

SEEK_HOLE reports that range as a hole, and SEEK_DATA skips it. If the
file ends inside a sector, a read of that sector still fails.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/block/loop.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index cf44d3a36c7f..52350caf1998 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -354,8 +354,10 @@ static int lo_req_flush(struct loop_device *lo, struct request *rq)
 
 /*
  * Short read or write - if we get some data, advance our request and retry it.
- * If we get no data, an oversized completion, or a non-sector-aligned
- * completion, end the request with EIO and zero any remaining read data.
+ * A read that gets no data is at the end of the backing file: the rest of the
+ * device reads as zeroes. End a write that makes no progress, an oversized
+ * completion, or a non-sector-aligned completion with EIO, and zero any
+ * remaining read data.
  *
  * Unaligned completions cannot be passed to blk_update_request(), which
  * advances rq->__sector in SECTOR_SIZE units. Backing files can legitimately
@@ -364,18 +366,21 @@ static int lo_req_flush(struct loop_device *lo, struct request *rq)
 static void lo_handle_short_io(struct request *rq)
 {
 	struct loop_cmd *cmd = blk_mq_rq_to_pdu(rq);
+	blk_status_t sts = BLK_STS_IOERR;
 
+	if (!cmd->ret && req_op(rq) == REQ_OP_READ)
+		sts = BLK_STS_OK;
 	if (!cmd->ret || !IS_ALIGNED(cmd->ret, SECTOR_SIZE))
-		goto fail;
+		goto end;
 	if (WARN_ON_ONCE(cmd->ret > blk_rq_bytes(rq)))
-		goto fail;
+		goto end;
 
 	blk_update_request(rq, BLK_STS_OK, cmd->ret);
 	cmd->ret = 0;
 	blk_mq_requeue_request(rq, true);
 	return;
 
-fail:
+end:
 	if (req_op(rq) == REQ_OP_READ) {
 		struct bio *bio = rq->bio;
 
@@ -384,7 +389,7 @@ static void lo_handle_short_io(struct request *rq)
 			bio = bio->bi_next;
 		}
 	}
-	blk_mq_end_request(rq, BLK_STS_IOERR);
+	blk_mq_end_request(rq, sts);
 }
 
 static void lo_complete_rq(struct request *rq)
@@ -1802,7 +1807,7 @@ static void lo_release(struct gendisk *disk)
 		__loop_clr_fd(lo);
 }
 
-/* Reads past the end of the backing file fail: report that range as data. */
+/* The range past the end of the backing file reads as zeroes: a hole. */
 static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
 {
 	struct loop_device *lo = disk->private_data;
@@ -1820,19 +1825,17 @@ static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
 
 	pos += offset;
 	ret = vfs_llseek(file, pos, whence);
+	size = i_size_read(file->f_mapping->host);
 	if (ret == -EINVAL || ret == -EOPNOTSUPP)	/* no hole support */
-		ret = whence == SEEK_DATA ? pos : LLONG_MAX;
+		ret = whence == SEEK_DATA ? pos : size;
 	else if (ret == -ENXIO)
-		ret = LLONG_MAX;
+		ret = whence == SEEK_DATA ? LLONG_MAX : pos;
 	else if (ret < 0)
 		return ret;
 
-	size = i_size_read(file->f_mapping->host);
-	if (whence == SEEK_DATA)
-		ret = max(min(ret, size), pos);
-	else if (ret >= size)
-		ret = LLONG_MAX;
-	return ret - offset;
+	if (whence == SEEK_DATA && ret >= size)
+		return LLONG_MAX;
+	return max(ret, pos) - offset;
 }
 
 static void lo_free_disk(struct gendisk *disk)
-- 
2.53.0

