Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820328;
	b=PZq9nfIVDJ9tkY8q1nEkdbdauuXPGHEUcljiJ7rn9bZHaa6SEijfZ5tCQ07rwn+cWl+6
	 6kuc0SWbqTufX3Xn3ZlnmGgZ9tCw0L+vVOkg7TsDvckKXyJDJjaG0GYLp+ZZrBSeJQ4jl
	 JEJzl6Ib6xFF7W7s3oPZ0CSdXQQlTkUsEPQT7lfPkCc0SQLzrPQe8ayes3O/fb76Nv9rU
	 jyCpUV33TuFc9xOVIeEwqfmyJAoTtOWmdNgX6KQLkGA/seBJuaJ7Be5kKmWu6H00NTRu2
	 ffc/YSUottOFaxkxB8ahBwfwmlD3CfWSMikVCUVpTChqu0uqA6sgQhMfEEyHlzBTF5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820328;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iMSPeokjtWzAdz/jL5N5ck15FRSPbL5wemGhfNKYV5Q=;
	b=ZXuoKreYNBmr2h5eiPr7CC3CcEGdbAAIr4Qna20oDNFaasSavQnfnE+DJ4rpaEoJFFC4
	 WyxLIe/mwJ6zTLop3wbcF2fnlH+TrOtCeyWgVJq3MRBM3bycnpn6W1BJDdQoY7MzoQ0U0
	 gHyAeQvW6JbZ2p77wc0v5Ju4ZiXF4ASlIdYk2ddHtF04vbQ+daZwJ3fr78S3fDAZzRy2A
	 hKNLs+95DVixNoFKRy4XafFNZXrvb8SAKVPdY9i48mserjIAVfdWc+l3csauSOF1NUPZ8
	 VxKEzN4/BKtL7dc0l15mBExiba/oBAqmbC0ftw19wpSnTEBKqxOFgZskBQTIkbw5M9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhMGgOxj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215A0606A32F
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 12:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhMGgOxj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796820327;
	b=pUReQecggV/p9OY4aBlwwfaJh29vaYdHBP8wZt+TNsYBKYJTf7efRVyYWoOTtf4075mD
	 N+fP9AzR/dT0t4L2goQJDz1Rpf6IL8HZKl+c96kJMP6TOD5iIce0rL0iKpZ8Chx1Gv5jN
	 0CKHHgoxx2qvHZOrs/jKCfKketICxJY19nUPabDrQXF2IjjsSzLSE0/mGe4kQUtUwaKCT
	 YBdw/Bl41k8UK9pOH3JdjaBvlo+SCfg5+dJdNV3EpGVLKsiCCYwbLDcxCJS+zEYb4ZPZh
	 w+xYEtgHZmhj6Gh8bOIJPRDNf/PB4LArwAn87RFfxnUDAOYVBm1sZ0+USXZ8bynXdpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796820327;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iMSPeokjtWzAdz/jL5N5ck15FRSPbL5wemGhfNKYV5Q=;
	b=pPgSE9ebCBo62484hL7Wd1Opjwg155CGkO70Z5MDH7Qy8SOydyNE+iAZJYmsl0wLbqIu
	 AEEXJ5TOCwHUejZhe/54JOqG2mN5Nyu+jKAM6Q0s0iOMzbf8NffYQPAN8ToECVL+udJcU
	 hy8wfdfv6WJ9aJKhvnveF2RDpgNK24DbFpJifNkDBfwFG0ai5kmiNbVhMVqEJRhpgSJgd
	 wjyu22dpqeXvCzDiDjcICna3VZ4w4Xtx8TqdN7d1CEb9Ft3km25N8E2MK5f7zSpAEk8+2
	 Dt2JRthgcq23FkbSOEibQRJDR9UuOnaC+4JzyxaG+qNoDHxYLkLg0AlJQc0zZ+hoZNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B3351F00936;
	Wed,  9 Dec 2026 12:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820327;
	bh=iMSPeokjtWzAdz/jL5N5ck15FRSPbL5wemGhfNKYV5Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GhMGgOxjuj6lR5THng+bhxkD37r/44Lj53DC+c6dFElMZ2qVxPrOFxiYR62qbHGhC
	 +3tGLZUd66pLga2h0ccyPqNL2nbYoyG5b+4qEciY1ESJKsuL21ScHPwIHtOqc+9JQ1
	 iO17g1o41qbndbuf/ozkPdxpXz5f0l6kliC02ZkRA5CvuTnVnFNbOL64Vny9WsBK7K
	 d1JGdX6HjP99Wp4r/KG+OpKPB4BNkVPriFqL8K1RCh4Wr3muzv3e0qjJaRZfc1Z3Kh
	 oMi43PcIEjTcBg+XRJRbi70NJj8LdmNg8d5HzNzbDY+Kk9EEI9wrcmbWw5T1dlr7lh
	 hMmsw/XHtlRiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0EA551931;
	Wed,  9 Dec 2026 12:45:26 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:45:20 +0100
Subject: [PATCH 1/2] null_blk: skip holes when discarding uncached backing
 storage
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
Message-Id: <20261209-submit-null-blk-storage-efficiency-v1-1-fca6d77d843f@gmail.com>
References: <20261209-submit-null-blk-storage-efficiency-v1-0-fca6d77d843f@gmail.com>
In-Reply-To: <20261209-submit-null-blk-storage-efficiency-v1-0-fca6d77d843f@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>, 
 Christoph Hellwig <hch@infradead.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820326; l=2926;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=B02TpP+jwrfuXcjUpKSxAJ++bzziuTbCEZ4y9m/cvww=;
 b=jtEN6ZJhBTdgapcpUc0e+b58G/v+W2O7e9/Y75SoH//7+c+kjinx/nQP4fnBUulksIvRvdQW6
 wqgAFsQKQ+cBLD43kAlSD5SRSyvT0+EUGIYUgTs4qFAN0yAweHleo9I
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

A sparse discard performs one radix-tree lookup per logical block while
the storage lock is held, even when there is no data in the requested
range. Iterate populated pages and update only the validity bits that
the existing discard stride covers.

Keep the cached discard path, which also updates the writeback cache.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 drivers/block/null_blk/main.c | 46 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index 726c8c58aff486..ad4475933a0166 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1206,14 +1206,59 @@ static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
 	}
 }
 
+static void null_discard_sparse(struct nullb *nullb, sector_t sector,
+				sector_t end, unsigned int stride)
+{
+	struct radix_tree_root *root = &nullb->dev->data;
+	struct radix_tree_iter iter;
+	void __rcu **slot;
+
+	radix_tree_for_each_slot(slot, root, &iter, sector >> PAGE_SECTORS_SHIFT) {
+		sector_t page_sector = (sector_t)iter.index << PAGE_SECTORS_SHIFT;
+		sector_t pos = max(sector, page_sector);
+		sector_t limit = min(end, page_sector + PAGE_SECTORS);
+		struct nullb_page *page;
+
+		if (page_sector >= end)
+			break;
+
+		/* Keep the original logical block stride across backing pages. */
+		pos = sector + round_up(pos - sector, (sector_t)stride);
+		if (pos >= limit)
+			continue;
+		page = radix_tree_deref_slot_protected(slot, &nullb->lock);
+		if (stride == 1)
+			bitmap_clear(page->bitmap, pos & SECTOR_MASK, limit - pos);
+		else
+			for (; pos < limit; pos += stride)
+				__clear_bit(pos & SECTOR_MASK, page->bitmap);
+
+		if (null_page_empty(page)) {
+			radix_tree_iter_delete(root, &iter, slot);
+			null_free_page(page);
+			/* The final 32-bit chunk can wrap both cursor fields. */
+			if (!IS_ENABLED(CONFIG_64BIT) && !iter.index &&
+			    !iter.next_index)
+				break;
+		}
+	}
+}
+
 blk_status_t null_handle_discard(struct nullb_device *dev,
 				 sector_t sector, sector_t nr_sectors)
 {
 	struct nullb *nullb = dev->nullb;
 	size_t n = nr_sectors << SECTOR_SHIFT;
+	sector_t end = sector + (n >> SECTOR_SHIFT);
+	unsigned int stride = dev->blocksize >> SECTOR_SHIFT;
 	size_t temp;
 
 	spin_lock_irq(&nullb->lock);
+	if (!null_cache_active(nullb) && n && stride &&
+	    (end - 1) >> PAGE_SECTORS_SHIFT <= ULONG_MAX) {
+		null_discard_sparse(nullb, sector, end, stride);
+		goto unlock;
+	}
 	while (n > 0) {
 		temp = min_t(size_t, n, dev->blocksize);
 		null_free_sector(nullb, sector, false);
@@ -1222,6 +1267,7 @@ blk_status_t null_handle_discard(struct nullb_device *dev,
 		sector += temp >> SECTOR_SHIFT;
 		n -= temp;
 	}
+unlock:
 	spin_unlock_irq(&nullb->lock);
 
 	return BLK_STS_OK;

-- 
2.56.1


