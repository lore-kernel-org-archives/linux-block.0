Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387383;
	b=ibmr54utX/Q/5wGViGKNB7YpKP7+vKdt3TT3lhmIzlDljKsIOfjkFkmxJZvlF4L2dpuy
	 Ig+vZ6SCYLLbuT86ACbwfOmghT/jWmAMTUcgI3eaBiR3yoTAGlxrLp6kJTjDr2NJAk8GF
	 /+PiTOPKjjr8c+udgx2Kd4fbMsBh82gbKDGfEO6a1p+9tDSktniq2+9NPzD2vv4BV5FXz
	 5Qqi9wVgEqMOo9efYnXW9DBwFrx3pYHJiQi5Q8paQ2nv6FnIHdRLidVr1NHPYF27bGnxA
	 vPcd/nZi6IQ1FggFsvMK0iZwotcLNFapk1JlcWyyBNfs5uUZfrrhHI57sZ7h9GEntLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387383;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=5gFktrJAzbz1nqAwHQ+F39ZSjEUs+kRmswoMH9LD8nE=;
	b=HgcO1w4IBtYW/suESbYd5ggI5qCFf9pUTzeUmmZq80FqVpjJX6iDLpqBgCCc/mHgxwfL
	 NT0UGa32MoWVSbli1KbLF/nuiWNwX6AB7Y0/sERgHSUujmkHhWXBhjvg8bnGX6MAloQwY
	 arbLz3digRnF0O7fbCeOg096l80Wq+rw9ZtubPGSIZulds7o4Jy00kIzILKKWtYF2XKd1
	 3lUk2ZTUPJ/LxZm2sV7zjNNXAMVLPuf3184d+sAm07yhh2mcbKRgZ0kA7ri3tnAw9taqr
	 /GTkn+EyDCAbfNrW791myHBmrAc6xuKihsUreuOYIGc/ufFQqrBYjN7GURVRDa4DMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5A72606A31D;
	Wed, 16 Dec 2026 02:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFp3FgzzVbqZ;
	Wed, 16 Dec 2026 10:16:14 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFl3GgpzTTKq;
	Wed, 16 Dec 2026 10:16:11 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 25E3E1031;
	Wed, 16 Dec 2026 10:16:06 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 16 Dec 2026 10:16:10 +0800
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
Subject: [PATCH v6 1/5] vfs: add sb_inode_iter_next()
Date: Wed, 16 Dec 2026 10:15:57 +0800
Message-ID: <20261216021601.2270609-2-huangsj@hygon.cn>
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

Walking sb->s_inodes requires taking sb->s_inode_list_lock, grabbing a
reference on the next inode, dropping the lock and then working on the
inode.  That sequence is open coded in several places, each with its own
subtleties around rescheduling and iput().

Add struct sb_inode_iter, which the caller declares and owns, plus
sb_inode_iter_next() to step through the list and sb_inode_iter_end() to
release the last reference.

As the cursor inode is referenced, it cannot be unlinked from sb->s_inodes,
so the walk resumes from it after the caller has dropped the lock.

Callers that need to filter inodes can provide iter->eligible,
which is called with inode->i_lock held.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/super.c                     | 66 ++++++++++++++++++++++++++++++++++
 include/linux/fs/super_types.h | 16 +++++++++
 2 files changed, 82 insertions(+)

diff --git a/fs/super.c b/fs/super.c
index c5a0658f7aaf..dbb12b40ed4e 100644
--- a/fs/super.c
+++ b/fs/super.c
@@ -168,12 +168,78 @@ static void super_wake(struct super_block *sb, unsigned int flag)
 	 * waitqueue_active() check in wake_up_var() sees the waiter.
 	 */
 	smp_mb();
 	wake_up_var(&sb->s_flags);
 }
 
+static bool sb_inode_iter_check(struct sb_inode_iter *iter, struct inode *inode)
+{
+	bool ret = false;
+
+	spin_lock(&inode->i_lock);
+
+	if (inode_state_read(inode) & (I_NEW | I_FREEING | I_WILL_FREE))
+		goto out_unlock;
+
+	if (iter->eligible && !iter->eligible(inode, iter->priv))
+		goto out_unlock;
+
+	__iget(inode);
+	ret = true;
+out_unlock:
+	spin_unlock(&inode->i_lock);
+	return ret;
+}
+
+/**
+ * sb_inode_iter_next - return the next inode of @iter->sb
+ * @iter: iterator state
+ *
+ * The returned inode stays on sb->s_inodes for the next round
+ * without holding sb->s_inode_list_lock, and has an increased reference
+ * count.
+ *
+ * Return the next inode, or NULL once the walk is over.
+ */
+struct inode *sb_inode_iter_next(struct sb_inode_iter *iter)
+{
+	struct super_block *sb = iter->sb;
+	struct inode *prev = iter->inode, *inode;
+
+	if (iter->done)
+		return NULL;
+
+	spin_lock(&sb->s_inode_list_lock);
+	VFS_WARN_ON_ONCE(prev && list_empty(&prev->i_sb_list));
+	inode = list_prepare_entry(prev, &sb->s_inodes, i_sb_list);
+	list_for_each_entry_continue(inode, &sb->s_inodes, i_sb_list) {
+		if (!sb_inode_iter_check(iter, inode))
+			continue;
+
+		spin_unlock(&sb->s_inode_list_lock);
+		iter->inode = inode;
+		iput(prev);
+		return inode;
+	}
+	spin_unlock(&sb->s_inode_list_lock);
+
+	iter->inode = NULL;
+	iter->done = true;
+	iput(prev);
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(sb_inode_iter_next);
+
+void sb_inode_iter_end(struct sb_inode_iter *iter)
+{
+	iput(iter->inode);
+	iter->inode = NULL;
+	iter->done = true;
+}
+EXPORT_SYMBOL_GPL(sb_inode_iter_end);
+
 /*
  * One thing we have to be careful of with a per-sb shrinker is that we don't
  * drop the last active reference to the superblock from within the shrinker.
  * If that happens we could trigger unregistering the shrinker from within the
  * shrinker path and that leads to deadlock on the shrinker_mutex. Hence we
  * take a passive reference to the superblock to avoid this from occurring.
diff --git a/include/linux/fs/super_types.h b/include/linux/fs/super_types.h
index b09e8b208725..c835e463a34f 100644
--- a/include/linux/fs/super_types.h
+++ b/include/linux/fs/super_types.h
@@ -77,12 +77,28 @@ enum freeze_holder {
 	FREEZE_HOLDER_KERNEL	= (1U << 0),
 	FREEZE_HOLDER_USERSPACE	= (1U << 1),
 	FREEZE_MAY_NEST		= (1U << 2),
 	FREEZE_EXCL		= (1U << 3),
 };
 
+/* Caller-owned state for walking sb->s_inodes. */
+struct sb_inode_iter {
+	struct super_block	*sb;
+	struct inode		*inode;
+	bool			done;
+	/*
+	 * Called with inode->i_lock held, after the state checks and before
+	 * taking a reference. Return false to skip the inode.
+	 */
+	bool			(*eligible)(struct inode *inode, void *priv);
+	void			*priv;
+};
+
+struct inode *sb_inode_iter_next(struct sb_inode_iter *iter);
+void sb_inode_iter_end(struct sb_inode_iter *iter);
+
 struct super_operations {
 	struct inode *(*alloc_inode)(struct super_block *sb);
 	void (*destroy_inode)(struct inode *inode);
 	void (*free_inode)(struct inode *inode);
 	void (*dirty_inode)(struct inode *inode, int flags);
 	int (*write_inode)(struct inode *inode, struct writeback_control *wbc);
-- 
2.53.0


