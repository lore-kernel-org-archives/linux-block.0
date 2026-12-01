Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107708;
	b=bZ3LvA+sgRQlfRQQuXAVi5ZzWrS1vYpha/BlrVRltjvPmHIiPqF8oCG1EeuW/CfxTxje
	 7Mly3bIKh5uUFtXX6teg2IzALUNrYwp3KEr3WVMJgv/2CzD1YewZcANUsSpa4rgIa13sb
	 tGPsGTOjTnUCkYxdc6YCQMvvflhLHjD3csOaYZWb/T/PuBjj1ZIEnzo+2apEKiz5YOulf
	 cJTWU9g1MAkEFi/laJXoTD4obMqfxF3i3TpfxJ9cml6yfvcG5Cy6IEzXaRO5LaDcRZNkl
	 txrAckjPc7Se4eS+XRavuEIegnEkIffIyCAyX167gZVy29cUcgoCxZVDn3tpBItWHbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107708;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=LHVM2d16sFtvmqCp9+hnBeop/Ft6gSCPcb2He3iJSkE=;
	b=2vHEBLPPX0iU2fgCs4LNZhvxSIsnh7kZXZCIi1mEaQ7JxlH6q6qmq3lVXrXsOJ1rNvLQ
	 xn+bn7e28yT4QIK+NlqwcQO3A3JDnRTdXM9Ee0/T6Nu90/5jE7Gyi4UB+Ln2PorOHoSrv
	 m/lKRqG/RvvVwNt9cT+lBTmUzUgW0gQDlSTt1aMYbIRq0U0oczyQVNeU2SzT7LpH5kBhU
	 QoBxOWYeeHu4Bqfw4grswJjduOT4t+vRMCgtCL8a94HmF/9hGsBojUifnWOeTveJLaa5p
	 9wiLZAbLl4gAEhwwj+9GWGsDJ3chIrY3zqdwJ1p5kS2nkk7M+GHpXCg4d2Xvw6FKS2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB099606A31A;
	Tue,  1 Dec 2026 06:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB099606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0l643HzVcBM;
	Tue,  1 Dec 2026 14:48:23 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0k3Wj4zVcBD;
	Tue,  1 Dec 2026 14:48:22 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 54C36327E0ED;
	Tue,  1 Dec 2026 14:47:00 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:48:14 +0800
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
Subject: [PATCH v5 10/10] gfs2: convert gfs2_evict_inodes() to for_each_inode()
Date: Tue, 1 Dec 2026 14:46:39 +0800
Message-ID: <20261201064639.811114-11-huangsj@hygon.cn>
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

Convert gfs2_evict_inodes() to for_each_inode().

The original code also handed out an inode which was already being torn
down when need_resched() was set.  That is not preserved: taking a
reference on an I_FREEING inode whose count has already reached zero
lets a second iput() run on it once the reference is dropped again.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/gfs2/ops_fstype.c | 26 ++++++--------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..22bb50509904 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -1736,37 +1736,23 @@ static int gfs2_meta_init_fs_context(struct fs_context *fc)
  * version of evict_inodes() avoids that.
  *
  * Modeled after drop_pagecache_sb().
  */
 static void gfs2_evict_inodes(struct super_block *sb)
 {
-	struct inode *inode, *toput_inode = NULL;
 	struct gfs2_sbd *sdp = sb->s_fs_info;
+	struct inode *inode __maybe_unused;
 
 	set_bit(SDF_EVICTING, &sdp->sd_flags);
 
-	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
-		spin_lock(&inode->i_lock);
-		if ((inode_state_read(inode) & (I_FREEING | I_WILL_FREE | I_NEW)) &&
-		    !need_resched()) {
-			spin_unlock(&inode->i_lock);
-			continue;
-		}
-		__iget(inode);
-		spin_unlock(&inode->i_lock);
-		spin_unlock(&sb->s_inode_list_lock);
-
-		iput(toput_inode);
-		toput_inode = inode;
-
+	/*
+	 * Nothing to do with each inode: we only want to bounce it through
+	 * iput() so that it is evicted while the list lock is dropped.
+	 */
+	for_each_inode(inode, sb)
 		cond_resched();
-		spin_lock(&sb->s_inode_list_lock);
-	}
-	spin_unlock(&sb->s_inode_list_lock);
-	iput(toput_inode);
 }
 
 static void gfs2_kill_sb(struct super_block *sb)
 {
 	struct gfs2_sbd *sdp = sb->s_fs_info;
 
-- 
2.34.1


