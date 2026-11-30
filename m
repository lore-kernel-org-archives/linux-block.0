Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014465;
	b=1QYk/7BXq8mRK/E/jutpSIaX8tIlQLjl32JFApvuwd6So6FE8rNEhzd88Dv6+rKsUIcO
	 GckxRqbh5+9N6ZyyYkXO57nxsTy6Y8GdllEzTogZxFniE++3jcM5wpzQGwY9/e2CNveZP
	 /WS1aLG6CewiPivicy3Kmf1GTtdsxB3AAEBDOs8XPRqHCoZKHJFhEadrWRrBVmcbFsp2B
	 iiIzmYdP/gctbkmzDzigixoF3QNFoOmKBz5hY28zpTDS8dukz2hUSnwjzD8mKkhPx010I
	 TXLQ/H84tC0Qr9KBd95yUa9134FEoB+uWRb7fDK78HvpsDwqEifOG4vI30NaKVczFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
	b=mgB7OqcmnsilILGarvBshoYIv+QS0+tIQzdj4QgyBnmcTy3XJuymBUsw3DrtRt48ux2S
	 eGCTisykaFq4Nedx5UwfNJgi3Nf8f4GSZwwpwaG1UZrN01apHpzFgSHgNKRUWVQypfCEC
	 A9Pfs6Ug0WyImVCwDw6xbPza5Ptyesy8Xt629qkHCn+sKv/yR+kh5Qjy65N6Tnm6+qxcc
	 cumm/U8YkgmGfnt9QW95spe4Ql+AVzr4Geu9cp66epXfxaOGClCefsyyqRehOxpuoSgd1
	 6sSZt80U8368a8cKzs3dDWWb8TNEiO/a8B4vpYM1/M5LHLTxBxUBq3MfVMAPhva89oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oF7HSete;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613FF606A338
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 04:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613FF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oF7HSete
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso4838338a91.2
        for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 20:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014465; x=1796619265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
        b=oF7HSetesrNWsMs6kyMCddUB46VM8Za9OxyhOPkfw8+m5WlrRdF7tnLIwIhmN+Vlxf
         jUdLog6OZSdkJUhRqjJI47FVcWC70UOpT1Kz+WI+ky9QYttmO3mfc5NXAA1qO14DvbHT
         sJQkQooZeits2hLrpyTBKXJ3zPN3f7lzgF9MI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014465; x=1796619265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
        b=n5UQ6gGUolbSt5gQ5+5t96GiSUHdFDurO+mDwa4ooAPVWygoUVQy55xsEilKq0ntqM
         4LPce9SmZFo5Q9o1StiEX6LfNoZJqQl2ZKjNryj/P9I8wfqBO5Oc5UqiIolXt9hrFwWL
         lWtomFtgjKcqGmqunAKE66RZr94n3RP8W3oB7tixUhJ6LAlm1c6Iju0yFVsiQXEoMLQm
         5vBExkwK2sx1pl8ovzPROOWQrMSexQRJ8EKDWjatLtnVCazSJ3XgnXTdnenh+HN7oGGd
         eA05XerzQtcnT3OV7Y1pjHX8wNDwfcFIL/eDChUgrTFj7Og/ZOy55Xs/5XEd6yTLO1z9
         D8Xw==
X-Forwarded-Encrypted: i=1; AL+hErFIirWMyUGq5+Hxosgg4iwIEuCY2wr/9m0p4sU/+tpqUefD5jYczJA72LJ2U8RTxSd/9PHLZgEiu09dig==@vger.kernel.org
X-Gm-Message-State: APuU4Z90DUd9p4w02dILHf2uJIIubl/fHloB0EKet83yR62TTJcbBuY5
	pUXmFmagr5dU3C7a5O1LRdOzLq8GhnJhESNmV9mwJji6P++JG/si7j46vIEZxrYOxQ==
X-Gm-Gg: AZFdTZdPQrSj87i6KSv9i0KxUrqAq/DOv7P4dbOdvnV9dB+AA6B/kLdyZPBf6kh1AJR
	LDxve7RhuwjAlOtn9SyWyCxKupcEgyyYWmLKbIr0SbBXVcZC/I7kiLOo6c23TpDgAt0DzZjojYW
	jd702HcGQCWWfvxhpeN7tn1exo4/jTVtAiaaGdDEr3B98RhpK68VmfXSRu7xjm/SiAcqyfdl8pH
	XkX+tlCVFiQyZlXPDZH8NqARfEnvc6H8uKFcuRgaoIyDAl/4aoCrCuLhsPF0yFrOPW4hSSekz7h
	g+jlAwOzUkMMoi2uohyBKM2Oe/NkTF6XOjRU62jIw+V0a98j4oOZtp5RmWrSaeEBkXFssJ47W24
	1DKVYIhAcbKEYvV5p1764s1eBprleUQkPWPKTXh0ZOlotzn78zQ8CK+pOW/8WNCv/wmYeC2Nt3n
	qF9+zuL9hh3nse0jRrCfxoYUulT+4NsHuyJk5TE08m68VW9WKWObkwi2izRDomgAEZmPIrxpPvn
	RxvWaPFKwQU23u905tTdXCinvUtHQO4BVfsbSQqG5S5Ok0i2xXaeOHKQB53IqZ4/26fe2vY/uLx
	qCL9+b88Kx97KxXUXWPooJwoILg2c63ppUzwY61zjdXSnXpE9Rsqvm6sfSv006h3cyElulMP8ij
	KUcpdC2r4Xr52ZeD2O5+SkcEuipFEoNMxK9Uwr3U=
X-Received: by 2002:a17:90b:4c0b:b0:3b4:12a9:2e1 with SMTP id 98e67ed59e1d1-3b41c931d36mr33067197a91.33.1796014464706;
        Sun, 29 Nov 2026 20:54:24 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:24 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	stable+noautosel@kernel.org
Subject: [PATCH 1/2] zram: avoid rollback UAF in zcomp_cpu_up_prepare()
Date: Mon, 30 Nov 2026 13:43:38 +0900
Message-ID: <20261130045410.68479-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130045410.68479-1-senozhatsky@chromium.org>
References: <20261130045410.68479-1-senozhatsky@chromium.org>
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

A task on CPU1 can grab CPU1's per-CPU compression stream pointer via
raw_cpu_ptr() and get preempted before taking cstrm->lock.  If CPU1 goes
offline, the task is migrated to another CPU while still holding its
pointer to CPU1's cstrm, and zcomp_cpu_dead() destroys that stream under
its lock.  When CPU1 starts coming back online, the task can resume on
that other CPU and acquire CPU1's cstrm->lock while
zcomp_cpu_up_prepare() is still rebuilding CPU1's streams.

Currently zcomp_cpu_up_prepare() sets cstrm->buffer before calling
zcomp_dstrm_init().  If the resumed writer acquires cstrm->lock, sees
cstrm->buffer != NULL and starts compressing, and zcomp_dstrm_init()
then fails, the rollback calls zcomp_cstrm_free() without cstrm->lock,
freeing ->ctx and ->buffer under the active writer.

Splitting zcomp into separate R/W streams widened this window: before
that, the rollback could only follow a failed ->local_copy allocation in
zcomp_strm_init().

Move the buffer vzalloc() calls out of zcomp_{c,d}strm_init() (renamed
to zcomp_{c,d}strm_ctx_init(), paired with zcomp_{c,d}strm_ctx_free())
into zcomp_cpu_up_prepare() and zcomp_init().  Because ->buffer and
->local_copy remain NULL and untouched on the error paths, nothing reads
->ctx and rollback never races with a resumed writer.

Fixes: 2efa9e9eb4db ("zram: permit preemption with active compression stream")
Cc: <stable+noautosel@kernel.org> # depends on the zram R/W stream split, not in stable trees
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 83 +++++++++++++++++++++++++-------------
 1 file changed, 56 insertions(+), 27 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index ad8c7dc73922..365845af465f 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -45,16 +45,21 @@ static const struct zcomp_ops *backends[] = {
 	NULL
 };
 
-static void zcomp_cstrm_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+static void zcomp_cstrm_ctx_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 {
 	if (comp->ops->destroy_cctx)
 		comp->ops->destroy_cctx(&zstrm->ctx);
+	zstrm->ctx.context = NULL;
+}
+
+static void zcomp_cstrm_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+{
+	zcomp_cstrm_ctx_free(comp, zstrm);
 	vfree(zstrm->buffer);
 	zstrm->buffer = NULL;
-	zstrm->ctx.context = NULL;
 }
 
-static int zcomp_cstrm_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+static int zcomp_cstrm_ctx_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 {
 	int ret;
 
@@ -67,28 +72,24 @@ static int zcomp_cstrm_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 		}
 	}
 
-	/*
-	 * allocate 2 pages. 1 for compressed data, plus 1 extra for the
-	 * case when compressed size is larger than the original one
-	 */
-	zstrm->buffer = vzalloc(2 * PAGE_SIZE);
-	if (!zstrm->buffer) {
-		zcomp_cstrm_free(comp, zstrm);
-		return -ENOMEM;
-	}
 	return 0;
 }
 
-static void zcomp_dstrm_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+static void zcomp_dstrm_ctx_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 {
 	if (comp->ops->destroy_dctx)
 		comp->ops->destroy_dctx(&zstrm->ctx);
+	zstrm->ctx.context = NULL;
+}
+
+static void zcomp_dstrm_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+{
+	zcomp_dstrm_ctx_free(comp, zstrm);
 	vfree(zstrm->local_copy);
 	zstrm->local_copy = NULL;
-	zstrm->ctx.context = NULL;
 }
 
-static int zcomp_dstrm_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+static int zcomp_dstrm_ctx_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 {
 	int ret;
 
@@ -101,11 +102,6 @@ static int zcomp_dstrm_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 		}
 	}
 
-	zstrm->local_copy = vzalloc(PAGE_SIZE);
-	if (!zstrm->local_copy) {
-		zcomp_dstrm_free(comp, zstrm);
-		return -ENOMEM;
-	}
 	return 0;
 }
 
@@ -333,27 +329,55 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 	struct zcomp *comp = hlist_entry(node, struct zcomp, node);
 	struct zcomp_cstrm *cstrm = NULL;
 	struct zcomp_dstrm *dstrm;
+	void *buffer = NULL, *local_copy;
 	int ret;
 
 	if (comp->cstream) {
 		cstrm = per_cpu_ptr(comp->cstream, cpu);
-		ret = zcomp_cstrm_init(comp, cstrm);
+		ret = zcomp_cstrm_ctx_init(comp, cstrm);
 		if (ret) {
 			pr_err("Can't allocate a compression stream\n");
 			return ret;
 		}
+
+		/*
+		 * allocate 2 pages. 1 for compressed data, plus 1 extra for
+		 * the case when compressed size is larger than the original
+		 * one
+		 */
+		buffer = vzalloc(2 * PAGE_SIZE);
+		if (!buffer) {
+			zcomp_cstrm_ctx_free(comp, cstrm);
+			return -ENOMEM;
+		}
 	}
 
 	dstrm = per_cpu_ptr(comp->dstream, cpu);
-	ret = zcomp_dstrm_init(comp, dstrm);
+	ret = zcomp_dstrm_ctx_init(comp, dstrm);
 	if (ret) {
 		pr_err("Can't allocate a decompression stream\n");
-		if (cstrm)
-			zcomp_cstrm_free(comp, cstrm);
-		return ret;
+		goto err;
+	}
+
+	local_copy = vzalloc(PAGE_SIZE);
+	if (!local_copy) {
+		zcomp_dstrm_ctx_free(comp, dstrm);
+		ret = -ENOMEM;
+		goto err;
 	}
 
+	if (cstrm)
+		cstrm->buffer = buffer;
+	dstrm->local_copy = local_copy;
+
 	return 0;
+
+err:
+	if (cstrm) {
+		vfree(buffer);
+		zcomp_cstrm_ctx_free(comp, cstrm);
+	}
+	return ret;
 }
 
 int zcomp_cpu_dead(unsigned int cpu, struct hlist_node *node)
@@ -394,13 +418,18 @@ static int zcomp_init(struct zcomp *comp, struct zcomp_params *params,
 			goto cleanup;
 		}
 		mutex_init(&comp->recomp_cstream->lock);
-		ret = zcomp_cstrm_init(comp, comp->recomp_cstream);
+		ret = zcomp_cstrm_ctx_init(comp, comp->recomp_cstream);
 		if (ret) {
-			/* zcomp_cstrm_init() cleans up after itself */
+			/* zcomp_cstrm_ctx_init() cleans up after itself */
 			kfree(comp->recomp_cstream);
 			comp->recomp_cstream = NULL;
 			goto cleanup;
 		}
+		comp->recomp_cstream->buffer = vzalloc(2 * PAGE_SIZE);
+		if (!comp->recomp_cstream->buffer) {
+			ret = -ENOMEM;
+			goto cleanup;
+		}
 	} else {
 		comp->cstream = alloc_percpu(struct zcomp_cstrm);
 		if (!comp->cstream) {
-- 
2.56.1.839.g22a8290db9-goog

