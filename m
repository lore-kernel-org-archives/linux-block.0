Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387383;
	b=5WupbSk24TmZ8UkB7UTbSW05a3johFyozN47VR9XG3Fa078XQCDCYeUS3VS14d3mRm1T
	 RzSzcpke1X/p8Hl/4paHkvzbSMHMfodxJ7T/CuDyKjji78mxePiTEqm+nSbDfgf51Xvmd
	 oxOWql8c1emum/A39S4PrQMFtQOfkFC1bziRW2nCfoEFqe4FuKKn9v5rF98e/dIVKRl55
	 2irUBopiI4W97MaOcxJoAqifnLBSD0aTY4QH8YPtSQX2ahjHQpnyyx9ulwR3/ffqwaEOp
	 +6r8DtlYMNIct/tHomebnl4SPohcEvAjSCuAjpS1hSuQgtfyE/edFr5ilGtb4Jr56qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387383;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+SZNbBSPbXdZ8OCX3/wdAuym9UtdEDUIgfTO3GIMZb8=;
	b=jVjeQMJfcpFAeHgavBRFIOzrrQDS3+JqCQG/VQazNOcbMoEcVUdor/ybJTlROU43cjo2
	 FdEsa3caiu+e9fMasGj6XXihn1ky+1nA2oqvUUr+XqUoKJwGgeABoS4IQmgGA/AAeSdT8
	 qZMjevpNA89Ui/68CkVM3EoveSpkiD1psEQKmcalJSzOQW/9plsuqHpqSHFNyn939jm0O
	 KMb0sUsHDixDRSzYJfekgyJIkq8hKdE1tloJTNmT8zVrDBOptrvB3tqJZhhWd/xWhLPjq
	 cQyljEzCcwPyVtZoX9lWz49xilwJaXV2tGVd7U7fFbPaVaQaq9Po4y1FsbjNwJ8JIXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6E3B606A32D;
	Wed, 16 Dec 2026 02:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E3B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFw3FvHzTTKw;
	Wed, 16 Dec 2026 10:16:20 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFt3jntzTTKw;
	Wed, 16 Dec 2026 10:16:18 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 0F70733D5F0E;
	Wed, 16 Dec 2026 10:14:30 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 16 Dec 2026 10:16:17 +0800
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
Subject: [PATCH v6 4/5] fs/quota: convert add_dquot_ref() to sb_inode_iter
Date: Wed, 16 Dec 2026 10:16:00 +0800
Message-ID: <20261216021601.2270609-5-huangsj@hygon.cn>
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

Convert add_dquot_ref() to sb_inode_iter.

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/quota/dquot.c | 51 +++++++++++++++++-------------------------------
 1 file changed, 18 insertions(+), 33 deletions(-)

diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
index a3d503591871..9c192edc3e8b 100644
--- a/fs/quota/dquot.c
+++ b/fs/quota/dquot.c
@@ -1056,60 +1056,45 @@ static int dqinit_needed(struct inode *inode, int type)
 	for (cnt = 0; cnt < MAXQUOTAS; cnt++)
 		if (!dquots[cnt])
 			return 1;
 	return 0;
 }
 
+static bool add_dquot_ref_eligible(struct inode *inode, void *priv)
+{
+	int type = *(int *)priv;
+
+	return atomic_read(&inode->i_writecount) &&
+	       dqinit_needed(inode, type);
+}
+
 /* This routine is guarded by s_umount semaphore */
 static int add_dquot_ref(struct super_block *sb, int type)
 {
-	struct inode *inode, *old_inode = NULL;
+	struct inode *inode;
+	struct sb_inode_iter iter = {
+		.sb		= sb,
+		.eligible	= add_dquot_ref_eligible,
+		.priv		= &type,
+	};
 #ifdef CONFIG_QUOTA_DEBUG
 	int reserved = 0;
 #endif
 	int err = 0;
 
-	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
-		spin_lock(&inode->i_lock);
-		if ((inode_state_read(inode) & (I_FREEING | I_WILL_FREE | I_NEW)) ||
-		    !atomic_read(&inode->i_writecount) ||
-		    !dqinit_needed(inode, type)) {
-			spin_unlock(&inode->i_lock);
-			continue;
-		}
-		__iget(inode);
-		spin_unlock(&inode->i_lock);
-		spin_unlock(&sb->s_inode_list_lock);
-
+	while ((inode = sb_inode_iter_next(&iter))) {
 #ifdef CONFIG_QUOTA_DEBUG
 		if (unlikely(inode_get_rsv_space(inode) > 0))
 			reserved = 1;
 #endif
-		iput(old_inode);
 		err = __dquot_initialize(inode, type);
-		if (err) {
-			iput(inode);
-			goto out;
-		}
-
-		/*
-		 * We hold a reference to 'inode' so it couldn't have been
-		 * removed from s_inodes list while we dropped the
-		 * s_inode_list_lock. We cannot iput the inode now as we can be
-		 * holding the last reference and we cannot iput it under
-		 * s_inode_list_lock. So we keep the reference and iput it
-		 * later.
-		 */
-		old_inode = inode;
+		if (err)
+			break;
 		cond_resched();
-		spin_lock(&sb->s_inode_list_lock);
 	}
-	spin_unlock(&sb->s_inode_list_lock);
-	iput(old_inode);
-out:
+	sb_inode_iter_end(&iter);
 #ifdef CONFIG_QUOTA_DEBUG
 	if (reserved) {
 		quota_error(sb, "Writes happened before quota was turned on "
 			"thus quota information is probably inconsistent. "
 			"Please run quotacheck(8)");
 	}
-- 
2.53.0


