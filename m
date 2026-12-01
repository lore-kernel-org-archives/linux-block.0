Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107690;
	b=ipP7f9dTAwz5mMGEQwGSQgQkrxUihLRB2ooXKt73kjsjf/TbIFRPWR06EAlmgnV3IthT
	 8OHPBCltb6EvPHHCWnPCfXmWb9s8tTV5ZGWlNxTGw/c1suGORwOMhz32+gt7S5hnh/oiN
	 3bZnbO6mX9f/69laS/AEBRfIAVKYhFD8cE2v2oMq2EQ1Tv2p5rgeBqD8VNqw9cfdGSiOz
	 fudPdKKnF7nnrxogf4cwRbBmMMlLJPvsK0RlS5qJMiAz5PyxIxlamZprtebuMUlAsuBx+
	 oCT4r4D62IFxBge2CGxCB+QZ/ZSlyKvPoqnpElfNY4AOUenqLnR5VMCBD2V/jNF152A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107690;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=jpZzGWJHgQp6IHaY7fZe85muNT7+z3NWyvpbYMOIeBc=;
	b=WI2Ces0ZlCuSxckyhzpibZ2E6qqPN2cn1KdZzxHZ8NZ5WWY6j99SYyvCvQjMaGawTpl1
	 Lt96wjpRKNuP097OT+TEdwZLXlZxoYay5mU2UVH2FOlwSjQYgN0GiMdgKQfqKIZVeKZ1Q
	 8e1jYSKpDe7gBRKu8RaWrpReBbk6yI0Y6CjUG32avJZmIn1oUVbli0sxR2meho3T1cVTP
	 zQxqBRSih9YXD5/98yMcaVTLrXnmYjYnJeyazb3w61fud4GtjQa7N08xJrBEnX5c+BQPs
	 E/QfujOilF/i5YmGRD+vy1p43PWCWEsVJUfJiXbEWwb6pG4VMD3tUfhi/sE1TIOjb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19CC6606A31A;
	Tue,  1 Dec 2026 06:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0P63CVzVcBF;
	Tue,  1 Dec 2026 14:48:05 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0P1Gx9zVcBB;
	Tue,  1 Dec 2026 14:48:05 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 143AD11815;
	Tue,  1 Dec 2026 14:48:01 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:57 +0800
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
Subject: [PATCH v5 08/10] fs/drop_caches: convert drop_pagecache_sb() to for_each_inode()
Date: Tue, 1 Dec 2026 14:46:37 +0800
Message-ID: <20261201064639.811114-9-huangsj@hygon.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201064639.811114-1-huangsj@hygon.cn>
References: <20261201064639.811114-1-huangsj@hygon.cn>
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

Convert drop_pagecache_sb() to for_each_inode().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/drop_caches.c | 31 +++++++------------------------
 1 file changed, 7 insertions(+), 24 deletions(-)

diff --git a/fs/drop_caches.c b/fs/drop_caches.c
index 28c5fb9c7357..6967813a42ed 100644
--- a/fs/drop_caches.c
+++ b/fs/drop_caches.c
@@ -16,43 +16,26 @@
 
 /* A global variable is a bit ugly, but it keeps the code simple */
 static int sysctl_drop_caches;
 
 static void drop_pagecache_sb(struct super_block *sb, void *unused)
 {
-	struct inode *inode, *toput_inode = NULL;
+	struct inode *inode;
 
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
+	/*
+	 * We may skip inodes without pages but we deliberately won't in
+	 * case we need to reschedule to avoid softlockups.
+	 */
+	for_each_inode(inode, sb,
+		       !mapping_empty(inode->i_mapping) || need_resched()) {
 		invalidate_mapping_pages(inode->i_mapping, 0, -1);
-		iput(toput_inode);
-		toput_inode = inode;
-
 		cond_resched();
-		spin_lock(&sb->s_inode_list_lock);
 	}
-	spin_unlock(&sb->s_inode_list_lock);
-	iput(toput_inode);
 }
 
 static int drop_caches_sysctl_handler(const struct ctl_table *table, int write,
 		void *buffer, size_t *length, loff_t *ppos)
 {
 	int ret;
-- 
2.34.1


