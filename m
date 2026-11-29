Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975321;
	b=wVW3VwUdgDHctKkW/6YOswj+eDhpcYLcvtPTmiG2C8OPTv3mn/5I4LTcp+PshMuISK/Y
	 nN8EPckqp9MT1LRn5qfVEn6HnatbtnsuzG+DtBCf7V2IS2z8KOXHlLEipbcfm5SOL5ml3
	 AwDMDxtpbeQFmjcg9J6hEJQqpyw3EWgq0MzQMV4lxa/vs0hWteM+nCqlZtmgm6ma8kIx8
	 v14a1wzBtGBAyJ8WvcwckKWp3nUF0zti/xvIKPEToeMe7LVRhRm3PWdufEzslywGAu2LV
	 HN6k+vvDTL1beLmbuRJBsXLjgt4ILXM8Lq9DAFlWsGlffY2+6bQWfjsmySIRHW1pfNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975321;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SnuDfaevAVVFAxSE2w/Cg7tBqPiIj4UO4mfpTs5pOCY=;
	b=LDBx3BJ7qFknGN/VfDrYyAsvqb4Epssd0Cuw78cYdCS7Lzacu39l3y/IvD0VKmtaRlVX
	 jFSQEgypeRFyZijjOo9jIvaurXVIwvR/rYCwrRMuuXTMcpkpVdl0NuMkCRVQ+5BBYfS/N
	 HXpH0lw4/Ev6YqEWG6NGzNujN6EFer5f1tcWkf3Z3bLfscgTw4UWlmu3rm3ml2LCoM3tZ
	 dUeORPjXqCB4qht5T8/mYYst6eCyMaio2b5YWpBqWvNst0WUYTyEM9AWKGdAKZMbxem4a
	 YcX3wJAvao4MEu3z2ar0u43nKE4ofHmjkU9r/UJ1zBHlCiTixYcGFk8tZUVYEc8d6jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q+Hv7zJ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6E9606A33B;
	Sun, 29 Nov 2026 18:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+Hv7zJ/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795975320;
	b=O6NUtSOxNbX+AbshfWONq0Q9b8R66/pL3dRocV4HfHXyH44d+L74FNbCXUaSj0uSJFr/
	 I0XsxKj6+AzH1JR71VutyHtm8gY4hIu7oixe/QgAimVx8TEj0US5xxc0Z5Uw4V6YZc2xf
	 BZAKmqo+kOJ6HDYPMAX8SISJSjUnVvkPp2eusxWyt6c5dfl2nJ5ksdsD4Tt4ejyt1S8aY
	 AVm4MLWvYCb3hfpvEjxCl1yabo3xNWAfjr+X2KJ2iKnj98F00c1GuGh1L2YQPUFoy36XW
	 cLQgrBy7ptFGrhFniJlAQe/1nP6wzxzdoccgT9e2qHvycim6emNiuImkwF+hBmV79Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795975320;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SnuDfaevAVVFAxSE2w/Cg7tBqPiIj4UO4mfpTs5pOCY=;
	b=yBwULfonJSoqtJe5yQeD+HTSoTOqUnwkbWvRVR/5NYfJFQa7FvPCN9hI6cOQopW2ravq
	 j7HLLHbWSZZM8v9dKLuPRqucupHLgV9F0n7qd8GWRthk2enYoK9KNzwvlQoB2SHhkDyAj
	 Goalxi9qf76SjVIotkrRuNInPWUkjX3CtikJgM+PKmi9DVZuHLz1oA9VvIvHILzxbR7CV
	 zEIx0J0MwyJdtT2qRjnRlAJQRs7Lr7zD+FnKMdOPr1UYtEsKbdOEHtBF5OV7/+XHRdkuK
	 cULNNF5cSmvOjbfl79EfiKwmkoYhXlfnu1ZL+dVuItJTFbvJ9SbACXaeW6U8sTkzy5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22EA71F00898;
	Sun, 29 Nov 2026 18:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975320;
	bh=SnuDfaevAVVFAxSE2w/Cg7tBqPiIj4UO4mfpTs5pOCY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q+Hv7zJ/crYjq28nuxoeCJGgFsaQ42+iVcJi5fdNnhRmD+37dKFo0FKbkKXmsSG+F
	 MdDEnWfWJoOi8wQ96TUgMVrFwy+lnFPuhAOl0QAmQj6dbY0EQ6FDkjMAbR0B3fb9N1
	 VSjxCNU4zqGgpu/ecjBtTDvpzqARW7GQqsIWV/T/XqA2SHLJuqqgFWE0PVyVVZ3YP9
	 CNLcp/9FJSrEYask9YVKZXvr12yHI4bDIqIIpxlYep+Wz0ZlHhnclAPjHo6zPeXmqz
	 azfiJaM3h0+Lg1QCcHt5aL8vXalT2YrVxT2KFH0epKS3r4otmVwp7ESxNPe7WJY0iP
	 6Wc2NfFiAlLtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B0E44E549;
	Sun, 29 Nov 2026 18:01:55 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 29 Nov 2026 17:58:42 +0000
Subject: [PATCH 6.1.y 3/3] zram: read slot block idx under slot lock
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
Message-Id: <20261129-zram-sync-61c-v1-3-01e080d45ad1@certik.com>
References: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
In-Reply-To: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
To: stable@vger.kernel.org
Cc: hch@lst.de, akpm@linux-foundation.org, senozhatsky@chromium.org, 
 minchan@kernel.org, ngupta@vflare.org, linux-block@vger.kernel.org, 
 axboe@kernel.dk, shenxiaogll@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795975119; l=2214;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=veCPVIyCCnf7anpOjI8JrEHitxOFDDes5xMSLK3BmC0=;
 b=/5Afh61OdGbyHavCnT2hdFYEEsO++Vh7lSnBmb9hzzIBacqIgMXPBnKP28jSxafm3kNBiv9kP
 AccALG3NsaNClYG3G2e/LvegxFq/8mLfH+SUbRazqEQPiBH78XBc6tQ
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Sergey Senozhatsky <senozhatsky@chromium.org>

commit 1b1a4e4d6797a57fefa40569fc920ce573bbf75b upstream.

Read slot's block id under slot-lock.  We release the slot-lock for bdev
read so, technically, slot still can get freed in the meantime, but at
least we will read bdev block (page) that holds previous know slot data,
not from slot->handle bdev block, which can be anything at that point.

Link: https://lkml.kernel.org/r/20251122074029.3948921-7-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@google.com>
Cc: Richard Chang <richardycc@google.com>
Cc: Yuwen Chen <ywen.chen@foxmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ adapted to 6.1.y: snapshot zram_get_element() under the slot lock ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1 keeps the backing block index in the slot element, so this reads
zram_get_element() under the slot lock where upstream reads the handle.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/block/zram/zram_drv.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0a7d83f2e7cb..8da719a562e0 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1272,6 +1272,7 @@ static int __zram_bvec_read(struct zram *zram, struct page *page, u32 index,
 	zram_slot_lock(zram, index);
 	if (zram_test_flag(zram, index, ZRAM_WB)) {
 		struct bio_vec bvec;
+		unsigned long blk_idx = zram_get_element(zram, index);
 
 		zram_slot_unlock(zram, index);
 		/* A null bio means rw_page was used, we must fallback to bio */
@@ -1281,9 +1282,7 @@ static int __zram_bvec_read(struct zram *zram, struct page *page, u32 index,
 		bvec.bv_page = page;
 		bvec.bv_len = PAGE_SIZE;
 		bvec.bv_offset = 0;
-		return read_from_bdev(zram, &bvec,
-				zram_get_element(zram, index),
-				bio, partial_io);
+		return read_from_bdev(zram, &bvec, blk_idx, bio, partial_io);
 	}
 
 	handle = zram_get_handle(zram, index);

-- 
2.43.0


