Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229806;
	b=yGNQ/84W9fATlNKPxQrZFC0Qg2VfUfx/hIQ9E7Fw6NXC0ORRxIJ23Z365GUSK0N/WDFi
	 jQZrDYM2xpIfbBBvPwpfVijqstioOd1DXSt8f1ZAU4ctglUxSyCePvFXlq+Jj9WqD2Kgk
	 2/PHjButi7SakpkX9sZVXBT9rkmE2/aKWpgMCOF6IE1If4h+UOmsb5HHBekUnvWMPQ50x
	 Qbu6VpdNnaVfth8ikqpVALCETaDn7NpDX+rjW7/KzfDO00t14nSE18RFxLwSv0bEjwIin
	 UvZlIAE23IrsgwbFPwpdcLUA7xYnIZFBQ/ZhnTg/7KOipfZG+YbJMU5viC5G1NDUDng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UvZuOUqaEFft312khLR59Y5ua/fqoPGKB6JtRe+5abc=;
	b=k4iPMsyXp/s7LLuwfIpQUw25QuAbXL3XOs7eyrHl1SISSaxPnkVVsivMtBbaazDjWYoq
	 8Azx6ksSzlofXIR6v5rENYaXHTpbdWrF3t2Fx5IUQzG0gj/0SHMJX5f6gL4sSVZFSQ1Bu
	 u8QZFcdCZig3a9uI5tKv3MB0doldhp5IgSlCQbFeKgO1F4gyxDbsMVFEAs97RXVbwkKU5
	 56Z65V+92h8hhWTMgNOxDeGbp9C0UOf6V+uz680dTv8TTeqKnAtmdn/clReztgHJdUEkb
	 +sIKNV2j3METNzlJlYojdnw3uaIFnxhYePW/TkH6+jJ61l70DT2nr4WbTCVXc+nSikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHUNpkga;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4808A606A320
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 20:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4808A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHUNpkga
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso7748358eec.1
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 12:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798229804; x=1798834604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvZuOUqaEFft312khLR59Y5ua/fqoPGKB6JtRe+5abc=;
        b=lHUNpkgafm2uNYNBCAl1FSZaqa7uZ3VvsZY7LLxc4vind7xe3X9C32kQd4ss3WZSCT
         7sOAwC/gah6YbVIgZVd6nYKKWMDPY0kyD2QZtXNK4zN+VAcpCU60I7+a5T7DEzOHZeN/
         QXSqnlyJFU/GhL53N6q7X2J0TyYwpZlioju6reL1rtoslPVx31WcqdZzQdQp960gakza
         sedaFL96bQYoU6YC0+QDSGng8ctArB8Usj4QW/zxVfu1DsrmpcfjhdVLf/o4oqcvQFjH
         vUQLh2ZYY29NfgGBaqEd3sbEG0raHUyzno0weP0wiesAgq/RbNPFwQQAV9fGG2Cc5XXd
         +G2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229804; x=1798834604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvZuOUqaEFft312khLR59Y5ua/fqoPGKB6JtRe+5abc=;
        b=y5gKpT6NHLA22iFc7zRmweYEe1hZhoZnIPkaDD3nUEmZhLbziuTsxTC/oYJ493dC14
         nI3iEOMVV61NUUHNla7jiOf2PvOS/giLlb4b194qup0WF9hwoWbMe0VLTHwJZIz6Ka/D
         edJnfweIHrRUOQUJMaQw8TQFxOFloKy3tc75nUf+bueP8a8pIN4QCRQBnJmoxQledejH
         QerhMf0Y0NRh7UFpD2NdGgKJ6rANJb4JQREnJ4isoMhINvKxtA3XnBGkWHp6x3ihqIVw
         iqcU0EsU0mxuwRdbuCnOsVlBguYF8QQ8RPMF4jkM2nOPC+1ZhgASG2Kvud2dWli0pMzm
         pKqQ==
X-Forwarded-Encrypted: i=1; AL+hErEd0PRGHoyLTYIboYEsdevzK3KmcAeYhvZ0FTdvTSyXo/GuBpEmW8ufDbBVqSAyzMYnBGwr6pGNFFqAHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ANl69EgEdDwy1MDxzCaMmMIhsLf1PmZik+ZxrIZV4P7/4eqx
	L1Fz+SQrbU+HOtIX7WCJ6Td/KLQAP8c1xsmXWlLUbJgsDh2ur3thGEk=
X-Gm-Gg: AZFdTZc9MAGpA+Sw4/AZnv8KdjgVS95UNYpIBkszp9Klth7O/roLoMy6eEjLCs7oVl9
	SGjmmkQtI6A2IIpg/AvPs/lFfYXm47hj8dWArhglpVytNpNHlk4SSIukdekMFNAiPgI+r4PG5eK
	oQHr4DvqwWWWju5b4sJXcLsahBUN8D7Om4oLVeas0/oVg+9QuvuRXPOGP2chYQyoj64/7bRl7zt
	n6+R4mwgpqGXJzSTRT+nPKd7ex95ZKSx6TLtNe93vDYgmayXwgICOKJtJwiQ+Gy4ZoqAAkvpdh9
	8cHXDvsA+xG0rcOV3Mvi2AiN9vmdrkMFQUsCa6akQpoKTe7QPOg4Nv7ahW8+ZTm+Q0qPIkp4/zG
	9UCA0YJzwiJzdu49EEK7515AFfI/mlVWVAsPRuKscyX3WoQfarORWIj/Q4d8NoTdG6o7BGhORyM
	dHonP5B06yYV7DUG3HJiZjlBv+qWdunkPMpnFbsb9F8HnT2KfKKpFC5n9jgI2IIXBrWw7vbz/IO
	nwdHZDhik3qPp45dsXL5IBv2vS0dViBfT38J4bbO3axhWYsvDX/fKtE4k1an6FRfZwqVR5JvkTk
	EgRwJLgPpqoBCC/Ebmy+xA0ZMoOq1oKIrHSD/QYdCIKEcyyrYfu2P7l86vSqBFAR6ZiRufVmMyA
	ciJH0LZn6fO5g
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr18333958eec.1.1798229804243;
        Fri, 25 Dec 2026 12:16:44 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm31044718eec.1.2026.12.25.12.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:16:43 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <tom.leiming@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] sbitmap: Fix out-of-bounds access when racing with sbitmap_resize()
Date: Sat, 26 Dec 2026 05:16:39 +0900
Message-ID: <20261225201639.1058200-1-malhyuk97@gmail.com>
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

__map_depth() uses sb->map_nr to find the last word and returns
sb->depth - (index << sb->shift) for it. sbitmap_resize() updates the two
fields one after the other, and scsi_change_queue_depth() and kyber call
it while bits are being allocated. When the bitmap shrinks, __map_depth()
can see the old map_nr together with the new depth. The subtraction then
wraps and the callers treat the word as almost 4G bits long.

With a scsi_debug disk, root switching queue_depth between 192 and 1 and
uid 1000 reading device_busy from sysfs:

  BUG: KASAN: slab-out-of-bounds in __bitmap_weight+0xc1/0xe0
  Read of size 8 at addr ffff88810166d300 by task exploit/76
  Call Trace:
   __bitmap_weight+0xc1/0xe0
   __sbitmap_weight+0xa7/0x1d0
   sbitmap_weight+0x18/0x30
   sdev_show_device_busy+0x18/0x40

If the last word is full, sbitmap_get() can also return a bit behind the
end of the map, and freeing that bit writes out of bounds. With uid 1000
reading from the disk instead:

  BUG: KASAN: slab-out-of-bounds in scsi_device_unbusy+0x171/0x310
  Write of size 8 at addr ffff8881016bb340 by task exploit/113

The per-word depth that was removed in the commit below was never larger
than a word. Calculate the depth of a word from the total depth alone,
limit it to the size of a word and return 0 for words behind the end.

Read sb->depth only once per allocation or iteration, so that a resize in
the middle cannot make sbitmap_find_bit() give up before it has looked at
all words.

Found with an LLM-assisted code audit.

Fixes: 3301bc53358a ("lib/sbitmap: kill 'depth' from sbitmap_word")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2:
 - read sb->depth once in sbitmap_find_bit(), __sbitmap_queue_get_batch()
   and __sbitmap_for_each_set(). With v1 an allocation that started in a
   word behind the new end could fail although the bitmap was empty
   (reported by Sashiko AI review).
v1: https://lore.kernel.org/all/20261225193303.970026-1-malhyuk97@gmail.com/

Tested on a79543c10b20 with KASAN and PROVE_LOCKING: both tests from the
changelog run without a report, and the sbitmap KUnit tests pass. I have
not tested kyber.

 include/linux/sbitmap.h | 32 ++++++++++++++++++++++++--------
 lib/sbitmap.c           | 33 +++++++++++++++++++++++----------
 2 files changed, 47 insertions(+), 18 deletions(-)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index c06c4bd92..2f0322722 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -170,12 +170,27 @@ struct sbitmap_queue {
 int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 		      gfp_t flags, int node, bool round_robin, bool alloc_hint);
 
+/*
+ * sbitmap internal helper: number of bits that word @index has in a bitmap of
+ * @depth bits, 0 if the word is past the end. sbitmap_resize() can change
+ * sb->depth at any time, so users that need more than one value have to read
+ * it once and derive everything from that.
+ */
+static inline unsigned int __sbitmap_word_depth(const struct sbitmap *sb,
+						unsigned int depth,
+						unsigned int index)
+{
+	unsigned int start = index << sb->shift;
+
+	if (depth <= start)
+		return 0;
+	return min(depth - start, 1U << sb->shift);
+}
+
 /* sbitmap internal helper */
 static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 {
-	if (index == sb->map_nr - 1)
-		return sb->depth - (index << sb->shift);
-	return 1U << sb->shift;
+	return __sbitmap_word_depth(sb, READ_ONCE(sb->depth), index);
 }
 
 /**
@@ -237,20 +252,21 @@ static inline void __sbitmap_for_each_set(struct sbitmap *sb,
 					  unsigned int start,
 					  sb_for_each_fn fn, void *data)
 {
+	unsigned int sb_depth = READ_ONCE(sb->depth);
 	unsigned int index;
 	unsigned int nr;
 	unsigned int scanned = 0;
 
-	if (start >= sb->depth)
+	if (start >= sb_depth)
 		start = 0;
 	index = SB_NR_TO_INDEX(sb, start);
 	nr = SB_NR_TO_BIT(sb, start);
 
-	while (scanned < sb->depth) {
+	while (scanned < sb_depth) {
 		unsigned long word;
 		unsigned int depth = min_t(unsigned int,
-					   __map_depth(sb, index) - nr,
-					   sb->depth - scanned);
+					   __sbitmap_word_depth(sb, sb_depth, index) - nr,
+					   sb_depth - scanned);
 
 		scanned += depth;
 		word = sb->map[index].word & ~sb->map[index].cleared;
@@ -274,7 +290,7 @@ static inline void __sbitmap_for_each_set(struct sbitmap *sb,
 		}
 next:
 		nr = 0;
-		if (++index >= sb->map_nr)
+		if ((++index << sb->shift) >= sb_depth)
 			index = 0;
 	}
 }
diff --git a/lib/sbitmap.c b/lib/sbitmap.c
index 3ec95c95a..84404b46b 100644
--- a/lib/sbitmap.c
+++ b/lib/sbitmap.c
@@ -206,18 +206,19 @@ static int sbitmap_find_bit_in_word(struct sbitmap_word *map,
 }
 
 static unsigned int __map_depth_with_shallow(const struct sbitmap *sb,
+					     unsigned int depth,
 					     int index,
 					     unsigned int shallow_depth)
 {
 	u64 shallow_word_depth;
 	unsigned int word_depth, reminder;
 
-	word_depth = __map_depth(sb, index);
-	if (shallow_depth >= sb->depth)
+	word_depth = __sbitmap_word_depth(sb, depth, index);
+	if (shallow_depth >= depth)
 		return word_depth;
 
 	shallow_word_depth = word_depth * shallow_depth;
-	reminder = do_div(shallow_word_depth, sb->depth);
+	reminder = do_div(shallow_word_depth, depth);
 
 	if (reminder >= (index + 1) * word_depth)
 		shallow_word_depth++;
@@ -231,11 +232,21 @@ static int sbitmap_find_bit(struct sbitmap *sb,
 			    unsigned int alloc_hint,
 			    bool wrap)
 {
+	/* A concurrent sbitmap_resize() must not change the depth halfway. */
+	unsigned int sb_depth = READ_ONCE(sb->depth);
+	unsigned int map_nr = DIV_ROUND_UP(sb_depth, 1U << sb->shift);
 	unsigned int i;
 	int nr = -1;
 
-	for (i = 0; i < sb->map_nr; i++) {
-		unsigned int depth = __map_depth_with_shallow(sb, index,
+	/* @index may come from a hint that is older than the resize */
+	if (index >= map_nr) {
+		index = 0;
+		alloc_hint = 0;
+	}
+
+	for (i = 0; i < map_nr; i++) {
+		unsigned int depth = __map_depth_with_shallow(sb, sb_depth,
+							      index,
 							      shallow_depth);
 
 		if (depth)
@@ -248,7 +259,7 @@ static int sbitmap_find_bit(struct sbitmap *sb,
 
 		/* Jump to next index. */
 		alloc_hint = 0;
-		if (++index >= sb->map_nr)
+		if (++index >= map_nr)
 			index = 0;
 	}
 
@@ -513,7 +524,7 @@ unsigned long __sbitmap_queue_get_batch(struct sbitmap_queue *sbq, int nr_tags,
 					unsigned int *offset)
 {
 	struct sbitmap *sb = &sbq->sb;
-	unsigned int hint, depth;
+	unsigned int hint, depth, map_nr;
 	unsigned long index, nr;
 	int i;
 
@@ -521,14 +532,16 @@ unsigned long __sbitmap_queue_get_batch(struct sbitmap_queue *sbq, int nr_tags,
 		return 0;
 
 	depth = READ_ONCE(sb->depth);
+	map_nr = DIV_ROUND_UP(depth, 1U << sb->shift);
 	hint = update_alloc_hint_before_get(sb, depth);
 
 	index = SB_NR_TO_INDEX(sb, hint);
 
-	for (i = 0; i < sb->map_nr; i++) {
+	for (i = 0; i < map_nr; i++) {
 		struct sbitmap_word *map = &sb->map[index];
 		unsigned long get_mask;
-		unsigned int map_depth = __map_depth(sb, index);
+		unsigned int map_depth = __sbitmap_word_depth(sb, depth,
+							       index);
 		unsigned long val;
 
 		sbitmap_deferred_clear(map, 0, 0, 0);
@@ -554,7 +567,7 @@ unsigned long __sbitmap_queue_get_batch(struct sbitmap_queue *sbq, int nr_tags,
 		}
 next:
 		/* Jump to next index. */
-		if (++index >= sb->map_nr)
+		if (++index >= map_nr)
 			index = 0;
 	}
 
-- 
2.43.0

