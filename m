Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387383;
	b=qafElF83V5RacyAdMc4kevXC807JMwsCOMz23NMQs2PhYOJTJkNqKlBl0MlTJVgrLbLP
	 NtX374h9vv1S+5k2RIV8TPg5Fim9OluC21iLzJj5KGJud6E/JisXMT75TUFKWRKDou2Mw
	 PDU+mUuk68GcYdPWqx4wAhzuxc5ZKGOGrZYrFhdYbmAyIzlWuA4le8CPnqycXca16lcaE
	 ib3QhOdreGybcY82PIVspwy5qlbr2M8OAnp+07eKPA8d68VKLJnMV3dcb3b0LMN5aY42y
	 xNPpYLTA/dgDdHZ5PVOsFhNiwi60KhPHvxwJrAJr+K766BmnVfOUmU9t4Ych+siHAKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387383;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=e9JIAX6pRhLI9WEvcts08FPgJ+vd3dON1pWbvnit3zs=;
	b=VRI5tGNlxWFuJIMWkoN19vWZ1zSytT5TaSmthNQqHgj0HmRlEc4U/2LAVHpTENlR3jsE
	 +pAlSVbUeNGSCj7l1l821k+5ykCWeIQqavcLm7Acz1pZ6y/LCTYDcGPdaTR41w70iKNLe
	 r+7Cc9SNUgjF1EtLm1QUm6dMmQ9rnlNg663+PerplPh1phgawcfuv0x1YxHRP0yVRXth1
	 SfpOecOAgmg4LAuVVURPJwvFQ3XrkLyXUTYk9VVjleKhMdCdXimnaYQrr0yx/FfOGICnm
	 591urm/uU8ipxhMMw24bAKUjP1u4tJbi1D96qk7Vt1+KLlKK21pM25Liw9UV/RKI0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8CA8606A329;
	Wed, 16 Dec 2026 02:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CA8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFs3FyvzTTKq;
	Wed, 16 Dec 2026 10:16:17 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFr0lQ3zTTKq;
	Wed, 16 Dec 2026 10:16:16 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id C3DBF10721;
	Wed, 16 Dec 2026 10:16:10 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 16 Dec 2026 10:16:14 +0800
From: Huang Shijie <huangsj@hygon.cn>
To: <viro@zeniv.linux.org.uk>, <brauner@kernel.org>, <jack@suse.cz>,
	<hch@infradead.org>, <agruenba@redhat.com>, <axboe@kernel.dk>
CC: <gnoack@google.com>, <paul@paul-moore.com>, <jmorris@namei.org>,
	<serge@hallyn.com>, <legion@kernel.org>, <aleksa@amutable.com>,
	<libaokun@linux.alibaba.com>, <ebiggers@kernel.org>, <djwong@kernel.org>,
	<sandeen@redhat.com>, <zhongyuan@hygon.cn>, <fangbaoshun@hygon.cn>,
	<yingzhiwei@hygon.cn>, <wujianyong@hygon.cn>, <shijie8@gmail.com>,
	<wangfengyu@hygon.cn>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-block@vger.kernel.org>,
	<gfs2@lists.linux.dev>, Huang Shijie <huangsj@hygon.cn>
Subject: [PATCH v6 3/5] fs/drop_caches: convert drop_pagecache_sb() to sb_inode_iter
Date: Wed, 16 Dec 2026 10:15:59 +0800
Message-ID: <20261216021601.2270609-4-huangsj@hygon.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216021601.2270609-1-huangsj@hygon.cn>
References: <20261216021601.2270609-1-huangsj@hygon.cn>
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
Content-Type: text/plain
X-ClientProxiedBy: cncheex06.Hygon.cn (172.23.18.116) To cncheex04.Hygon.cn
 (172.23.18.114)

Convert drop_pagecache_sb() to sb_inode_iter.

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/drop_caches.c | 40 ++++++++++++++++------------------------
 1 file changed, 16 insertions(+), 24 deletions(-)

diff --git a/fs/drop_caches.c b/fs/drop_caches.c
index 28c5fb9c7357..d3d131fd3773 100644
--- a/fs/drop_caches.c
+++ b/fs/drop_caches.c
@@ -14,45 +14,37 @@
 #include <linux/swap.h>
 #include "internal.h"
 
 /* A global variable is a bit ugly, but it keeps the code simple */
 static int sysctl_drop_caches;
 
+static bool invalidate_inode_eligible(struct inode *inode, void *priv)
+{
+	/*
+	 * Skip inodes without pages, unless we need to reschedule: then take
+	 * one anyway so that a long scan of empty inodes cannot stall.
+	 */
+	return !mapping_empty(inode->i_mapping) || need_resched();
+}
+
 static void drop_pagecache_sb(struct super_block *sb, void *unused)
 {
-	struct inode *inode, *toput_inode = NULL;
+	struct inode *inode;
+	struct sb_inode_iter iter = {
+		.sb		= sb,
+		.eligible	= invalidate_inode_eligible,
+	};
 
 	if (sb->s_bdi == &noop_backing_dev_info)
 		return;
 
-	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
-		spin_lock(&inode->i_lock);
-		/*
-		 * We must skip inodes in unusual state. We may also skip
-		 * inodes without pages but we deliberately won't in case
-		 * we need to reschedule to avoid softlockups.
-		 */
-		if ((inode_state_read(inode) & (I_FREEING | I_WILL_FREE | I_NEW)) ||
-		    (mapping_empty(inode->i_mapping) && !need_resched())) {
-			spin_unlock(&inode->i_lock);
-			continue;
-		}
-		__iget(inode);
-		spin_unlock(&inode->i_lock);
-		spin_unlock(&sb->s_inode_list_lock);
-
+	while ((inode = sb_inode_iter_next(&iter))) {
 		invalidate_mapping_pages(inode->i_mapping, 0, -1);
-		iput(toput_inode);
-		toput_inode = inode;
-
 		cond_resched();
-		spin_lock(&sb->s_inode_list_lock);
 	}
-	spin_unlock(&sb->s_inode_list_lock);
-	iput(toput_inode);
+	sb_inode_iter_end(&iter);
 }
 
 static int drop_caches_sysctl_handler(const struct ctl_table *table, int write,
 		void *buffer, size_t *length, loff_t *ppos)
 {
 	int ret;
-- 
2.53.0


