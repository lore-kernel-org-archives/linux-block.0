Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107666;
	b=BbLSCKqsqIuXHWOEjYNq9PddPXhjAbQGumDjNoz8XD4P+tfEyYxZ0x0CeWPprz0R3hTS
	 t3xqoML5NnOro5V0h1DeZ01Vh3LFWM7MILT1zrseH54R0/kVFjBcLKz2iqp0kXSx5so6l
	 IM6eelQrduD3X2UGJ9FX2ucjZDc6cdivb8RD6ECrYbBgl/Y7Ga2Xyd3jEW3um+NLsO1X9
	 qSFD6lTIsXc7QE6QuHbKo1YPLV69N0ihN+oGontoCGPslWe+LfmMVpmRwB79yERVjtrkj
	 de3vnaoKvUop/v73tr2T5crOjylFnbTSkUPH5X9doUTl1HJeivHxXba84FNOexMSDYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107666;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Cen7rEN6YP2XV2AaEZbbAQ20La56LilGyueJWvblsdk=;
	b=HTX84SX/wufHZ/GUXa5aZ7B4owSkptxXhTPZUD6X8U7vO7r/nJeUTXJJlzTSK1+Ln11f
	 bnnggP5sTOM4Jl6uCIrX8U1MZ3yotlYEPFOFr5KmRPt5Ew4gPwDBFeuMYrz6LyZ5GSoHq
	 hF1uRlZMbns4zOp/BYGotxJjRwZhRmba2OGK6DLP4BWR0FtuWUO814Azjk/yE07gGthm/
	 I0HwszEI0RpRc61I+2mcQidnZS4ih18ROjcGgX5bmbqrSp6mO3jKRPKvnr7IQUR3MWVck
	 Vbt7saQVZI+Ms5OmRmris1yypENsH/eY96wS8Uf1xFzUT/GJct5N+xAHAItf+nSiNnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8BEB606A31A;
	Tue,  1 Dec 2026 06:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzx62DRzVhfS;
	Tue,  1 Dec 2026 14:47:41 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzv2D70zVcB5;
	Tue,  1 Dec 2026 14:47:39 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 28C60327E0C6;
	Tue,  1 Dec 2026 14:46:17 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:31 +0800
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
Subject: [PATCH v5 05/10] fs/quota: convert remove_dquot_ref() to for_each_inode_locked()
Date: Tue, 1 Dec 2026 14:46:34 +0800
Message-ID: <20261201064639.811114-6-huangsj@hygon.cn>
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

Convert remove_dquot_ref() to for_each_inode_locked().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/quota/dquot.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
index a3d503591871..af32ce73cdd0 100644
--- a/fs/quota/dquot.c
+++ b/fs/quota/dquot.c
@@ -1121,14 +1121,13 @@ static void remove_dquot_ref(struct super_block *sb, int type)
 {
 	struct inode *inode;
 #ifdef CONFIG_QUOTA_DEBUG
 	int reserved = 0;
 #endif
 
-	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
+	for_each_inode_locked(inode, sb) {
 		/*
 		 *  We have to scan also I_NEW inodes because they can already
 		 *  have quota pointer initialized. Luckily, we need to touch
 		 *  only quota pointers and these have separate locking
 		 *  (dq_data_lock).
 		 */
@@ -1146,13 +1145,12 @@ static void remove_dquot_ref(struct super_block *sb, int type)
 			rcu_assign_pointer(dquots[type], NULL);
 			if (dquot)
 				dqput(dquot);
 		}
 		spin_unlock(&dq_data_lock);
 	}
-	spin_unlock(&sb->s_inode_list_lock);
 #ifdef CONFIG_QUOTA_DEBUG
 	if (reserved) {
 		printk(KERN_WARNING "VFS (%s): Writes happened after quota"
 			" was disabled thus quota information is probably "
 			"inconsistent. Please run quotacheck(8).\n", sb->s_id);
 	}
-- 
2.34.1


