Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973686;
	b=JfF85XgJOVC9h/gWWNjaHwI5e3Rh4OrxNWBvJfK9rfDOTiFasSE7jJU/0NHIpRqJyESm
	 m3NDGd7MotoQIMqhOOhgyZ1s+MfYXakUiy1q/a1aE24uB/AzU3u2iIgaWyIvqDZ/c5+kl
	 gn0A3UsmNN8y6Al7VgjHC2pSUOOA4t3EEXzZ3es+SwKT1Xz9vWiNhmlCsld3lPTOrqqWo
	 KczalXfBmQefQ9aC+DCO2hm7hqiIsR+7yug5XdY+uIh5zq3XkHNiRqeG+jFA+6rylANtD
	 3dQRQfX/TZb9du/h+jS83emkqaGZ3RZqPH5WgWVVWmKo9SgkTuoq22gzMFmqztjXiXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=;
	b=W9QipPPJtg41coyAq4S7d0Pcl1CvPpEgPNK8lovnv56p9NoeGe0W7xSj+DOMRKVB8No+
	 zPqghBgPbQH6hMM1Cfy7oVnfRkGyiqqntnYI0IAkNgiYdmw+m9OfVLpn+OUAtDB+3YpaW
	 i6KYWX0Uv21S4xmcw2Jqxj8dGX6czjtj/Rqf31qTmqrwvZ89/1BHFQHPSR3v3lwLViWqt
	 MVbMrMTjOsYLVkiKwB9KoDb2j5aJUKRe8GPNAynW2c9DyDWKOINPEyhiBPLX4T6+GiX/e
	 kl0GgWQUORXXf3DWOvynAB7bQslT/qHFrVAdN+Y2B1PgxnWx3T1YstEHh6DKOZLyNfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHWX4FvP;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB48606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHWX4FvP
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so186693b3a.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 23:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973685; x=1797578485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=;
        b=DHWX4FvPOqErn3TiWGDEg12tWIW1xa2NBsLbPZY0cUvT7qC6/5giBdoQZFp7H1YDm1
         WlggEhGMrEiWRsLu84ujj7Zcwj/+YEJ6i9RyMTLdFEoxUnQFdUD/Bj7xjWGtHNHXwMiC
         mk9O49y5yk4MZkrZmYmZpJVtl3/+XqOkYMJJIwceaNcWH09Oygm2ZUI5mgieGpJwxvYn
         Lzbuyl365INnM2XNCBz4QAHLLOVz510ZtXL24UELB/351R7DZ9q+8xcNuQt6zV+TFzmq
         i1CGaokvW3v56dQ3Qq1wOTQ6Ve6dQPYrdlwc1nnRkTPn9Q1/hFsFvL1mh/WPJBnPDTMj
         z8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973685; x=1797578485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=;
        b=i9RKH6QlO7/wwmsvOxAfWNT9l0jJwfiomv4EOOrbwbLG2QkXpDT1EuJ92Y4RDl2RYh
         3E6AVug5gzuN9HsAyiEUJCCi0nLmR7iqCzOWx+56sK4zOZa2YYRpxTd3aOWptmihPYQl
         KgyxEQMSspNL0hHKbW8jgpbzRVSkCHq+Qx0mCqAOMqhbqIDqgZKXM+lC7poMYXX1nBgU
         IsENd1SLoiDmTE/x+f7AmsS7AVXRFJpNQG3ZOk/W6tdIp+TLNqAOrWOyUfRfQbumvmDX
         ZPjs9H0PF2Usv876K9swfRppcEFF1BfItRVaeGT8cT6H3HJbVVV6seOfHnqeaEW7p4/a
         Vg2Q==
X-Forwarded-Encrypted: i=1; AL+hErEy0ABfUm9YxCE+l3RRu5JQ//tGXJWbo8KtyBj/gu6sHI5n/G08gtVB5p/+iLZWGhnbudb6itoQqqss+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjzaGh9qP9Uxuw0z/N33PjNfD+hhRjyHTyUicIlN5vVx16P0Mb
	7PRUyh267rmrLGWI/6fLOstNLgVI+HejDPk36Xkx2Oxf5BTdYadVKQZE
X-Gm-Gg: AZFdTZe7jGbcBIfYxkOyNclqR+t5iFvugCFJtQhp8nw1Fl3PTQlnR0PQqdmiFVVlxly
	A4Xh7M+8JTLPoJQnC+bq+NckG47sF1f8aMsUdtTzNg246YqARp24Pp5QVNmGO5Wapl44THfy+++
	P+0OkLflE8v81SdF+HjXedYEXWkFuNL+yS4K4U4lzCMknaPN7fmRSZpl9LE93CYnlqd0w6nkmTH
	6KEw+Zq4Z5D9vnDpWz81lkYsEyHyImopn3qAFfOrjwAQ9l3AecYGhW64PfiffDsuRseOD6cmc3P
	9vsKamVt+PrIxMtr/+xzKVeRZdcphC8MR/jWpU4daWXLHPMCcGNRbkSZm+TV21WdeaQ29UOaEcd
	S8klbmQhx/UELdV+4FH7Zptz7BOKkND90khPUU3eptRvgCw5GOBDYHZg+aWfyPnI5e6RaoNNUGF
	886hQVY/tdJeDBQI/bZ+0J7PZknE7ZxG60+/HzPJEzs+JiveRVlCdqUNbkTbA764unm+kGkH+xB
	HL6T/WFvDysHnW9YPgJbS1D+7zyocR+LLzQR1u0CTbRO6C7Q/vgLBinoy7zMuBbxLMhHGIhDgzh
	zNcyfRx3B3J/8lQUHracpvmXAAsqaT8ka94okdNOyOCrfJJGdgvPkrUGWRHC7qmg6C1aPCU=
X-Received: by 2002:a05:6a00:408c:b0:8b6:5d60:8059 with SMTP id d2e1a72fcca58-8e86ec7f9e5mr375701b3a.6.1796973685202;
        Thu, 10 Dec 2026 23:21:25 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:24 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
Date: Fri, 11 Dec 2026 15:20:46 +0800
Message-ID: <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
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

From: Hongfeng Chen <hongfengchen@xiaomi.com>

swap_range_free() calls arch_swap_invalidate_page() for each slot.  On
arm64 with MTE, each call takes xa_lock and walks mte_pages from the
root.

Replace it with arch_swap_invalidate_range(), called once per range.
arm64 erases the tags of the range in one walk under one xa_lock hold.
A single slot keeps using mte_invalidate_tags().

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 arch/arm64/include/asm/mte.h     |  1 +
 arch/arm64/include/asm/pgtable.h |  9 +++++++--
 arch/arm64/mm/mteswap.c          | 15 +++++++++++++++
 include/linux/pgtable.h          |  3 ++-
 mm/swapfile.c                    |  6 +-----
 5 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index ff3d78329be0..7bfd248ca100 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -26,6 +26,7 @@ unsigned long mte_copy_tags_to_user(void __user *to, void *from,
 void mte_save_page_tags(const void *page_addr, void *tag_storage);
 void mte_restore_page_tags(void *page_addr, const void *tag_storage);
 void mte_invalidate_tags(int type, pgoff_t offset);
+void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr);
 void mte_invalidate_tags_area(int type);
 void *mte_allocate_tag_storage(void);
 void mte_free_tag_storage(char *storage);
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index ce51c1b9be22..34a940e96287 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1498,10 +1498,15 @@ static inline pmd_t pmdp_establish(struct vm_area_struct *vma,
 extern int arch_prepare_to_swap(struct folio *folio);
 
 #define __HAVE_ARCH_SWAP_INVALIDATE
-static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
+static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
+					      unsigned int nr)
 {
-	if (system_supports_mte())
+	if (!system_supports_mte())
+		return;
+	if (nr == 1)
 		mte_invalidate_tags(type, offset);
+	else
+		mte_invalidate_tags_range(type, offset, nr);
 }
 
 static inline void arch_swap_invalidate_area(int type)
diff --git a/arch/arm64/mm/mteswap.c b/arch/arm64/mm/mteswap.c
index f64202b69309..3a7294d17cd2 100644
--- a/arch/arm64/mm/mteswap.c
+++ b/arch/arm64/mm/mteswap.c
@@ -63,6 +63,21 @@ void mte_invalidate_tags(int type, pgoff_t offset)
 	mte_free_tag_storage(tags);
 }
 
+void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr)
+{
+	swp_entry_t entry = swp_entry(type, offset);
+	void *tags;
+
+	XA_STATE(xa_state, &mte_pages, entry.val);
+
+	xa_lock(&mte_pages);
+	xas_for_each(&xa_state, tags, entry.val + nr - 1) {
+		xas_store(&xa_state, NULL);
+		mte_free_tag_storage(tags);
+	}
+	xa_unlock(&mte_pages);
+}
+
 void mte_invalidate_tags_area(int type)
 {
 	swp_entry_t entry = swp_entry(type, 0);
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..6f711b5cc262 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -1456,7 +1456,8 @@ static inline int arch_prepare_to_swap(struct folio *folio)
 #endif
 
 #ifndef __HAVE_ARCH_SWAP_INVALIDATE
-static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
+static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
+					      unsigned int nr)
 {
 }
 
diff --git a/mm/swapfile.c b/mm/swapfile.c
index fae4be6da633..e9e140f36c9e 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1385,7 +1385,6 @@ static void swap_range_alloc(struct swap_info_struct *si,
 static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			    unsigned int nr_entries)
 {
-	unsigned long end = offset + nr_entries - 1;
 	void (*swap_slot_free_notify)(struct block_device *, unsigned long,
 				      unsigned int);
 
@@ -1398,10 +1397,7 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 		swap_slot_free_notify = NULL;
 	if (swap_slot_free_notify)
 		swap_slot_free_notify(si->bdev, offset, nr_entries);
-	while (offset <= end) {
-		arch_swap_invalidate_page(si->type, offset);
-		offset++;
-	}
+	arch_swap_invalidate_range(si->type, offset, nr_entries);
 
 	/*
 	 * Make sure that try_to_unuse() observes si->inuse_pages reaching 0
-- 
2.55.0

