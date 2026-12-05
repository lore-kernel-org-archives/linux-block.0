Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437968;
	b=T99jhKMhgViIduWsVU22n4F3q9MQqQPxyxVNJkjht/hDBJ+IexMXIdzYZmKaDqeiGIOQ
	 dbq7xVFp5OpwuzjIYZhlwA2BxDpwcmMEbLVDwzVo0ZL1KNHVntIIftI5RjaUZPrcTRugZ
	 I0xxWpUjsTFRvKPjnIHMGE0rPG/LjgnfAkWhnN6d7OGmY7uDuD3Z1PA4Qhdvjs0qAfTI8
	 ufm316xz4ykDcvSI0Ypc1zfKtRBupDy8aBjlxWALZS+NFP9XtuljQfPnGqzjtzzFDJDln
	 OzmwWqfdDclskCufmdlNS6199N8Xu2+FlPSdAagl1peJNrcFv94sF6mkN2RIeLtaSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437968;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=b5TidbqaGbWoreQYsmfL6mCjM8rFpoHAAN7Yl1SIbcY=;
	b=kHgTbiwujwTL3aXAIOxy9LpUzK/xz+uy7J/Ci1nrliOPW9YB2PB97SnpFiP4Ygc11Wz3
	 tbO2YK7GfUfmJBBo0Yh1FuUlBenWXQYY+v5sgAtggoB+lZVtC4qeEq9Ci6QQqEL5jwgin
	 6lfGdqUfv5/kVILay1NxvaP8zVU7HbLlmy86lCScsa/yLN8oVsbKc083qCHdob0Bdda5u
	 p+9kittIY+rbsNdKpBst1ANlXTQ7hWMQeWPRoE2nFo3G13lxXdo29+s5ss+Evc9tSpEUz
	 gBZDIYRIg0EMzoRS0aMbZZCjAh+OA1xVFi8NL8GJtccDBtEZDWFWG9Zyvbp06lsCXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=xiaomi.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bGn5t7ev;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D3D606A699;
	Sat,  5 Dec 2026 02:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D3D606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=xiaomi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bGn5t7ev
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=b5
	TidbqaGbWoreQYsmfL6mCjM8rFpoHAAN7Yl1SIbcY=; b=bGn5t7ev3tjnDxInyu
	lhTRzGGdMumZlYePKVKENQMAwuw2/HronfqsjGQPb5sNWTbAqeaXCJuu6P9SwEot
	vz8A3CeceXN2Tk2N/6KXvjP03t9ah991cvA31X/Hpy+Qq1Xb/GA8b2gPyxsjRo/7
	pr+f788OLiOB/nxPBC4tYMQfg=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3v6xHdxNrePtREQ--.51032S6;
	Sat, 05 Dec 2026 10:30:41 +0800 (CST)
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
Subject: [RESEND RFC PATCH v5 4/4] mm: swap: allow direct reclaim for synchronous multi-page swapin
Date: Sat,  5 Dec 2026 10:30:24 +0800
Message-ID: <20261205023024.3718932-5-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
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
X-CM-TRANSID:_____wD3v6xHdxNrePtREQ--.51032S6
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyxWrWDAF48XFWrAw4fZrb_yoW8GF4UpF
	ZFg3s3GFy8Wr17GwsrW3W0kFy5G3ykWF15Ja9Fgr1Iv3W3Wr1fuFyDt340qFWUGr93Aa4k
	Zw4DAF4I9Fs0vF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7L0nUUUUU=
Sender: nzzhao@126.com
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBohKRYWsTd1K0fAAA3V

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

