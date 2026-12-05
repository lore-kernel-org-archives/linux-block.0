Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437198;
	b=svlVs3TPPN6SijuKiDc+uIOCfTE5ZfbEpwuk3GTRT/CHNZsXtMub2QEDvjP7YOA2ah61
	 Lxmppwo5mp6XzrhCosdiGepJabV8wFN0W4ElNPK5WJvzN/nRZ81mRLbmoLNRafHNNsumy
	 DPtKKTlsD7cq9+uoWEj03ZUGx0ZekjR9/oxhxP+6kkFSR3n3S4hmrqx2KL4PjXaeKUoNS
	 /xb0PshjjYP57bTmR/6kduMpNtLAuAmvmZ9LdgOvfedKCxuJAanVZanUiClV+N/+iBZvH
	 8mZOIcgEvVxqcbnERcz0BtLUF0fzznqm3cdUgqAvhqIiYNW1rMOZ3ObRUDS83esKIcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437198;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=b5TidbqaGbWoreQYsmfL6mCjM8rFpoHAAN7Yl1SIbcY=;
	b=IiC3FToyOrUXejgb3zNG0NxoPAeyIVhqmp5MGQRU785Qp7wSWrnJISnnFe5DrA1tEikj
	 r5sqwHAlSllvX8SJFB7LeHwW3hFL0mvMeyfBSQwN3bVZEWx/DLrbFjB4vPzBwtGwReewG
	 cjsbHv6nj/HrLXX7DsBYhGtMtgGcNp32pb0D5GCm3+wS7xmWdC6fpLoLwu3ZB28MfA+cR
	 5hAkbBDFJCN+y73zpbuDy14qEODdOYbvxduqyRgX7N71A7s4XOEJOhYhpG+lqT4VF5xER
	 gugoIlfQx+ykNy9AO5JEdQ7DZN3AnpZFVKHKZw0kBkrX9KxMCa0JVTL01aXd7nOWRRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=xiaomi.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=SilAMgG1;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D01F606A32F;
	Sat,  5 Dec 2026 02:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D01F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=xiaomi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=SilAMgG1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=b5
	TidbqaGbWoreQYsmfL6mCjM8rFpoHAAN7Yl1SIbcY=; b=SilAMgG1pWrwK5z2A6
	TdmQDCDDCFk7IixMEwGit1IQdbwbw6NHZX1d44QMUZrfQCqbwERw6XpqrLC1H6O+
	jZ6APsJpLtw91Oa4mz+vszO3Gs2LGI+r+8kesQ5gvw8gGTdWPY4etk8bhCn992eX
	cRtQQwwC5Ea9XZEYVMuCFk8yA=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSkvCgBXVuhbdBNrmzPXDw--.49035S6;
	Sat, 05 Dec 2026 10:18:10 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [PATCH 4/4] mm: swap: allow direct reclaim for synchronous multi-page swapin
Date: Sat,  5 Dec 2026 10:18:03 +0800
Message-ID: <20261205021803.3704464-5-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205021803.3704464-1-zhaonanzhe@xiaomi.com>
References: <20261205021803.3704464-1-zhaonanzhe@xiaomi.com>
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
X-CM-TRANSID:PSkvCgBXVuhbdBNrmzPXDw--.49035S6
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyxWrWDAF48XFWrAw4fZrb_yoW8GF4UpF
	ZFg3s3GFy8Wr17GwsrW3W0kFy5G3ykWF15Ja9Fgr1Iv3W3Wr1fuFyDt340qFWUGr93Aa4k
	Zw4DAF4I9Fs0vF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2VbkUUUUU=
Sender: nzzhao@126.com
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsQLUpGsTdGKwWAAA3F

Synchronous swap devices such as zram complete swap I/O in the faulting
context. With multi-page compression enabled, a 16 KiB block is
stored and decompressed as a single object.

The swapin allocation inherits the VMA's THP gfp mask, which drops
__GFP_DIRECT_RECLAIM for VMAs without MADV_HUGEPAGE. Under memory
pressure, the order-2 allocation fails and falls back to order-0,
requiring the entire 16 KiB block to be decompressed just to swap in
an order-0 page.

Allow direct reclaim for order-2 swapin allocation to improve the
allocation success rate and avoid partial reads.

Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 mm/swap_state.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/swap_state.c b/mm/swap_state.c
index da65d75ceead..0e703dcc4210 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -462,6 +462,13 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 	if (mpol || !vmf) {
 		folio = folio_alloc_mpol(gfp, order, mpol, ilx, numa_node_id());
 	} else {
+		/*
+		 * zsmalloc uses order-2 pages to store compressed data.
+		 * Allow direct reclaim to improve allocation success and
+		 * avoid partial reads.
+		 */
+		if (order == 2)
+			gfp |= __GFP_RECLAIM | __GFP_NORETRY;
 		address = round_down(vmf->address, PAGE_SIZE << order);
 		folio = vma_alloc_folio(gfp, order, vmf->vma, address);
 	}
-- 
2.43.0

