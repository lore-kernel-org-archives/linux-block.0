Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107645;
	b=x3f+DYtEeoY0+SkkmljjGTieOidE4KV6fVad5+047u7bR90fHT9Lqrb0Ilm9CveszzdU
	 PZeLqaxkQInwejuDnf65B8lMkVqrZVIQPKRlCquyoIjSjBaKeWLdDn56FVicNzY15WfAo
	 gWrgsXLGLpvWPSEDw2Ru5gjyeiX7LuoeKE9DTXyvRWvYX9Br5fMZxpy7vUzqFAYsRSCUa
	 xoZTYFCPzz3Rw8/AIYQ2XWPr8Q6JQVqLhJPlK4GT1H8Bd0y6nbgUfQLHLiQmQZhNgxUVd
	 jZ0tzdpacNgDN5OjTjoZ6os7N2HUI0ZRIm5tF84grLnroQ24EXOAgHqlx2924T3sbdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107645;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=plnPoz41ethIyiifi8l6jsz42CSLpc3Hj3zaI470OT0=;
	b=lnBlWsVryJiIk3fzuHMkHvEprToKzC7yY4+pNffBZajxbMwbf6AxbKegoAhw8UJuAfJx
	 emV/HcBQ5jFpfp8BysRRvU2Z0F1LvxHAnaw2d49iJAOC+9ok4aR1MUz7VmPzuBYM9Psqb
	 4fn3RX3rRxsGh9Rr9Zhu1+xAyTMLWbVlvV78lKbcBcD3ppc9Trv8BYsIaF4QXkoIpin/z
	 P6Ha3qeq3dBOMMTZBgpPtpNAaNuKdk5t6fqShdKfN3hqR+yGDXr+XELvkYBAVsyYMaFLZ
	 wOGxlEjoHLLT22mjVdp7CD6rn0NXKn7FMcUmgw17zDcl249Vmdk0xxSWplDG9ZyNV1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C88E606A329;
	Tue,  1 Dec 2026 06:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C88E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzX61hbzVcBP;
	Tue,  1 Dec 2026 14:47:20 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzX4ZCXzVcBB;
	Tue,  1 Dec 2026 14:47:20 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 79167327E0C6;
	Tue,  1 Dec 2026 14:45:58 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:13 +0800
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
Subject: [PATCH v5 03/10] vfs: add for_each_inode_locked()
Date: Tue, 1 Dec 2026 14:46:32 +0800
Message-ID: <20261201064639.811114-4-huangsj@hygon.cn>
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

Some walkers of sb->s_inodes cannot take a reference on the inode they
are looking at.

Give them their own iterator, which keeps sb->s_inode_list_lock held
for the whole walk and takes no reference:

        for_each_inode_locked(inode, sb) {
                /* inode is only guaranteed to exist */
        }

The body runs in atomic context, must not block and must do its own
inode state checks.  The lock is dropped after the loop on every exit
path, so the body must not release or reacquire it.

No caller is converted yet, so this is a no-op.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 include/linux/fs.h | 58 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 383f41c022ec..1f444ad89c17 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -3736,12 +3736,70 @@ DEFINE_CLASS(sb_inode_iter, struct sb_inode_iter,
 	     !__it.done && __sb_inode_iter_step(&__it, inode, true);)
 
 #define __for_each_inode_3(inode, sb, cond)	\
 	for (CLASS(sb_inode_iter, __it)(sb);	\
 	     !__it.done && __sb_inode_iter_step(&__it, inode, cond);)
 
+struct sb_inode_iter_locked {
+	struct super_block	*sb;
+	struct inode		*cursor;
+	bool			done;
+};
+
+static inline struct sb_inode_iter_locked
+sb_inode_iter_locked_init(struct super_block *sb)
+{
+	spin_lock(&sb->s_inode_list_lock);
+	return (struct sb_inode_iter_locked){ .sb = sb };
+}
+
+static inline void sb_inode_iter_locked_end(struct sb_inode_iter_locked *it)
+{
+	spin_unlock(&it->sb->s_inode_list_lock);
+}
+
+static inline struct inode *
+sb_inode_iter_locked_next(struct sb_inode_iter_locked *it)
+{
+	struct inode *inode;
+
+	if (it->done)
+		return NULL;
+
+	if (it->cursor)
+		inode = list_next_entry(it->cursor, i_sb_list);
+	else
+		inode = list_first_entry(&it->sb->s_inodes, struct inode,
+					 i_sb_list);
+
+	if (list_entry_is_head(inode, &it->sb->s_inodes, i_sb_list)) {
+		it->done = true;
+		return NULL;
+	}
+
+	it->cursor = inode;
+	return inode;
+}
+
+DEFINE_CLASS(sb_inode_iter_locked, struct sb_inode_iter_locked,
+	     sb_inode_iter_locked_end(&_T),
+	     sb_inode_iter_locked_init(sb),
+	     struct super_block *sb)
+
+/*
+ * Walk the inodes of @sb with sb->s_inode_list_lock held.
+ * -- @inode is not referenced: the body only gets an existence
+ *     guarantee, so it must do its own inode state checks.
+ * -- The body runs in atomic context and must not block.
+ * -- The lock is released after the loop on every exit path, so the body
+ *     must not release or reacquire it.
+ */
+#define for_each_inode_locked(inode, sb)		\
+	for (CLASS(sb_inode_iter_locked, __it)(sb);	\
+	     ((inode) = sb_inode_iter_locked_next(&__it));)
+
 static inline bool extensible_ioctl_valid(unsigned int cmd_a,
 					  unsigned int cmd_b, size_t min_size)
 {
 	if (_IOC_DIR(cmd_a) != _IOC_DIR(cmd_b))
 		return false;
 	if (_IOC_TYPE(cmd_a) != _IOC_TYPE(cmd_b))
-- 
2.34.1


