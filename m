Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107658;
	b=gPz4VC9Nd3bivQLhlruku/mbMeEaR6ij/wrFtjk6VOivPvrIPEJRux5rNEAWTT0ErHOM
	 mJ+XGrC/NDjb0n0fUPtWdwv3CdTAa8yBhK5/qS6rXKg5AQlj1L7GVmlFqBW5JLzeGVsqh
	 SjA1lois6WMQkcaWiTZ0qF6AMzBQ2KajV/HOE+20dF9qIhjXG18MOCy1pD1WHdd3J1JmB
	 7bsIj3SgvOCxcNzUvcxTCdxOpnhFVo/xJMhzsObgTHwm6w+aE38RKvl5w/dx6dUj5rTV0
	 gO04qAsx8v/TeMQBKs7g1DXFcgDzoaAe8mR4IQsXCeUx/aJg16xDzx0AinJHXJGVaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107658;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=aLq1plA5gYVtzAJ/AxSS/f16C6A3+Vx0j04JqmaPtug=;
	b=vBsOlRcdL96yxa9YI59Zz+ufHy60TbW4LagCTu/Q6KroPBbq6dNz1VvAz18GYnYk5uo3
	 +7lc3fTPeFOO9Krst7AwaSb9rG2+0cIkXN6agNUqTvZ/LixR5eaSf8qaN87b3CUD8eMCU
	 YOOR+VZJXP8VFdsoESQZvGMPmk8wcmmt1TKnolnmlum/sdmuyqqX64ZOHKAgN/cUWtG4C
	 OqgXc0CvoUxoTxQ9O/ewLSmI1ty087fgWSVmEGhTaSNIQVBfjbycVzU8Umw0Re8p+CQ8e
	 Y/6QJe8LDzajiROFmCaf2HB3fhp1M3Sd/GF5l78b1Xnf7IKpm9LItmkvm0ph2ZLm9nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED418606A32F;
	Tue,  1 Dec 2026 06:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED418606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzm6231zVcB9;
	Tue,  1 Dec 2026 14:47:32 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzk1tr3zVcBD;
	Tue,  1 Dec 2026 14:47:30 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 291FC11815;
	Tue,  1 Dec 2026 14:47:26 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:21 +0800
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
Subject: [PATCH v5 04/10] block: convert nr_blockdev_pages() to for_each_inode_locked()
Date: Tue, 1 Dec 2026 14:46:33 +0800
Message-ID: <20261201064639.811114-5-huangsj@hygon.cn>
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

Convert nr_blockdev_pages() to for_each_inode_locked().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 block/bdev.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index f20f91b3176e..ebc54a3e48a6 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -560,17 +560,14 @@ void bdev_drop(struct block_device *bdev)
 
 long nr_blockdev_pages(void)
 {
 	struct inode *inode;
 	long ret = 0;
 
-	spin_lock(&blockdev_superblock->s_inode_list_lock);
-	list_for_each_entry(inode, &blockdev_superblock->s_inodes, i_sb_list)
+	for_each_inode_locked(inode, blockdev_superblock)
 		ret += inode->i_mapping->nrpages;
-	spin_unlock(&blockdev_superblock->s_inode_list_lock);
-
 	return ret;
 }
 
 /**
  * bd_may_claim - test whether a block device can be claimed
  * @bdev: block device of interest
-- 
2.34.1


