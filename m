Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975317;
	b=InTc4SwIF9vO3rO5mKhdjAEcbhIA9FyNA74NC8WzT4W82qHN42ETKxjpPWKGrjUz4nYS
	 MH3vyd79FqLnqqwSegvmyQuwJ88PwHuh+qus2VUEwFWN5ceN5oQPOCkV6Vixr6SW2vj9j
	 3TdZz4yWAXgPB9khAdYW4QR3al5fkygVGA40N7Xwvv+jw7b1IibfWUyco3PmXpjdHvZdc
	 hcJVQjH7L5ZwopQn/tAoWaam7kHsVKGwUWGsjQg+uGVUDuC79xQZVHr9Qfg91B9hEO6pz
	 IgkUcUD4o0uWkrbPSs2v8lqOkyJMZQto6+YKrnpEjmdFjFV7pXKu6kw3YFRJBy85Yjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qXHsv+2xiUCJYuIL9sDYBXK26b3QNKPUwNihkM6gdvk=;
	b=Am6aKIAQuh7Ld9zcAO0j7Cxc/dEvquyRiozqAnDy0k6vS0KXX20I/bq3uYlvaC5spZEw
	 F+lwD/FhNRHWjCrrcALa+gz4CZn2Hf/6hq1FDQBW1+450aV0qYe03P+ZAWT6XuhQf6b+a
	 fOoOqtS3uEwIiKcRn/51Tq4d9vZC1B1dQ8588AGuEdcpx/huMwircAbSoYIOd9ikujVpO
	 rSUS9uf/mK6BmC5ugTaHXygrc9sn96IVIvSuNoybn9qj2j0si7LbL6mfAm5o/W4f82gsm
	 mdd3dvuCYRGylhQgWNZeB9z//v3HbekBSAy37LxVcoNLYes9FQ6tTCJQD7FwbGmbhzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyATxeoz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3D6606A339;
	Sun, 29 Nov 2026 18:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyATxeoz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795975317;
	b=3UUYICozaRtoiI11aV7aLT+3ucXJSNvdsPNMK0INFHxPhbu1s2bOhhgmFfvr1JT7llWH
	 SzT4ltlcCNvr7g/PaSXzSg056/jqkQDRQPCiiY1QI5+8GDcEIKo67tsMwMpOervLrj6/U
	 wD+zuvnZnWzXqZIvrPQ1+fuG+LjbG0nVl7o5uBxetXALyw25co2gpHv7FV8EXHqX0rrDd
	 /fU1zYbQJ3hHwB2pQL0rohC526EmBgST0pK5jzMKnzjk6g7rJ4MHxng/fNr6BmrTWiSKu
	 x3j5DtKPzK5vRB9KZTagj/I934QNu6zNsZcimGYX0C9TrX8N0PesoA0jTFUG/oCHQww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795975317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qXHsv+2xiUCJYuIL9sDYBXK26b3QNKPUwNihkM6gdvk=;
	b=nEiZ/oLLPnNBMNvUEKO8yFjVP85IenARsIkCsrvP1sYnNYWRH/A9eSZRW+l8abua4SHL
	 N+9vW22Nm8GzHHOj7gg8hpD4ylft2W5kYOeBveVzqbfFUxtuAa0qaiWkXuBj6+Efg4tug
	 7W8r3DHCiQFz0Tc4aUGi/8xbhoNkfIKJAkGHIpas1RDUxRvVJUcM1VldscIw4RfYboPWl
	 hMWO7mtCv7SUgHsnnh+lobQ+YZiHgLKM+MoIXczJgnLSqJX7poGZfbjL1T8YebuhvD9+4
	 kKghNU/AfoZYTZy0/XU18ZZ2OnEDwe6+Chnj+fvb2+aFcDHSWFWNFZxe/QV15wxYGYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E52281F00897;
	Sun, 29 Nov 2026 18:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975317;
	bh=qXHsv+2xiUCJYuIL9sDYBXK26b3QNKPUwNihkM6gdvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AyATxeozAcw0f2bg6yeJ8CrQepMXkKF1tIuM7gJCsOjtIezipguModfE0Ib3z9q8G
	 k26JV6IwbDnXdfFb0pjAHkzrA2XLTsWkknK7fCdi2LGNfAqPHj6pSknvnckn9wtpbd
	 QQDJ80AMZZTNDmpcN5ZJPaz9R6xEUK52vbzec6UGgbBhEIMeyMChOLgUprj2TT5+uh
	 jaEd33EazM13q15NcydwCAKWx+JDVCMYk8jvR79XjyWQHsxA+Cl0sOUNtYH3pHxpwK
	 5tF3sI88s8iFccWHE2h9IGgd06WURQsFNhLK9uibY0E9IKskihg0Obs0jbmy/ERqe7
	 EHFxHeV8EjedQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B2C14E545;
	Sun, 29 Nov 2026 18:01:55 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 29 Nov 2026 17:58:41 +0000
Subject: [PATCH 6.1.y 2/3] zram: return errors from read_from_bdev_sync
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-zram-sync-61c-v1-2-01e080d45ad1@certik.com>
References: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
In-Reply-To: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
To: stable@vger.kernel.org
Cc: hch@lst.de, akpm@linux-foundation.org, senozhatsky@chromium.org, 
 minchan@kernel.org, ngupta@vflare.org, linux-block@vger.kernel.org, 
 axboe@kernel.dk, shenxiaogll@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795975119; l=2487;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=I9O8mTAYm6OK1eo/G77oVPmrMhIuN9xVIxYXLcZp60s=;
 b=+WOtTGoA69ckB1wPvdI0mNgTnd7BJLCN7ke7gO/KCaAPjeHXshj35AT6fWSYWIoVpSgwHS4x2
 Zk9+UBpEv52CthTOcJ5DAprc0vOKxdgMj+RJTSSJVJy8cZ2XWEadyDw
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Christoph Hellwig <hch@lst.de>

commit 1e9460d132cc728941621f0f7a7b03a7d1c469af upstream.

Propagate read errors to the caller instead of dropping them on the floor,
and stop returning the somewhat dangerous 1 on success from
read_from_bdev*.

Link: https://lkml.kernel.org/r/20230411171459.567614-18-hch@lst.de
Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Acked-by: Minchan Kim <minchan@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ adapted to 6.1.y: preserve errors in int-valued async helper ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
In 6.1 read_from_bdev() returns read_from_bdev_async()'s value
directly, so the 1 to 0 change sits in read_from_bdev_async() instead.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/block/zram/zram_drv.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ab9d1626d660..0a7d83f2e7cb 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -605,9 +605,6 @@ static void zram_page_end_io(struct bio *bio)
 	bio_put(bio);
 }
 
-/*
- * Returns 1 if the submission is successful.
- */
 static int read_from_bdev_async(struct zram *zram, struct bio_vec *bvec,
 			unsigned long entry, struct bio *parent)
 {
@@ -630,7 +627,7 @@ static int read_from_bdev_async(struct zram *zram, struct bio_vec *bvec,
 		bio_chain(bio, parent);
 
 	submit_bio(bio);
-	return 1;
+	return 0;
 }
 
 #define PAGE_WB_SIG "page_index="
@@ -819,6 +816,7 @@ struct zram_work {
 	struct zram *zram;
 	unsigned long entry;
 	struct page *page;
+	int error;
 };
 
 #if PAGE_SIZE != 4096
@@ -831,7 +829,7 @@ static void zram_sync_read(struct work_struct *work)
 	bio_init(&bio, zw->zram->bdev, &bv, 1, REQ_OP_READ);
 	bio.bi_iter.bi_sector = zw->entry * (PAGE_SIZE >> 9);
 	__bio_add_page(&bio, zw->page, PAGE_SIZE, 0);
-	submit_bio_wait(&bio);
+	zw->error = submit_bio_wait(&bio);
 }
 
 /*
@@ -853,7 +851,7 @@ static int read_from_bdev_sync(struct zram *zram, struct page *page,
 	flush_work(&work.work);
 	destroy_work_on_stack(&work.work);
 
-	return 1;
+	return work.error;
 }
 #else
 static int read_from_bdev_sync(struct zram *zram, struct page *page,

-- 
2.43.0


