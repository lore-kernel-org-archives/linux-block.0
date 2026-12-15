Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303184;
	b=KOISO3pYb2sND9Laflt4lMcv6z/E2+Tp8Vq/AJbeLN1Ubec+SOZk8mY+rIFYm5cHi9GI
	 KxT2sBVT1HWi/jllLWPh/lP6S9AbjedL94cKiv1zWNMHC8ILKE4/+/ggRLOXpoLbfssKl
	 kwKHdPGwBpqQuTqb+ID5lan9JRqYjoHVj04tymU3sfiX5aKaKHn3Iaihnv7T6TZr/BaF1
	 C5eRAn+PJ7NaGVT7x7VstgeQTz8E1li1qeNEpNhiZLM5ugke/r0mLohUjdDSr1G7V8LCw
	 R6Yu2Kdo6SM0+m+4/NavdBvfTVPz0J+OJcqQpdKjNnbLL5Udr+pHx3BS6Bo1DjKo6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303184;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cankup6tGnZuenM55AAXDdRK4oTOWw1dbCizjRpkEXc=;
	b=vnPek/PoOfDNyepejbR2BtPnrtsrmItYufuJngK+LeBpkCjnmjk4qJPPsaaeoEgf/f3s
	 bj25/qys+0Gf4GOoyQ3rfLYtxBMcr8rfJiCsZIXB2ZpKCNF6OU2itEc2rzcIQt4S9I24D
	 yyVYwTFahaPkcgRM+q2kea3/FDQpLvB4F/fq8EurG9h2dqhpobjsJmwTNmtLLt7kk+xRj
	 di+zsjSFcbBE/yEblpj0aBym8Ac5wmB/Po4Ft70sQBKTMU6g1jKqmM8XZzkAWdjqiXpgJ
	 R0GteNRpIyhy+iiJwx2klgRr1GMNRdVl1+2wsNqQbL22Y6S0cn2lC3qRC2fNoRmOWbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=J2wqgq93;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6083606A32D;
	Tue, 15 Dec 2026 02:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6083606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=J2wqgq93
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=J2wqgq938mlVSc0TEfcHITG8H/W9deyKb0a7W9LC+bW77WcNjILnU5zl1O88p1hU2MaEeoBeTv7ui
	 z+/KX8tbTiosw7Pt8RKXjuEdPScofsq30hy0Uk1zjjyrk78aV2xTQTeVh2R5li9Fk8ZtmsKaoRQ3wG
	 Ef7MfaxCQ2TUUAQY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b20ab89d50-fe7fe;
	Tue, 15 Dec 2026 10:52:59 +0800 (CST)
X-RM-TRANSID:2ee56b20ab89d50-fe7fe
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[10.55.1.72])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b20ab88125-95c07;
	Tue, 15 Dec 2026 10:52:59 +0800 (CST)
X-RM-TRANSID:2ee26b20ab88125-95c07
From: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>
Cc: tongzhiwei@cmss.chinamobile.com,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	dm-devel@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] block: warn about and reject a sub-sector discard granularity
Date: Tue, 15 Dec 2026 10:52:19 +0800
Message-ID: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
X-Mailer: git-send-email 2.45.0.windows.1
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

NOTE: this commit is reviewed and worked by LLM and human.

NOTE: verified statically only (git apply, checkpatch.pl on top of
v7.4-rc6); not built or runtime tested.

A discard granularity smaller than a sector makes no sense: the
discard alignment calculation divides by the granularity in
512-byte sectors, so such a value shifts down to zero.
blk_validate_limits() silently replaces the value, which hides
the producer bug, so warn about it before the value is replaced.

blk_stack_limits() has no equivalent check:
dm_calculate_queue_limits() applies the target's io_hints()
callback to a temporary queue_limits that has never been
validated and stacks it directly, and that is how the
sector-unit chunk size of the since-fixed snapshot_io_hints(),
commit d7216d7be2bb ("dm snapshot: fix discard_granularity unit
in snapshot_io_hints"), reached the sector division in
queue_limit_discard_alignment() and crashed with a divide by
zero.  The bad value is visible only in the intermediate
limits: blk_stack_limits() takes the maximum of the two
granularities, so the error would have to be caught there,
before the intermediate limits are folded into the table limits
and the value disappears.

When blk_stack_limits() returns -EINVAL, dm_calculate_queue_limits()
must fail the table load instead of printing a warning and
loading a table whose limits do not reflect the target.  This
is not a new error path: it already returns -EINVAL when a
target's device areas are invalid, and both callers,
dm_setup_md_queue() and dm_swap_table(), propagate any error
unchanged, so the error reaches the caller of the DM_TABLE_LOAD
ioctl or of the resume that swaps the table.

Link: https://lore.kernel.org/r/20261120103040.610-1-tongzhiwei@cmss.chinamobile.com

Signed-off-by: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
---
Thanks to Christoph Hellwig for the review and the encouragement
to work on this issue.

 block/blk-settings.c  | 11 ++++++++++-
 drivers/md/dm-table.c |  9 ++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/block/blk-settings.c b/block/blk-settings.c
--- a/block/blk-settings.c
+++ b/block/blk-settings.c
@@ -439,6 +439,9 @@
 
 	lim->max_discard_sectors =
 		min(lim->max_hw_discard_sectors, lim->max_user_discard_sectors);
+	WARN_ON_ONCE(lim->discard_granularity &&
+		     lim->discard_granularity < SECTOR_SIZE);
+
 
 	/*
 	 * When discard is not supported, discard_granularity should be reported
@@ -783,13 +786,19 @@
  *    ensure alignment with the bottom device. If no compatible sizes
  *    and alignments exist, -1 is returned and the resulting top
  *    queue_limits will have the misaligned flag set to indicate that
- *    the alignment_offset is undefined.
+ *    the alignment_offset is undefined.  If the bottom limits contain
+ *    a value that is invalid outright, -EINVAL is returned without
+ *    touching the top limits.
  */
 int blk_stack_limits(struct queue_limits *t, struct queue_limits *b,
 		     sector_t start)
 {
 	unsigned int top, bottom, alignment;
 	int ret = 0;
+
+	if (WARN_ON_ONCE(b->discard_granularity &&
+			 b->discard_granularity < SECTOR_SIZE))
+		return -EINVAL;
 
 	t->features |= (b->features & BLK_FEAT_INHERIT_MASK);
 
diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -1781,6 +1781,7 @@
 	struct queue_limits ti_limits;
 	unsigned int zone_sectors = 0;
 	bool zoned = false;
+	int r;
 
 	dm_set_stacking_limits(limits);
 
@@ -1836,7 +1837,13 @@
 		 * Merge this target's queue limits into the overall limits
 		 * for the table.
 		 */
-		if (blk_stack_limits(limits, &ti_limits, 0) < 0)
+		r = blk_stack_limits(limits, &ti_limits, 0);
+		if (r == -EINVAL) {
+			DMWARN("%s: target '%s' returned invalid queue limits",
+			       dm_device_name(t->md), ti->type->name);
+			return -EINVAL;
+		}
+		if (r < 0)
 			DMWARN("%s: adding target device (start sect %llu len %llu) "
 			       "caused an alignment inconsistency",
 			       dm_device_name(t->md),

-- 
2.43.0


